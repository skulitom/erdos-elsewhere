import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-041 · The shift exchange. -/

noncomputable section
namespace Rosters.Swaps

abbrev Roster := List ℕ

def day (w : Roster) (i : ℕ) := w[i % w.length]?.getD 0

def gap (w : Roster) (i : ℕ) : ℕ :=
  1 + ((List.range w.length).find? fun j =>
    day w (i+1+j) == day w i).getD w.length

def timely (w : Roster) (k i : ℕ) : Bool :=
  let m := w.count (day w i)
  decide (w.length / m ≤ gap w i + k ∧ gap w i ≤ (w.length+m-1)/m + k)

def regular (k : ℕ) (w : Roster) : Prop :=
  ∀ i ∈ List.range w.length, timely w k i = true

def exchange (w : Roster) (i : ℕ) : Roster :=
  let j := (i+1) % w.length
  (w.set i (day w j)).set j (day w i)

def route : ℕ → Roster → Roster → Prop
  | 0, u, v => u = v
  | t+1, u, v => ∃ i < u.length, regular 1 (exchange u i) ∧ route t (exchange u i) v

def connected : Prop :=
  ∀ u v : Roster, u.Perm v → regular 1 u → regular 1 v → ∃ t, route t u v

-- Supporting lemmas
def first : Roster := [0,1,2,0,1,2]
def mid : Roster := [0,2,1,0,1,2]
def last : Roster := [0,2,1,0,2,1]

theorem endpoints : regular 0 first ∧ regular 0 last := by
  unfold regular
  decide +kernel

theorem middle : ¬ regular 0 mid ∧ regular 1 mid := by
  unfold regular
  decide +kernel

theorem two_swaps : route 2 first last := by
  refine ⟨1, by decide, ?_, ?_⟩
  · exact middle.2
  change route 1 mid last
  refine ⟨4, by decide, ?_, ?_⟩
  · change regular 1 last
    unfold regular
    decide +kernel
  · rfl

end Rosters.Swaps
end
