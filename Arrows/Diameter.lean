import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-088 · Two points on the walk. -/

noncomputable section
namespace Arrows.Diameter

abbrev Arrow := ℝ × ℝ
abbrev Walk := List Arrow

def sq (v : Arrow) := v.1^2 + v.2^2

def closed (v : Walk) : Prop := v.sum = (0,0) ∧ ∀ a ∈ v, sq a ≤ 1

def atStep (v : Walk) (i : ℕ) := (v.take i).sum

def diameterTwo : Prop :=
  ∀ v : Walk, closed v → ∃ w : Walk, w.Perm v ∧
    ∀ i ≤ w.length, ∀ j ≤ w.length, sq (atStep w i - atStep w j) ≤ 4

-- Supporting lemmas
theorem translation (x y z : Arrow) : sq ((x+z) - (y+z)) = sq (x-y) := by
  rw [add_sub_add_right_eq_sub]

theorem difference_bound (x y : Arrow) :
    sq (x-y) ≤ 2*(sq x+sq y) := by
  simp [sq]
  nlinarith [sq_nonneg (x.1+y.1), sq_nonneg (x.2+y.2)]

theorem from_radius (x y : Arrow) (hx : sq x ≤ 5/4) (hy : sq y ≤ 5/4) :
    sq (x-y) ≤ 5 := by linarith [difference_bound x y]

theorem integer_gap (k : ℕ) : 2*(k+1) = (2*k+1)+1 := by omega

theorem returns (v : Walk) (h : closed v) : atStep v v.length = (0,0) := by
  simpa [atStep] using h.1

end Arrows.Diameter
end
