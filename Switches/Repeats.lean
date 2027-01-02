import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-443 · The price in missed switches. -/

noncomputable section
namespace Switches.Repeats

abbrev Design := List ℤ
def moment (v : Design) (d : ℕ) : ℤ :=
  ((List.range v.length).map fun i : ℕ => v[i]?.getD 0 * (i:ℤ)^d).sum
def balanced (n d : ℕ) (v : Design) : Prop :=
  v.length = n ∧ (∀ x ∈ v, x = 1 ∨ x = -1) ∧ ∀ j : ℕ, j ≤ d → moment v j = 0

def repeats (v : Design) :=
  ((List.zipWith (· == ·) v (v.drop 1)).filter id).length
def fiveRepeats : Prop :=
  ∀ n : ℕ, 0 < n → ∀ v, balanced n 3 v → 5 ≤ repeats v

-- Supporting lemmas
def witness : Design := [1,-1,-1,1,-1,1,1,-1,-1,1,1,-1,1,-1,-1,1]
theorem size : witness.length = 16 := by decide +kernel
theorem count : repeats witness = 5 := by decide +kernel
theorem low : moment witness 0 = 0 ∧ moment witness 1 = 0 := by decide +kernel
theorem high : moment witness 2 = 0 ∧ moment witness 3 = 0 := by decide +kernel

end Switches.Repeats
end
