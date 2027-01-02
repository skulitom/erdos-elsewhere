import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-483 · The price of banning a sixth pattern. -/

noncomputable section
namespace Calendars.Variety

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

def fivePatterns : Prop :=
  ∀ d : ℕ, 1 ≤ d → ∀ A, margins 3 d A → ∀ s, realizes 3 d A s →
    ∃ u, realizes 3 d A u ∧ u.eraseDups.length ≤ 5 ∧
      3*peak 3 A u ≤ 3*peak 3 A s + d
def exampleA := lookup [[7,5,4],[6,3,7],[3,8,5]]
def full : Calendar := [[0,2,1],[1,0,2],[2,1,0],[0,2,1],[1,0,2],[0,2,1],[2,0,1],[0,1,2],[1,2,0],[2,0,1],[0,2,1],[1,0,2],[0,2,1],[2,1,0],[1,0,2],[0,2,1]]
def few : Calendar := [[0,1,2],[2,0,1],[1,2,0],[0,2,1],[0,2,1],[1,0,2],[2,0,1],[0,1,2],[1,2,0],[0,2,1],[1,0,2],[2,0,1],[0,2,1],[0,1,2],[1,2,0],[2,0,1]]

-- Supporting lemmas
theorem six : full.eraseDups.length = 6 := by decide +kernel
theorem five : few.eraseDups.length = 5 := by decide +kernel
set_option maxHeartbeats 5000000 in
theorem fast : peak 3 exampleA full = 9 := by decide +kernel
set_option maxHeartbeats 5000000 in
theorem sparseError : peak 3 exampleA few = 14 := by decide +kernel
theorem comparison : 3*(14:ℕ) ≤ 3*9+16 := by decide

end Calendars.Variety
end
