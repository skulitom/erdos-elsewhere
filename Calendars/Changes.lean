import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-484 · How much rewiring?. -/

noncomputable section
namespace Calendars.Changes

abbrev Table := ℕ → ℕ → ℕ
abbrev Day := List ℕ
abbrev Calendar := List Day
def margins (n d : ℕ) (A : Table) :=
  ∀ i < n, ((List.range n).map (A i)).sum = d ∧
    ((List.range n).map fun j => A j i).sum = d
def visits (s : Calendar) (i j : ℕ) := (s.filter fun p => p[i]? == some j).length
def realizes (n d : ℕ) (A : Table) (s : Calendar) :=
  s.length = d ∧ (∀ p ∈ s, p.Perm (List.range n)) ∧
  ∀ i < n, ∀ j < n, visits s i j = A i j

def changes (p q : Day) := ((p.zip q).filter fun e => e.1 != e.2).length
def charge (s : Calendar) := ((s.zip s.tail).map fun e => changes e.1 e.2).sum
def cheapOrder : Prop :=
  ∀ n d : ℕ, 2 ≤ n → 1 ≤ d → ∀ A, margins n d A →
    ∃ s, realizes n d A s ∧ charge s ≤ 2*(n-1)^2
def sample : Calendar := [[0,1,2],[1,0,2],[1,2,0],[1,2,0],[2,1,0],[2,0,1],[2,0,1]]

-- Supporting lemmas
theorem rowZero : (List.range 3).map (visits sample 0) = [1,3,3] := by decide +kernel
theorem rowOne : (List.range 3).map (visits sample 1) = [3,2,2] := by decide +kernel
theorem rowTwo : (List.range 3).map (visits sample 2) = [3,2,2] := by decide +kernel
theorem paid : charge sample = 8 := by decide +kernel
theorem move : changes [0,1,2] [1,0,2] = 2 := by decide +kernel

end Calendars.Changes
end
