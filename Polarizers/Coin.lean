import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-412 · The price of a fair coin. -/

noncomputable section
namespace Polarizers.Coin

def pass (x : ℝ) : ℝ := Real.cos (Real.pi * x / 2) ^ 2
def legal (n : ℕ) (g : List ℝ) : Prop :=
  g.length = n ∧ (∀ x ∈ g, 0 ≤ x) ∧ g.sum = 1

def run (x : ℝ) : List ℝ → ℝ
  | [] => pass x
  | y::ys => (pass x * run y ys + run (x+y) ys) / 2
def mean : List ℝ → ℝ
  | [] => 1
  | x::xs => run x xs
def d := Real.pi / 2
def scaled (n : ℕ) (g : List ℝ) :=
  (n:ℝ)^2 * (mean g - 1 + 3*d^2/n)
def limitValue := 6*d^2 + 9*d^4/2

def secondOrder : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
  (∃ g, legal n g ∧ limitValue - ε < scaled n g) ∧
  (∀ g, legal n g → scaled n g < limitValue + ε)

-- Supporting lemmas
theorem two (a b : ℝ) : mean [a,b] = (pass a * pass b + pass (a+b))/2 := by rfl
theorem three (a b c : ℝ) :
    4 * mean [a,b,c] = pass a * pass b * pass c + pass a * pass (b+c) +
      pass (a+b) * pass c + pass (a+b+c) := by
  simp only [mean, run]
  ring
theorem weight (n : ℝ) : 2 + (n-2) + 2 = n+2 := by ring
theorem endRow (r : ℕ → ℝ) (h : ∀ k, r (k+1) = 1 + r k / 2) (z : r 0 = 2)
    (n : ℕ) : 2 + r n / 2 = 3 := by
  induction n with
  | zero => rw [z]; norm_num
  | succ n ih => rw [h]; linarith

end Polarizers.Coin
end
