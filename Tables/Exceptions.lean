import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-210 · Only the forced triples. -/

noncomputable section
namespace Tables.Exceptions

abbrev Board := List (List ℕ)
def op (a : Board) (i j : ℕ) := ((a[i]?.getD [])[j]?).getD 0

def valid (a : Board) : Prop :=
  0 < a.length ∧ (∀ row ∈ a, row.length = a.length) ∧ ∀ i ∈ List.range a.length,
    op a i 0 = i ∧
    (∀ j ∈ List.range a.length, op a i j < a.length ∧ op a i j = op a j i) ∧
    ((List.range a.length).map (op a i)).Nodup

def fails (a : Board) (i j k : ℕ) : Bool :=
  op a (op a i j) k != op a i (op a j k)

def defects (a : Board) :=
  let r := List.range a.length
  (r.map fun i => (r.map fun j => (r.filter (fails a i j)).length).sum).sum

def forcedOnly : Prop :=
  ∃ K : ℕ, ∀ k ≥ K, ∃ a, valid a ∧ a.length = 6*k+4 ∧
    (∀ i ∈ List.range a.length, op a i i = 0) ∧
    defects a = (a.length-1)^2*(a.length-2)

-- Supporting lemmas
def six : Board :=
  [[0,1,2,3,4,5],
   [1,0,5,4,2,3],
   [2,5,0,1,3,4],
   [3,4,1,0,5,2],
   [4,2,3,5,0,1],
   [5,3,4,2,1,0]]
def eight : Board :=
  [[0,1,2,3,4,5,6,7],
   [1,0,3,4,2,6,7,5],
   [2,3,0,5,7,1,4,6],
   [3,4,5,0,6,7,1,2],
   [4,2,7,6,0,3,5,1],
   [5,6,1,7,3,0,2,4],
   [6,7,4,1,5,2,0,3],
   [7,5,6,2,1,4,3,0]]

theorem boards : valid six ∧ valid eight := by unfold valid; decide +kernel
theorem diagonal : (∀ i ∈ List.range 6, op six i i = 0) ∧
    (∀ i ∈ List.range 8, op eight i i = 0) := by decide +kernel

set_option maxHeartbeats 1200000 in
theorem counts : defects six = 100 ∧ defects eight = 294 := by decide +kernel

theorem middle (x y z : ℝ) (h : (x+y)/2 + z = x + (y+z)/2) : x = z := by
  linarith

end Tables.Exceptions
end
