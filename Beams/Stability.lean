import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-278 · Paying for displaced bends. -/

noncomputable section
namespace Beams.Stability

-- A list holds the n−1 interior heights. The endpoints and exterior are zero.
def bends : List ℤ → List ℤ
  | a::b::c::xs => (a-2*b+c) :: bends (b::c::xs)
  | _ => []

def curve (h : List ℤ) := bends (0::0::h ++ [0,0])
def energy (h : List ℤ) := ((curve h).map fun x => x^2).sum
def above (h : List ℤ) : Prop := ∀ x ∈ h, 0 ≤ x

def model (m : ℕ) : List ℤ :=
  List.replicate m 1 ++ List.replicate (2*m) 0 ++ List.replicate (2*m) (-1) ++
  List.replicate (2*m) 0 ++ List.replicate m 1

def distance (m : ℕ) (h : List ℤ) : ℤ :=
  (List.zipWith (fun x y => |x-y|) (curve h) (model m)).sum

def sharpLoss : Prop :=
  ∀ (m : ℕ) (h : List ℤ), 1 ≤ m → h.length+2 = 8*m → above h →
    energy h ≤ 4*(m : ℤ) → 3*(m : ℤ)*distance m h ^ 2 ≤ 32*(12*(m : ℤ)^3-h.sum)

-- Supporting lemmas
def shifted : List ℤ := [1,3,5,8,11,14,16,17,17,17,17,17,17,17,17,16,14,11,8,5,3,1]

theorem template : curve [1,2,3,3,2,1] = model 1 := by decide +kernel
theorem shiftedCost : shifted.sum = 252 ∧ energy shifted = 12 := by decide +kernel
theorem displaced : distance 3 shifted = 16 := by decide +kernel
theorem equalityCase : 3*3*distance 3 shifted ^ 2 = 32*(12*3^3-shifted.sum) := by
  rw [displaced, shiftedCost.1]
  decide
theorem swapPrice (m x y : ℤ) :
    3*m*(4*x+4*y)^2 + 16*m*(3*x-y)^2 = 32*(6*m*x^2+2*m*y^2) := by ring

end Beams.Stability
end
