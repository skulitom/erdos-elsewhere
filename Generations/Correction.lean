import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-365 · A logarithm from reversing the generations. -/

noncomputable section
namespace Generations.Correction

abbrev Schedule := List Bool
-- false = two children on success, true = three. Earliest generation first.
def block (k : Bool) (m : ℕ) := List.replicate m k
def balanced (m : ℕ) (v : Schedule) : Prop := v.count true = m ∧ v.count false = m
def step (k : Bool) (x : ℝ) :=
  if k then x-x^2+x^3/3 else x-x^2/2
def survive : Schedule → ℝ
  | [] => 1
  | k::v => step k (survive v)
def reciprocal (v : Schedule) : ℝ := (survive v)⁻¹

def gap (m : ℕ) : ℝ :=
  reciprocal (block false m ++ block true m) -
  reciprocal (block true m ++ block false m)
def correction : Prop :=
  ∃ c C : ℝ, 0 < C ∧ ∀ m : ℕ, 1 ≤ m →
    |gap m - Real.log m / 6 - c| ≤ C * Real.log ((m : ℝ)+1) / m

-- Supporting lemmas
theorem small : survive [false,true] = 5/18 := by norm_num [survive, step]
theorem reversed : survive [true,false] = 7/24 := by norm_num [survive, step]
theorem twoIncrement (x : ℝ) :
    1 - (1/2+x/4)*(2-x) = x^2/4 := by ring
theorem threeIncrement (x : ℝ) :
    3-x - (1+2*x/3)*(3-3*x+x^2) = x^2*(1-2*x/3) := by ring

end Generations.Correction
end
