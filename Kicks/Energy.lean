import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-386 · Hiding the energy defect. -/

noncomputable section
namespace Kicks.Energy

abbrev Word := List Bool
def balanced (m : ℕ) (v : Word) : Prop :=
  v.count true = m ∧ v.count false = m
-- Alternating subsequences of length j with specified first letter.
def ways (start : Bool) : Word → ℕ → ℕ
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, j+1 => ways start xs (j+1) + if x == start then ways (!start) xs j else 0
def coeff (v : Word) (j : ℕ) := ways true v j + ways false v j
def cancels (v : Word) (r : ℕ) : Prop :=
  ∀ j < r, ways true v j = ways false v j

def efficient : Prop :=
  ∃ C : ℕ, 1 ≤ C ∧ ∀ r : ℕ, 2 ≤ r →
    ∃ m : ℕ, 1 ≤ m ∧ m ≤ r^C ∧ ∃ v, balanced m v ∧ cancels v r

-- Supporting lemmas
def exampleWord := [true,false,false,true,false,true,true,false,false,true,true,false,true,false,false,true]
theorem energy (a b c d : ℝ) (h : a*d-b*c = 1) :
    a^2+b^2+c^2+d^2-2 = (a-d)^2+(b+c)^2 := by nlinarith
theorem fromDrift : [1,2,3,4].map (ways true exampleWord) = [8,32,84,160] := by
  decide +kernel
theorem fromKick : [1,2,3,4].map (ways false exampleWord) = [8,32,84,160] := by
  decide +kernel
theorem splitAtFive : ways true exampleWord 5 = 264 ∧ ways false exampleWord 5 = 200 := by
  decide +kernel

end Kicks.Energy
end
