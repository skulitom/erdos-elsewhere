import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-040 · One day of grace. -/

noncomputable section
namespace Rosters.Gaps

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

def oneDay : Prop :=
  ∀ v : Roster, v ≠ [] → ∃ w : Roster, w.Perm v ∧ regular 1 w

-- Supporting lemmas
def six : Roster := [2,1,2,1,2,0]

theorem positive_gap (w : Roster) (i : ℕ) : 0 < gap w i := by unfold gap; omega

theorem regular_mono (w : Roster) (a b : ℕ) (hab : a ≤ b)
    (h : regular a w) : regular b w := by
  intro i hi
  have H := h i hi
  simp only [timely, decide_eq_true_eq] at H ⊢
  omega

theorem two_gaps : gap six 1 = 2 ∧ gap six 3 = 4 := by decide +kernel

theorem needs_grace : ¬ regular 0 six ∧ regular 1 six := by
  unfold regular
  decide +kernel

end Rosters.Gaps
end
