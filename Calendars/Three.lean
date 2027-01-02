import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-481 · Never a full meeting late. -/

noncomputable section
namespace Calendars.Three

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
def error (A : Table) (s : Calendar) (t i j : ℕ) :=
  let a := s.length * visits (s.take t) i j
  let b := t * A i j
  (a-b)+(b-a)
def peak (n : ℕ) (A : Table) (s : Calendar) :=
  (((List.range (s.length+1)).flatMap fun t => (List.range n).flatMap fun i =>
    (List.range n).map fun j => error A s t i j)).foldl max 0
def lookup (l : List Day) : Table := fun i j => ((l[i]?.getD [])[j]?).getD 0

def strictThree : Prop :=
  ∀ d : ℕ, 1 ≤ d → ∀ A, margins 3 d A → ∃ s, realizes 3 d A s ∧ peak 3 A s < d
def exampleA := lookup [[2,1,1],[2,1,1],[0,2,2]]
def sample : Calendar := [[0,1,2],[2,0,1],[0,2,1],[1,0,2]]

-- Supporting lemmas
theorem firstDay : error exampleA sample 1 1 1 = 3 := by decide +kernel
theorem even : visits (sample.take 2) 0 0 = 1 := by decide +kernel
theorem endCount : visits sample 2 1 = 2 := by decide +kernel
set_option maxHeartbeats 1500000 in
theorem fullPeak : peak 3 exampleA sample = 3 := by decide +kernel

end Calendars.Three
end
