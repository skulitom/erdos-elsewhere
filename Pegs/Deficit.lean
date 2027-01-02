import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Nat.Log

/-! EE-462 · The missing half of a row. -/

noncomputable section
namespace Pegs.Deficit

abbrev Board := ℕ → ℕ → Bool
def rightFirst : Board := fun _ _ => false
def leftFirst : Board := fun _ _ => true

-- Count the balls in the first j bins after r rows.
def count (b : Board) (t : ℕ) : ℕ → ℕ → ℕ
  | 0, 0 => 0
  | 0, _+1 => t
  | _+1, 0 => 0
  | r+1, j+1 => (count b t r j + count b t r (j+1) + (b r j).toNat)/2

def drift (b : Board) (n t j : ℕ) : ℤ :=
  (t : ℤ) * count rightFirst (2^n) n j - (2:ℤ)^n * count b t n j

def peak (n : ℕ) (d : ℝ) :=
  (∃ t < 2^n, ∃ j ≤ n+1, (drift rightFirst n t j : ℝ) = d*2^n) ∧
  ∀ t < 2^n, ∀ j ≤ n+1, (drift rightFirst n t j : ℝ) ≤ d*2^n
def halfGap : Prop :=
  ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ N : ℕ, ∀ n ≥ N, ∃ d, peak n d ∧
    c * Real.sqrt ((n:ℝ) * Nat.log 2 n) ≤ (n:ℝ)/2-d ∧
    (n:ℝ)/2-d ≤ C * Real.sqrt ((n:ℝ) * Nat.log 2 n)

-- Supporting lemmas
theorem fullRow : (List.range 6).map (count rightFirst 16 4) = [0,1,5,11,15,16] := by decide +kernel
theorem gapFour : drift rightFirst 4 2 3 = 22 := by decide +kernel
theorem reversed : drift leftFirst 4 2 2 = -22 := by decide +kernel
set_option maxHeartbeats 1600000 in
theorem gapEight : drift rightFirst 8 114 5 = 662 := by decide +kernel

end Pegs.Deficit
end
