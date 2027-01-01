import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-043 · Every handoff once. -/

noncomputable section
namespace Rosters.Handoffs

abbrev Roster := List ℕ

def day (w : Roster) (i : ℕ) := w[i % w.length]?.getD 0

def gap (w : Roster) (i : ℕ) : ℕ :=
  1 + ((List.range w.length).find? fun j =>
    day w (i+1+j) == day w i).getD w.length

def handoffs (w : Roster) : List (ℕ × ℕ) :=
  (List.range w.length).map fun i => (day w i, day w (i+1))

abbrev tour (n : ℕ) (w : Roster) : Prop :=
  w.length = n*(n-1) ∧ (handoffs w).Nodup ∧
    (handoffs w).all (fun e => decide (e.1 < n ∧ e.2 < n ∧ e.1 ≠ e.2)) = true

abbrev spread (n k : ℕ) (w : Roster) : Prop :=
  (List.range w.length).all (fun i => decide
    (n ≤ gap w i + k ∧ gap w i ≤ n+k)) = true

def threeDays : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∃ w : Roster, tour n w ∧ spread n 3 w

-- Supporting lemmas
def four : Roster := [0,1,2,3,0,2,1,3,2,0,3,1]

theorem handoff_count (w : Roster) : (handoffs w).length = w.length := by
  simp [handoffs]

theorem four_tour : tour 4 four := by decide +kernel

theorem four_bounds : spread 4 2 four ∧ ¬ spread 4 1 four := by decide +kernel

theorem extreme_gaps : gap four 8 = 6 ∧ gap four 11 = 2 := by decide +kernel

end Rosters.Handoffs
end
