import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-039 · A vote across every chord. -/

noncomputable section
namespace Chords.Balance

abbrev Chord := ℕ × ℕ

def cross (a b : Chord) : Bool := decide
  ((a.1 < b.1 ∧ b.1 < a.2 ∧ a.2 < b.2) ∨
   (b.1 < a.1 ∧ a.1 < b.2 ∧ b.2 < a.2))

abbrev perfect (n : ℕ) (M : List Chord) : Prop :=
  M.length = n ∧ M.all (fun a => decide (a.1 < a.2 ∧ a.2 < 2*n)) = true ∧
    (M.flatMap fun a => [a.1, a.2]).Nodup

abbrev legal (n : ℕ) (M : List Chord) : Prop :=
  perfect n M ∧ M.all (fun a => M.all fun b => M.all fun c =>
    !(cross a b && cross b c && cross c a)) = true

def closeVote (k : ℕ) (votes : List Bool) : Bool :=
  decide ((votes.count true ≤ votes.count false + k) ∧
    (votes.count false ≤ votes.count true + k))

def balanced (k : ℕ) (M : List Chord) (paint : Chord → Bool) : Bool :=
  M.all fun a => closeVote k ((M.filter (cross a)).map paint)

def withinTwo : Prop :=
  ∀ n : ℕ, ∀ M : List Chord, legal n M →
    ∃ paint : Chord → Bool, balanced 2 M paint = true

-- Supporting lemmas
def cycle5 : List Chord := [(0,3),(2,5),(4,7),(6,9),(1,8)]

theorem cycle_allowed : legal 5 cycle5 := by decide +kernel

theorem cycle_forces_two (p : Chord → Bool) : balanced 1 cycle5 p = false := by
  have bad : ∀ a b c d e : Bool,
      (closeVote 1 [b,e] && closeVote 1 [a,c] && closeVote 1 [b,d] &&
       closeVote 1 [c,e] && closeVote 1 [a,d]) = false := by decide +kernel
  simpa only [balanced, cycle5, List.all_cons, List.all_nil, Bool.and_true,
    Bool.and_assoc] using bad (p (0,3)) (p (2,5)) (p (4,7)) (p (6,9)) (p (1,8))

theorem cycle_upper : balanced 2 cycle5 (fun _ => true) = true := by decide +kernel

end Chords.Balance
end
