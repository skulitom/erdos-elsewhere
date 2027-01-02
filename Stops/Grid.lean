import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.NormNum

/-! EE-436 · When every mile gets a stop. -/

noncomputable section
namespace Stops.Grid

def cut (s t : List ℕ) : Prop :=
  ∃ l r : List ℕ, ∃ a b : ℕ, 0 < a ∧ 0 < b ∧
    s = l ++ (a+b)::r ∧ t = l ++ a::b::r
def baseline (N k : ℕ) :=
  let a := N/k
  let b := N%k
  (k-b)*a^2 + b*(a+1)^2
def feasible (N : ℕ) (r : ℝ) :=
  ∃ g : ℕ → List ℕ, g 1 = [N] ∧
  (∀ k : ℕ, 1 ≤ k → k < N → cut (g k) (g (k+1))) ∧
  ∀ k : ℕ, 1 ≤ k → k ≤ N → ((g k).map fun x => (x:ℝ)^2).sum ≤ r * baseline N k
def gridLimit : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ N : ℕ, M ≤ N →
    feasible N (16/15+ε) ∧ ¬ feasible N (16/15-ε)

-- Supporting lemmas
theorem parity (a b : ℕ) (h : (a+b)%2 = 1) : a%2 = 1 ∨ b%2 = 1 := by omega
theorem trade (x : ℝ) : 1/15 ≤ max ((1-x)/9) (x/6) := by
  rcases le_total x (2/5) with h|h
  · exact le_max_of_le_left (by linarith)
  · exact le_max_of_le_right (by linarith)
theorem ideals : baseline 30 10 = 90 ∧ baseline 30 15 = 60 := by decide +kernel
theorem ten : 15*(3*2^2+4*3^2+3*4^2) = 16*baseline 30 10 := by decide +kernel
theorem fifteen : 15*(2*1^2+11*2^2+2*3^2) = 16*baseline 30 15 := by decide +kernel

end Stops.Grid
end
