import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-! EE-586 · Which gap loses the largest fraction? -/

noncomputable section
namespace Trap.Shrink

open Finset

abbrev Row := ℕ → ℝ

-- The diagonal term is zero with Lean's convention for division.
def repulsion (n : ℕ) (x : Row) (i : ℕ) :=
  ∑ j ∈ range n, (x i - x j) / |x i - x j|^3

def balanced (n : ℕ) (x : Row) :=
  (∀ i j : ℕ, i < j → j < n → x i < x j) ∧ ∀ i : ℕ, i < n → x i = repulsion n x i

def gap (x : Row) (i : ℕ) := x (i+1) - x i

def graded : Prop :=
  ∀ (n : ℕ) (x y : Row), 2 ≤ n → balanced n x → balanced (n+1) y →
    gap y 0 < gap x 0 ∧ ∀ i : ℕ, i+2 < n →
      gap y (i+1) * gap x i < gap y i * gap x (i+1)

-- Supporting lemmas
theorem positive (n i : ℕ) (x : Row) (h : balanced n x) (hi : i+1 < n) :
    0 < gap x i := sub_pos.mpr (h.1 i (i+1) (by omega) hi)
theorem propagate (a b c d : ℝ) (hb : 0 < b) (ha : 0 < a)
    (h : c < a) (q : d*a < c*b) : d < b := by
  nlinarith [mul_lt_mul_of_pos_right h hb]
theorem opposite (x y : Row) (i : ℕ) :
    gap y i - gap x i = (y (i+1) - x (i+1)) - (y i - x i) := by
  unfold gap
  ring
theorem twoToThree (a b : ℝ) (ha : a^3=2) (hb : b^3=5/4) : b^3 < a^3 := by
  rw [ha,hb]
  norm_num
theorem radius (a b e : ℝ) (h : |a| ≤ e) (k : |b| ≤ e) : |a-b| ≤ 2*e := by
  rw [abs_le] at *
  constructor <;> linarith

end Trap.Shrink
end
