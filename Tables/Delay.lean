import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-211 · How much can parentheses hide?. -/

noncomputable section
namespace Tables.Delay

abbrev Board := List (List ℕ)
def op (a : Board) (i j : ℕ) := ((a[i]?.getD [])[j]?).getD 0

def valid (a : Board) : Prop :=
  0 < a.length ∧ (∀ row ∈ a, row.length = a.length) ∧ ∀ i ∈ List.range a.length,
    op a i 0 = i ∧
    (∀ j ∈ List.range a.length, op a i j < a.length ∧ op a i j = op a j i) ∧
    ((List.range a.length).map (op a i)).Nodup

def delay (a : Board) : Prop :=
  let n := a.length
  (∀ i ∈ List.range n, op a 1 i = (i+1)%n) ∧
  (∀ i ∈ List.range n, ∀ j ∈ List.range n, i+j < n-2 → op a i j = i+j) ∧
  ∃ i ∈ List.range n, ∃ j ∈ List.range n, i+j = n-2 ∧ op a i j ≠ i+j

def changed (a : Board) :=
  let n := a.length
  ((List.range n).map fun i =>
    ((List.range n).filter fun j => op a i j != (i+j)%n).length).sum

def triangle : Prop :=
  ∀ m : ℕ, 0 < m → ∀ N : ℕ, ∃ a, valid a ∧ N ≤ a.length ∧ 6 ≤ a.length ∧
    delay a ∧ m*a.length^2 ≤ 2*m*changed a + 2*a.length^2

-- Supporting lemmas
def sample : Board :=
  [[0,1,2,3,4,5,6,7,8],
   [1,2,3,4,5,6,7,8,0],
   [2,3,4,5,6,8,0,1,7],
   [3,4,5,6,7,0,8,2,1],
   [4,5,6,7,8,1,3,0,2],
   [5,6,8,0,1,7,2,4,3],
   [6,7,0,8,3,2,1,5,4],
   [7,8,1,2,0,4,5,3,6],
   [8,0,7,1,2,3,4,6,5]]

theorem square : valid sample := by unfold valid; decide +kernel
theorem firstSplit : delay sample := by unfold delay; decide +kernel
theorem different : op sample 2 5 = 8 ∧ op sample 1 6 = 7 := by decide +kernel
theorem total : changed sample = 36 := by decide +kernel

end Tables.Delay
end
