import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-049 · The convex coin. -/

noncomputable section
namespace Curves.Convex

abbrev Rule := ℕ → Bool

def prob (n : ℕ) (a : Rule) (x : ℝ) : ℝ :=
  ((List.range (n+1)).map fun i => if a i then
    (n.choose i : ℝ) * x^i * (1-x)^(n-i) else 0).sum

def bendsUp (f : ℝ → ℝ) : Prop :=
  ∀ x y t : ℝ, 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 1 → 0 ≤ t → t ≤ 1 →
    f ((1-t)*x+t*y) ≤ (1-t)*f x+t*f y

def onlyUnanimity : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ a : Rule, a 0 = false → a n = true →
    bendsUp (prob n a) → ∀ j < n, a j = false

-- Supporting lemmas
theorem below_line (f : ℝ → ℝ) (h : bendsUp f) (a : f 0 = 0) (b : f 1 = 1)
    (x : ℝ) (lo : 0 ≤ x) (hi : x ≤ 1) : f x ≤ x := by
  simpa [a,b] using h 0 1 x (by norm_num) (by norm_num) (by norm_num) (by norm_num) lo hi

def twoOrFour : Rule := fun i => i == 2 || i == 4

theorem four_curve (x : ℝ) : prob 4 twoOrFour x = 6*x^2*(1-x)^2 + x^4 := by
  norm_num [prob, twoOrFour, List.range_succ, Nat.choose]

theorem fails_midpoint : ¬ bendsUp (prob 4 twoOrFour) := by
  intro h
  have bad := h (1/4) (3/4) (1/2) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  norm_num [four_curve] at bad

end Curves.Convex
end
