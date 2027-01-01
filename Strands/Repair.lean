import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-364 · One swap undoes half the work. -/

noncomputable section
namespace Strands.Repair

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

def changes (u v : Owners) :=
  ((u.zip v).filter fun p => p.1 != p.2).length

def fragile : Prop :=
  ∀ k : ℕ, 2 ≤ k →
    ∃ (a b : Strand) (i j : ℕ) (v : Owners),
      let w := a ++ i::j::b
      let z := a ++ j::i::b
      i ≠ j ∧ strand k w = true ∧ fair k w v = true ∧
      (∃ u, fair k z u = true) ∧
      ∀ u, fair k z u = true → 2*k ≤ changes u v

-- Supporting lemmas
def old := [false,false,false,true,true,true,true,false]
def newOwners := [false,true,true,true,true,false,false,false]
theorem initial : fair 2 [0,0,1,0,1,1,0,1] old = true := by decide +kernel
theorem onlyOne : choices 2 [0,0,0,1,1,1,0,1] = [newOwners] := by decide +kernel
theorem apart : changes old newOwners = 4 := by decide +kernel
theorem reversed : changes old (newOwners.map (!·)) = 4 := by decide +kernel

end Strands.Repair
end
