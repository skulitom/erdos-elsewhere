import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-334 · A whole side grows. -/

noncomputable section
namespace Radii.Wall

abbrev Board := ℕ → ℕ → ℝ
def interior (n i j : ℕ) := 0 < i ∧ i < 2*n ∧ 0 < j ∧ j < 2*n
def localRule (x a b c d : ℝ) :=
  x^2*(a+b+c+d) = a*b*(c+d)+c*d*(a+b)
def solution (n : ℕ) (g r : Board) :=
  (∀ i ≤ 2*n, ∀ j ≤ 2*n, 0 < r i j ∧ (¬ interior n i j → r i j = g i j)) ∧
    ∀ i j, interior n i j → localRule (r i j) (r (i-1) j) (r (i+1) j)
      (r i (j-1)) (r i (j+1))

def wall (T : ℝ) : Board := fun i _ => if i = 0 then T else 1

def wallScale : Prop :=
  ∃ L C : ℝ, 1 < L ∧ 0 < C ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    ∃ M : ℝ, 1 ≤ M ∧ ∀ T ≥ M, ∀ r, solution n (wall T) r →
      |r n n / L^n - C| < ε

-- Supporting lemmas
theorem single (x T : ℝ) (h : localRule x T 1 1 1) : x^2*(T+3) = 3*T+1 := by
  unfold localRule at h
  linarith
theorem deficit (x T : ℝ) (h : localRule x T 1 1 1) :
    (3-x^2)*(T+3) = 8 := by linarith [single x T h]
theorem ceiling (x T : ℝ) (h : localRule x T 1 1 1) (ht : 0 < T) : x^2 < 3 := by
  by_contra! hc
  nlinarith [deficit x T h]
theorem floorBound (x T : ℝ) (h : localRule x T 1 1 1) (ht : 1 ≤ T) : 1 ≤ x^2 := by
  by_contra! hc
  nlinarith [single x T h]

end Radii.Wall
end
