import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-461 · One ball per bin. -/

noncomputable section
namespace Pegs.Train

abbrev Board := ℕ → ℕ → Bool
def rightFirst : Board := fun _ _ => false
def leftFirst : Board := fun _ _ => true

-- Count the balls in the first j bins after r rows.
def count (b : Board) (t : ℕ) : ℕ → ℕ → ℕ
  | 0, 0 => 0
  | 0, _+1 => t
  | _+1, 0 => 0
  | r+1, j+1 => (count b t r j + count b t r (j+1) + (b r j).toNat)/2

def lined (t n : ℕ) := t ≤ n+1 ∧
  ∀ j : ℕ, j ≤ n+1 → count rightFirst t n j = t+j-(n+1)
def firstLine (t n : ℕ) := lined t n ∧ ∀ m, m < n → ¬ lined t m
def squareRootDelay : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ T : ℕ, ∀ t : ℕ, T ≤ t → ∃ n, firstLine t n ∧
    |2*(t:ℝ)-n-Real.sqrt t| ≤ ε * Real.sqrt t

-- Supporting lemmas
theorem start (t j : ℕ) : count rightFirst t 0 (j+1) = t := rfl
theorem stillTogether : count rightFirst 4 3 1 = 0 := by decide +kernel
theorem lastSplit : (List.range 6).map (count rightFirst 4 4) = [0,0,1,2,3,4] := by decide +kernel
theorem timeFour : firstLine 4 4 := by
  constructor
  · refine ⟨by decide, ?_⟩
    intro j h
    have : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl <;> decide +kernel
  · intro m h hm
    have : m = 3 := by have := hm.1; omega
    subst m
    have := hm.2 1 (by decide)
    rw [stillTogether] at this
    omega

end Pegs.Train
end
