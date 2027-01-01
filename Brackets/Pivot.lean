import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Logic.Function.Iterate

/-! EE-151 · One movable seed. -/

noncomputable section
namespace Brackets.Pivot

abbrev Rule := ℕ → ℕ → Bool
abbrev Seed := List ℕ

def tournament (n : ℕ) (t : Rule) : Prop :=
  ∀ i < n, ∀ j < n, i ≠ j → t j i = !(t i j)

def draw (d : ℕ) (w : Seed) : Prop := w.Perm (List.range (2^d))

def roundOf (t : Rule) : Seed → Seed
  | a::b::w => (if t a b then a else b) :: roundOf t w
  | w => w

def champion (t : Rule) (d : ℕ) (w : Seed) := ((roundOf t)^[d] w).headD 0

def exchange (n s : ℕ) : Seed :=
  (List.range n).map fun i => if i = 0 then s else if i = s then 0 else i

def titles (d : ℕ) (t : Rule) :=
  (List.range (2^d)).map fun s => champion t d (exchange (2^d) s)

def pivotChampions : Prop :=
  ∀ D : ℕ, ∃ d ≥ D, 1 ≤ d ∧ ∃ t, tournament (2^d) t ∧
    (titles d t).eraseDups.length + 1 = 2^d

-- Supporting lemmas
def exceptions : List (ℕ × ℕ) :=
  [(0,1),(0,2),(0,3),(0,5),(0,6),(0,7),(1,2),(1,4),(1,5),(1,6),
   (2,3),(2,5),(3,4),(3,5),(3,6),(4,6),(4,7),(5,6),(6,7)]

def trial : Rule := fun i j =>
  if (min i j, max i j) ∈ exceptions then decide (j < i) else decide (i < j)

theorem complete (n : ℕ) : tournament n trial := by
  intro i _ j _ h
  unfold trial
  rw [min_comm j i,max_comm j i]
  split <;> rcases lt_or_gt_of_ne h with h' | h' <;> simp [h',not_lt_of_gt h']

theorem sequence : titles 3 trial = [1,1,3,2,4,5,7,6] := by decide +kernel
theorem sharp : (titles 3 trial).eraseDups.length = 7 := by rw [sequence]; decide

end Brackets.Pivot
end
