import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-280 · How much does integrality cost?. -/

noncomputable section
namespace Beams.Rounding

-- A list holds the n−1 interior heights. The endpoints and exterior are zero.
def bends : List ℤ → List ℤ
  | a::b::c::xs => (a-2*b+c) :: bends (b::c::xs)
  | _ => []

def curve (h : List ℤ) := bends (0::0::h ++ [0,0])
def energy (h : List ℤ) := ((curve h).map fun x => x^2).sum
def above (h : List ℤ) : Prop := ∀ x ∈ h, 0 ≤ x

def roundingBound : Prop :=
  ∀ n A : ℕ, 2 ≤ n →
    let D : ℤ := Nat.choose (n+3) 5
    ∃ h : List ℤ, h.length+1 = n ∧ above h ∧ h.sum = A ∧
      4 * energy h * D ≤ 24*(A : ℤ)^2 + max (28*D) (((n : ℤ)+1)*D)

-- Supporting lemmas
def poly (n i : ℤ) := i*(i+1)*(n-i)*(n-i+1)
theorem fourth (n i : ℤ) :
    poly n (i-2) - 4*poly n (i-1) + 6*poly n i - 4*poly n (i+1) + poly n (i+2) = 24 := by
  unfold poly
  ring

def q7 : List ℤ := [21,45,60,60,45,21]
def h7 : List ℤ := [11,23,30,30,22,10]
theorem atHalf : q7.sum = 252 ∧ h7.sum = 126 ∧ energy h7 = 380 := by decide +kernel
theorem errors : List.zipWith (fun x y => (2*x-y)^2) (curve h7) (curve q7) =
    [1,1,1,1,1,1,1,1] := by decide +kernel
theorem discreteFloor (z : ℤ) : 1 ≤ (2*z+1)^2 := by
  rcases le_or_gt 0 z with h | h
  · nlinarith [sq_nonneg z]
  · have : z ≤ -1 := by omega
    nlinarith [sq_nonneg (z+1)]

end Beams.Rounding
end
