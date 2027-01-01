import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-333 · Two large boundary circles. -/

noncomputable section
namespace Radii.Pair

abbrev Board := ℕ → ℕ → ℝ
def interior (n i j : ℕ) := 0 < i ∧ i < 2*n ∧ 0 < j ∧ j < 2*n
def localRule (x a b c d : ℝ) :=
  x^2*(a+b+c+d) = a*b*(c+d)+c*d*(a+b)
def solution (n : ℕ) (g r : Board) :=
  (∀ i ≤ 2*n, ∀ j ≤ 2*n, 0 < r i j ∧ (¬ interior n i j → r i j = g i j)) ∧
    ∀ i j, interior n i j → localRule (r i j) (r (i-1) j) (r (i+1) j)
      (r i (j-1)) (r i (j+1))

abbrev Site := ℕ × ℕ
def rim (n : ℕ) (p : Site) :=
  ((p.1 = 0 ∨ p.1 = 2*n) ∧ 0 < p.2 ∧ p.2 < 2*n) ∨
  ((p.2 = 0 ∨ p.2 = 2*n) ∧ 0 < p.1 ∧ p.1 < 2*n)
def pair (T : ℝ) (p q : Site) : Board := fun i j =>
  if (i,j) = p ∨ (i,j) = q then T else 1

def twoShapes : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ T : ℝ, 1 < T → ∀ r s : Board,
    solution n (pair T (0,n) (n,0)) r → solution n (pair T (0,n) (0,n+1)) s →
    ∀ p q : Site, rim n p → rim n q → p ≠ q → ∀ z : Board,
      solution n (pair T p q) z → z n n ≤ max (r n n) (s n n)

-- Supporting lemmas
theorem constant (x : ℝ) : localRule x x x x x := by unfold localRule; ring
theorem twoPairs (x a b : ℝ) (h : x^2 = a*b) : localRule x a a b b := by
  unfold localRule
  rw [h]
  ring
theorem unique (x y a b c d : ℝ) (hx : 0 < x) (hy : 0 < y) (hs : 0 < a+b+c+d)
    (u : localRule x a b c d) (v : localRule y a b c d) : x = y := by
  have k : x^2 = y^2 := mul_right_cancel₀ hs.ne' (Eq.trans u (Eq.symm v))
  nlinarith
theorem swap (x a b c d : ℝ) (h : localRule x a b c d) :
    localRule x a c b d := by
  unfold localRule at *
  linarith

end Radii.Pair
end
