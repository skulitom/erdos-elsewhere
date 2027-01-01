import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-114 · Start on any day. -/

noncomputable section
namespace Gardens.Calendar

def closeTo (n x y d : ℕ) : Prop :=
  x ≤ y+d ∧ y ≤ x+d ∨ x+n ≤ y+d ∨ y+n ≤ x+d

def calendar (k n : ℕ) (p : ℕ → ℕ) : Prop :=
  (∀ i < k, p i < n) ∧ ∀ r < k, ∀ x < n, ∃ i < k,
    closeTo n x (p i) ((i+r)%k)

def strictCalendarGap : Prop :=
  ∃ c N : ℕ, 1 ≤ c ∧ ∀ k n : ℕ, N ≤ k → 0 < n →
    ∀ p, calendar k n p → 3*c*n ≤ (2*c-1)*k^2

-- Supporting lemmas
theorem distinct_ages (a b m : ℕ) (ha : m ≤ a) (hb : m ≤ b) (h : a ≠ b) :
    2*m+1 ≤ a+b := by omega

theorem no_hole (a b x gap : ℕ) (h : gap ≤ a+b+1) (hx : x ≤ gap) :
    x ≤ a ∨ gap-x ≤ b := by omega

theorem fixed_margin (c k n : ℝ) (hc : 0 < c)
    (h : 3*c*n ≤ (2*c-1)*k^2) :
    n ≤ (2/3 - 1/(3*c))*k^2 := by
  have h3 : 0 < 3*c := by linarith
  apply (mul_le_mul_left h3).mp
  rw [← mul_assoc (3*c) _ (k^2), mul_sub, mul_one_div_cancel (ne_of_gt h3)]
  linarith

end Gardens.Calendar
end
