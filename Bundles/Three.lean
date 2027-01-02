import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-465 · A three-size shop. -/

noncomputable section
namespace Bundles.Three

def feasible (a b x y z : ℝ) :=
  1 ≤ a ∧ a ≤ b ∧ a ≤ 2 ∧ 2*b ≤ 3*a ∧
  0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧
  x+y+z ≤ 1 ∧ a*(y+z) ≤ 1 ∧ b*z ≤ 1 ∧
  x ≤ 1 ∧ a*(x+2*y) ≤ 2 ∧ b*(x+2*y+3*z) ≤ 3
def threeLimit : Prop :=
  ∀ a b x y z, feasible a b x y z → x+a*y+b*z ≤ 7/5

-- Supporting lemmas
theorem constraints : feasible (5/3) (5/3) (2/5) (2/5) (1/5) := by norm_num [feasible]
theorem income : (2:ℝ)/5 + (5/3)*(2/5)+(5/3)*(1/5) = 7/5 := by norm_num
theorem decomposition (a b x y z : ℝ) :
    x+a*y+b*z = x+y+z+(a-1)*(y+z)+(b-a)*z := by ring
theorem equalPrices (x y z : ℝ) (h : feasible 1 1 x y z) :
    x+1*y+1*z ≤ 1 := by
  obtain ⟨_,_,_,_,_,_,_,h',_⟩ := h
  linarith

end Bundles.Three
end
