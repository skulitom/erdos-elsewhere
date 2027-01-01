import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-217 · Two octagons, one bag. -/

noncomputable section
namespace Friezes.Twins

abbrev Ray := ℕ × ℕ
abbrev Row := List Ray
def seed : Row := [(1,0),(0,1)]

def weight (x y : Ray) := (x.1*y.2-x.2*y.1)+(x.2*y.1-x.1*y.2)

def addAt (a : Row) (i : ℕ) : Row :=
  let x := a[i]?.getD (0,0)
  let y := a[i+1]?.getD (0,0)
  a.take (i+1) ++ [(x.1+y.1,x.2+y.2)] ++ a.drop (i+1)

def row (p : List ℕ) := p.foldl addAt seed

def legal (p : List ℕ) : Prop :=
  ∀ i ∈ List.range p.length, p[i]?.getD (i+1) ≤ i

def weights : Row → List ℕ
  | [] => []
  | x :: xs => xs.map (weight x) ++ weights xs

def bag (w : List ℕ) := weights (row w)

def profile (a : Row) := (List.range a.length).map fun i =>
  weight (a[(i+a.length-1)%a.length]?.getD (0,0)) (a[(i+1)%a.length]?.getD (0,0))

def shift (t : List ℕ) (i : ℕ) := t.drop i ++ t.take i

def distinct (s t : List ℕ) : Prop :=
  ∀ i ∈ List.range t.length, s ≠ shift t i ∧ s ≠ shift t.reverse i

def twins : Prop :=
  ∀ m : ℕ, ∃ ps : List (List ℕ), m ≤ ps.length ∧ (∀ p ∈ ps, legal p) ∧
    ps.Pairwise (fun p q => (bag p).Perm (bag q) ∧ distinct (profile (row p)) (profile (row q)))

-- Supporting lemmas
def left := [0,1,2,3,4,3]
def right := [0,1,2,3,3,2]

theorem allowed : legal left ∧ legal right := by unfold legal; decide +kernel
theorem same : (bag left).Perm (bag right) := by decide +kernel
theorem sizes : profile (row left) = [1,2,2,3,1,3,1,5] ∧
    profile (row right) = [1,2,3,1,4,1,2,4] := by decide +kernel
theorem different : distinct (profile (row left)) (profile (row right)) := by
  unfold distinct; decide +kernel

end Friezes.Twins
end
