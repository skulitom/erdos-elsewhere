import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-090 · Mean squared distance. -/

noncomputable section
namespace Arrows.Energy

abbrev Arrow := ℝ × ℝ
abbrev Walk := List Arrow

def sq (v : Arrow) := v.1^2 + v.2^2

def closed (v : Walk) : Prop := v.sum = (0,0) ∧ ∀ a ∈ v, sq a ≤ 1

def atStep (v : Walk) (i : ℕ) := (v.take i).sum

def cost (v : Walk) : ℝ :=
  ((List.range v.length).map fun i => sq (atStep v (i+1))).sum

def meanCost : Prop :=
  ∀ v : Walk, v ≠ [] → closed v → ∃ w : Walk, w.Perm v ∧ 3*cost w ≤ 2*w.length

-- Supporting lemmas
theorem reverse_sq (x : Arrow) : sq (-x) = sq x := by simp [sq]

theorem zero_sq : sq (0 : Arrow) = 0 := by simp [sq]

theorem paired (a : Arrow) : cost [a,-a] = sq a := by
  simp [cost, atStep, show List.range 2 = [0,1] by decide, zero_sq]

theorem triangle (a b c : Arrow) (h : a+b+c = 0) (ha : sq a = 1) (hc : sq c = 1) :
    cost [a,b,c] = 2 := by
  have e : a+b = -c := by
    calc
      _ = a+b+c-c := by simp
      _ = _ := by rw [h]; simp
  have t : sq (a+b) = 1 := by rw [e, reverse_sq, hc]
  norm_num [cost, atStep, show List.range 3 = [0,1,2] by decide,
    ← add_assoc, ha, t, h, zero_sq]

end Arrows.Energy
end
