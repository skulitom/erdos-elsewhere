import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! EE-082 · Changes of side. -/

noncomputable section
namespace Turning.Signs

abbrev RootsAt := ℕ → ℝ

def ordered (n : ℕ) (x : RootsAt) : Prop :=
  ∀ i j : ℕ, i < j → j < n → x i < x j

def force (n : ℕ) (x : RootsAt) (t : ℝ) : ℝ :=
  ((List.range n).map fun i => 1/(t-x i)).sum

def mid (x : RootsAt) (i : ℕ) := (x i + x (i+1))/2

def bias (n : ℕ) (x : RootsAt) (i : ℕ) := force n x (mid x i)

open scoped Classical

def score (n : ℕ) (x : RootsAt) :=
  ((List.range (n-2)).filter fun i => decide (bias n x i * bias n x (i+1) < 0)).length

def turnLimit : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ x : RootsAt, ordered n x →
    (∀ i < n-1, x (i+1)-x i = 1 ∨ x (i+1)-x i = 2) →
    2 * score n x ≤ n-1

-- Supporting lemmas
theorem sign_reflection (a b : ℝ) : (-b)*(-a) = a*b := by ring

theorem tie (b : ℝ) : ¬ (0:ℝ)*b < 0 := by simp

def seven (i : ℕ) : ℝ := ([0,1,2,4,6,7,8] : List ℝ)[i]?.getD 0

theorem third_right : 0 < bias 7 seven 2 := by
  norm_num [bias, mid, seven, force, show List.range 7 = [0,1,2,3,4,5,6] by decide]

theorem fourth_left : bias 7 seven 3 < 0 := by
  norm_num [bias, mid, seven, force, show List.range 7 = [0,1,2,3,4,5,6] by decide]

theorem inner_change : bias 7 seven 2 * bias 7 seven 3 < 0 :=
  mul_neg_of_pos_of_neg third_right fourth_left

end Turning.Signs
end
