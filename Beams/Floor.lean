import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-279 · Can a beam do better below the floor?. -/

noncomputable section
namespace Beams.Floor

-- A list holds the n−1 interior heights. The endpoints and exterior are zero.
def bends : List ℤ → List ℤ
  | a::b::c::xs => (a-2*b+c) :: bends (b::c::xs)
  | _ => []

def curve (h : List ℤ) := bends (0::0::h ++ [0,0])
def energy (h : List ℤ) := ((curve h).map fun x => x^2).sum
def above (h : List ℤ) : Prop := ∀ x ∈ h, 0 ≤ x

def floorIsFree : Prop :=
  ∀ h : List ℤ, 0 < h.length → 0 ≤ h.sum →
    ∃ g : List ℤ, g.length = h.length ∧ above g ∧ g.sum = h.sum ∧ energy g ≤ energy h

-- Supporting lemmas
def dip : List ℤ := [-1,-1,0,1,1,1]
def bead : List ℤ := [0,0,1,0,0,0]
theorem cheapDip : dip.sum = 1 ∧ energy dip = 6 := by decide +kernel
theorem turn : energy (dip.map abs) = 10 := by decide +kernel
theorem replacement : bead.length = dip.length ∧ above bead ∧
    bead.sum = dip.sum ∧ energy bead ≤ energy dip := by
  refine ⟨by decide +kernel, ?_, by decide +kernel, by decide +kernel⟩
  simp [above, bead]
theorem fourBends (x u v : ℤ) :
    x^2-(x+u)^2-(x+v)^2+(x+u+v)^2 = 2*u*v := by ring

end Beams.Floor
end
