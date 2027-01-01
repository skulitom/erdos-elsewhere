import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-277 · The first hole under a bent beam. -/

noncomputable section
namespace Beams.Holes

-- A list holds the n−1 interior heights. The endpoints and exterior are zero.
def bends : List ℤ → List ℤ
  | a::b::c::xs => (a-2*b+c) :: bends (b::c::xs)
  | _ => []

def curve (h : List ℤ) := bends (0::0::h ++ [0,0])
def energy (h : List ℤ) := ((curve h).map fun x => x^2).sum
def above (h : List ℤ) : Prop := ∀ x ∈ h, 0 ≤ x

def almostFull : Prop :=
  ∃ C : ℕ, ∀ n A : ℕ, 2 ≤ n → 3*A + C*n ≤ n^2 →
    ∃ h : List ℤ, h.length+1 = n ∧ above h ∧ h.sum = A ∧ energy h ≤ 6

-- Supporting lemmas
theorem sixteen : let h : List ℤ := [1,2,3,4,3,2,1]
                  h.sum = 16 ∧ energy h = 6 := by decide +kernel
theorem eighteen : let h : List ℤ := [1,3,4,4,3,2,1]
                   h.sum = 18 ∧ energy h = 6 := by decide +kernel
theorem moment (i x : ℤ) :
    (i-1)^2*x - 2*i^2*x + (i+1)^2*x = 2*x := by ring
theorem middlePiece (n s : ℤ) (h : n ≤ s) (k : s ≤ 2*n) :
    3*(n^2+(s-n)^2)-s^2 ≤ 2*n^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr k)]

end Beams.Holes
end
