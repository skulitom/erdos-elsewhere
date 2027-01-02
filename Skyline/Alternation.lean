import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-535 · A sign change at order twenty-eight. -/

noncomputable section
namespace Skyline.Alternation

-- Coefficient i after multiplying together the first j interpolation factors.
def coeff (k : ℕ) : ℕ → ℕ → ℕ
  | 0, i => if i = 0 then 1 else 0
  | j+1, i => (j+1)*coeff k j i +
    if i = 0 then 0 else (k-1-(j+1))*coeff k j (i-1)

def chance (k : ℕ) : ℚ :=
  (2:ℚ)/(k*(k-1)^(k-2)) *
    ((List.range (k-1)).map fun i => (coeff k (k-2) i : ℚ)/(i+1)).sum

def alternating (r : ℕ) : ℚ :=
  ((List.range (r+1)).map fun j => (-1:ℚ)^j * r.choose j * chance (j+2)).sum
def lastSign : Prop :=
  (∀ r : ℕ, r ≤ 27 → 0 < alternating r) ∧ (∀ r : ℕ, 28 ≤ r → alternating r < 0)

-- Supporting lemmas
theorem fourth : (List.range 3).map (coeff 4 2) = [2,5,2] := by decide +kernel
theorem two : chance 2 = 1 := by decide +kernel
theorem three : chance 3 = 1/2 := by decide +kernel
theorem four : chance 4 = 31/108 := by decide +kernel
theorem shift : alternating 2 = 31/108 := by decide +kernel

end Skyline.Alternation
end
