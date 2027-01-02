import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-482 · One unit of slack. -/

noncomputable section
namespace Calendars.Four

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

def oneUnit : Prop :=
  ∀ n d : ℕ, 2 ≤ n → 1 ≤ d → ∀ A, margins n d A →
    ∃ s, realizes n d A s ∧ peak n A s ≤ d
def exampleA := lookup [[3,1,1,1],[1,3,0,2],[1,2,3,0],[1,0,2,3]]
def sample : Calendar :=
  [[0,1,2,3],[0,1,2,3],[1,3,0,2],[0,3,1,2],[2,0,1,3],[3,1,2,0]]

-- Supporting lemmas
theorem touches : error exampleA sample 2 0 0 = 6 := by decide +kernel
theorem sends : visits sample 1 3 = 2 := by decide +kernel
theorem totals : (List.range 4).map (visits sample 0) = [3,1,1,1] := by decide +kernel
set_option maxHeartbeats 2400000 in
theorem attainable : peak 4 exampleA sample = 6 := by decide +kernel
theorem parity (t : ℕ) : t*2 ≠ 3 := by omega

end Calendars.Four
end
