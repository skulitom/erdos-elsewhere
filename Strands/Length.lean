import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-362 · Avoiding a long piece. -/

noncomputable section
namespace Strands.Length

abbrev Strand := List ℕ
abbrev Owners := List Bool

def strand (k : ℕ) (w : Strand) : Bool :=
  w.length == 4*k && (List.range k).all fun i => w.count i == 4
def runs (x : Bool) (m : ℕ) : Owners → List ℕ
  | [] => [m]
  | y::ys => if x == y then runs y (m+1) ys else m :: runs y 1 ys
def pieces : Owners → List ℕ
  | [] => []
  | x::xs => runs x 1 xs
def fair (k : ℕ) (w : Strand) (v : Owners) : Bool :=
  w.length == v.length && (pieces v).length ≤ k+1 &&
    (List.range k).all fun i => ((w.zip v).count (i,true)) == 2
def tails : ℕ → ℕ → Bool → List Owners
  | 0, _, _ => [[]]
  | n+1, k, b =>
    ((tails n k b).map (b :: ·)) ++
    (if k = 0 then [] else (tails n (k-1) (!b)).map ((!b) :: ·))
def choices (k : ℕ) (w : Strand) :=
  (((tails (w.length-1) k false).map (false :: ·))).filter (fair k w)

def shortPieces : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ w, strand k w = true →
    ∃ v, fair k w v = true ∧ ∀ r ∈ pieces v, r ≤ 3*k/2+1

-- Supporting lemmas
def exampleOwners := [false,false,true,true,true,true,true,false,false,false,false,true]
set_option maxHeartbeats 1800000 in
theorem unique : choices 3 [0,0,0,0,1,2,1,1,1,2,2,2] = [exampleOwners] := by decide +kernel
theorem lengths : pieces exampleOwners = [2,5,4,1] := by decide +kernel
def large := [false,true,true,true,true,true,false,false,false,false,false,false,false,true,true,true]
theorem fourFair : fair 4 [0,0,0,1,1,2,3,2,0,1,2,1,3,3,3,2] large = true := by decide +kernel
theorem seven : pieces large = [1,5,7,3] := by decide +kernel

end Strands.Length
end
