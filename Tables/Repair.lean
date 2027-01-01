import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-209 · Four damaged cells. -/

noncomputable section
namespace Tables.Repair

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

def changes (a b : Board) :=
  let r := List.range a.length
  (r.map fun i => (r.filter fun j => op a i j != op b i j).length).sum

def repair : Prop :=
  ∃ M : ℕ, ∀ m ≥ M, ∀ a, valid a → a.length = 2*m →
    defects a ≤ 16*(2*m-4) → ∃ b, valid b ∧ b.length = a.length ∧
      defects b = 0 ∧ changes a b ≤ 4

-- Supporting lemmas
def bad : Board :=
  [[0,1,2,3,4,5],
   [1,5,3,4,2,0],
   [2,3,4,5,0,1],
   [3,4,5,0,1,2],
   [4,2,0,1,5,3],
   [5,0,1,2,3,4]]

def good : Board :=
  [[0,1,2,3,4,5],
   [1,2,3,4,5,0],
   [2,3,4,5,0,1],
   [3,4,5,0,1,2],
   [4,5,0,1,2,3],
   [5,0,1,2,3,4]]

theorem squares : valid bad ∧ valid good := by unfold valid; decide +kernel
theorem failure : defects bad = 32 := by decide +kernel
theorem repairCost : defects good = 0 ∧ changes bad good = 4 := by decide +kernel
theorem lifts (m : ℕ) (h : 3 ≤ m) : 8*(4*m-8) = 16*(2*m-4) := by omega

end Tables.Repair
end
