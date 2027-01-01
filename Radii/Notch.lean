import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! EE-336 · A single notch in two large sides. -/

noncomputable section
namespace Radii.Notch

abbrev Board := ℕ → ℕ → ℝ
def interior (n i j : ℕ) := 0 < i ∧ i < 2*n ∧ 0 < j ∧ j < 2*n
def localRule (x a b c d : ℝ) :=
  x^2*(a+b+c+d) = a*b*(c+d)+c*d*(a+b)
def solution (n : ℕ) (g r : Board) :=
  (∀ i ≤ 2*n, ∀ j ≤ 2*n, 0 < r i j ∧ (¬ interior n i j → r i j = g i j)) ∧
    ∀ i j, interior n i j → localRule (r i j) (r (i-1) j) (r (i+1) j)
      (r i (j-1)) (r i (j+1))

def notch (n : ℕ) (T : ℝ) : Board := fun i j =>
  if (i = 0 ∧ j ≠ 2*n-1) ∨ j = 0 then T else 1
def expo (n i j : ℕ) := if j = 2*n-1 then 0 else 4*n-2-i-j

def notchedWall : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ C : ℝ, 1 ≤ C ∧ ∀ T : ℝ, 1 ≤ T → ∀ r,
    solution n (notch n T) r → ∀ i j, interior n i j →
      T^(expo n i j) ≤ C*(r i j)^(4*n-3) ∧ (r i j)^(4*n-3) ≤ C*T^(expo n i j)

-- Supporting lemmas
theorem center (n : ℕ) (h : 2 ≤ n) : expo n n n = 2*n-2 := by
  unfold expo
  split <;> omega
theorem lastColumn (n i : ℕ) : expo n i (2*n-1) = 0 := by simp [expo]
theorem rangeBound (n i j : ℕ) (h : interior n i j) : expo n i j < 4*n-3 := by
  unfold interior at h
  unfold expo
  split <;> omega
theorem lower (x a b c d : ℝ) (ha : 0 < a) (hab : a ≤ b) (hbc : b ≤ c)
    (hcd : c ≤ d) (h : localRule x a b c d) : b*c ≤ 4*x^2 := by
  have hb := ha.trans_le hab
  have hc := hb.trans_le hbc
  have hd := hc.trans_le hcd
  have t : b*c*d ≤ x^2*(a+b+c+d) := by
    rw [show x^2*(a+b+c+d) = _ from h]
    linarith [show 0 < a*b*c by positivity, show 0 < a*b*d by positivity,
      show 0 < a*c*d by positivity]
  by_contra! bad
  have strict := mul_lt_mul_of_pos_right bad hd
  nlinarith [mul_le_mul_of_nonneg_left (show a+b+c+d ≤ 4*d by linarith) (sq_nonneg x)]

end Radii.Notch
end
