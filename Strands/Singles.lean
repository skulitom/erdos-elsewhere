import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-363 · A budget for loose beads. -/

noncomputable section
namespace Strands.Singles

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

def singletons : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ w, strand k w = true →
    ∃ v, fair k w v = true ∧ (pieces v).count 1 ≤ (k+1)/2

-- Supporting lemmas
def v := [false,true,true,true,true,true,false,false,false,false,false,true]
set_option maxHeartbeats 1800000 in
theorem unique : choices 3 [0,0,0,1,2,1,1,0,1,2,2,2] = [v] := by decide +kernel
theorem lengths : pieces v = [1,5,5,1] := by decide +kernel
theorem loose : (pieces v).count 1 = 2 := by decide +kernel
theorem oneSide (k t : ℕ) (hk : 1 ≤ k) (ht : t+1 ≤ k+1) : t < 2*k := by omega

end Strands.Singles
end
