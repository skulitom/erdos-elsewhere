import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-089 · Someone picks the first arrow. -/

noncomputable section
namespace Arrows.Launch

abbrev Arrow := ℝ × ℝ
abbrev Walk := List Arrow

def sq (v : Arrow) := v.1^2 + v.2^2

def closed (v : Walk) : Prop := v.sum = (0,0) ∧ ∀ a ∈ v, sq a ≤ 1

def atStep (v : Walk) (i : ℕ) := (v.take i).sum

def forcedLaunch : Prop :=
  ∀ (a : Arrow) (v : Walk), closed (a :: v) →
    ∃ w : Walk, w.Perm v ∧ ∀ i ≤ w.length+1, sq (atStep (a :: w) i) ≤ 2

-- Supporting lemmas
theorem either_sign (x t : ℝ) : sq (x,-t) = sq (-x,-t) := by simp [sq]

theorem second_step (x t : ℝ) (h : x^2 + t^2 = 1) :
    sq (((0,1) : Arrow) + (x,-t)) = 2-2*t := by
  simp [sq]
  nlinarith

theorem total_up (m t : ℝ) (h : 2*m*t = 1) :
    1 + m*(-t) + m*(-t) = 0 := by nlinarith

theorem near_two (m t : ℝ) (h : 2*m*t = 1) :
    m*(2-2*t) = 2*m-1 := by nlinarith

theorem first (a : Arrow) (v : Walk) : atStep (a :: v) 1 = a := by simp [atStep]

end Arrows.Launch
end
