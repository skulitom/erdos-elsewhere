import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-! EE-585 · Are all the gap matrices positive definite? -/

noncomputable section
namespace Trap.Hankel

open Finset

abbrev Row := ℕ → ℝ

-- The diagonal term is zero with Lean's convention for division.
def repulsion (n : ℕ) (x : Row) (i : ℕ) :=
  ∑ j ∈ range n, (x i - x j) / |x i - x j|^3

def balanced (n : ℕ) (x : Row) :=
  (∀ i j : ℕ, i < j → j < n → x i < x j) ∧ ∀ i : ℕ, i < n → x i = repulsion n x i

def gap (x : Row) (i : ℕ) := x (i+1) - x i

def form (x a : Row) (r k : ℕ) :=
  ∑ i ∈ range k, ∑ j ∈ range k, a i * a j * gap x (r+i+j)

def positiveGaps : Prop :=
  ∀ (n : ℕ) (x : Row), balanced n x →
    ∀ r k : ℕ, 0 < k → r+2*k ≤ n →
    ∀ a : Row, (∃ i : ℕ, i < k ∧ a i ≠ 0) → 0 < form x a r k

-- Supporting lemmas
theorem positive (n i : ℕ) (x : Row) (h : balanced n x) (hi : i+1 < n) :
    0 < gap x i := sub_pos.mpr (h.1 i (i+1) (by omega) hi)
theorem diagonal (x a : Row) (r : ℕ) : form x a r 1 = a 0 ^ 2 * gap x r := by
  simp [form,pow_two]
theorem sizeTwo (x a : Row) :
    form x a 0 2 = (a 0)^2 * gap x 0 + 2*a 0*a 1 * gap x 1 + (a 1)^2 * gap x 2 := by
  norm_num [form,sum_range_succ]
  ring
theorem identity (u v w a b : ℝ) :
    u*(u*a^2+2*v*a*b+w*b^2) = (u*a+v*b)^2+(u*w-v^2)*b^2 := by ring
theorem error (s a b : ℝ) (h : 0 ≤ s) : 2*s*a*b ≤ s*(a^2+b^2) := by
  nlinarith [mul_nonneg h (sq_nonneg (a-b))]

end Trap.Hankel
end
