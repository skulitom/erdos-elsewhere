import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-473 · A grid with two middle points. -/

noncomputable section
namespace Projections.Parity

abbrev Rule := ℕ → ℕ → ℝ
def grid (i : ℕ) : ℝ := i
def total (n : ℕ) (f : ℕ → ℝ) := ((List.range (n+1)).map f).sum
def fits (n : ℕ) (x : ℕ → ℝ) (A : Rule) :=
  (∀ j ≤ n, ∃ a b c : ℝ, ∀ i ≤ n, A i j = a+b*x i+c*(x i)^2) ∧
  ∀ i ≤ n, ∀ k : ℕ, k ≤ 2 → total n (fun j => A i j * (x j)^k) = (x i)^k
def bounded (n : ℕ) (A : Rule) (t : ℝ) :=
  ∀ i ≤ n, total n (fun j => |A i j|) ≤ t
def optimal (n : ℕ) (t : ℝ) :=
  (∃ A, fits n grid A ∧ bounded n A t) ∧
  ∀ B u, fits n grid B → bounded n B u → t ≤ u

def alternating : Prop :=
  ∀ n : ℕ, 3 ≤ n → n%2 = 1 → ∃ a b c,
    optimal (n-1) a ∧ optimal n b ∧ optimal (n+1) c ∧ a < b ∧ c < b

-- Supporting lemmas
theorem mass : (19:ℝ)/20+3/20-3/20+1/20 = 1 := by norm_num
theorem linear : (3:ℝ)/20-2*(3/20)+3/20 = 0 := by norm_num
theorem square : (3:ℝ)/20-4*(3/20)+9/20 = 0 := by norm_num
theorem amplification : |(19:ℝ)/20|+|3/20|+|-(3/20)|+|1/20| = 13/10 := by
  rw [abs_neg, abs_of_pos (show 0 < (19:ℝ)/20 by norm_num),
      abs_of_pos (show 0 < (3:ℝ)/20 by norm_num),
      abs_of_pos (show 0 < (1:ℝ)/20 by norm_num)]
  norm_num
theorem spike : (11:ℝ)/9 < 217/177 ∧ (703:ℝ)/582 < 217/177 := by norm_num

end Projections.Parity
end
