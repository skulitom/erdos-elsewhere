import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-048 · Imitate a coin. -/

noncomputable section
namespace Curves.Imitation

abbrev Rule := ℕ → Bool

def prob (n : ℕ) (a : Rule) (x : ℝ) : ℝ :=
  ((List.range (n+1)).map fun i => if a i then
    (n.choose i : ℝ) * x^i * (1-x)^(n-i) else 0).sum

def scaled (n : ℕ) (a : Rule) (x : ℝ) :=
  8 * Real.pi * n * |prob n a x - x|^3

def sharpConstant : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    (∃ a : Rule, ∀ x : ℝ, 0 ≤ x → x ≤ 1 → scaled n a x ≤ 1+ε) ∧
    (∀ a : Rule, ∃ x : ℝ, 0 ≤ x ∧ x ≤ 1 ∧ 1-ε ≤ scaled n a x)

-- Supporting lemmas
theorem scaled_nonnegative (n : ℕ) (a : Rule) (x : ℝ) : 0 ≤ scaled n a x := by
  exact mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) Real.pi_pos.le)
    (Nat.cast_nonneg _)) (pow_nonneg (abs_nonneg _) _)

theorem two_tosses (x : ℝ) : prob 2 (fun i => i == 2) x = x^2 := by
  norm_num [prob, List.range_succ]

theorem quarter (x : ℝ) : x - x^2 ≤ 1/4 := by
  nlinarith [sq_nonneg (x - 1/2)]

theorem middle : (1:ℝ)/2 - prob 2 (fun i => i == 2) (1/2) = 1/4 := by
  rw [two_tosses]
  norm_num

end Curves.Imitation
end
