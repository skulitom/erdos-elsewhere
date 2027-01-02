import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.NormNum

/-! EE-464 · Noise at the central cut. -/

noncomputable section
namespace Pegs.Noise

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

def setting (m : ℕ) : Board := fun r j => m.testBit (r*(r+1)/2+j)
def boards (n : ℕ) : ℕ := 2^(n*(n+1)/2)
def total (n : ℕ) : ℕ :=
  ((List.range (boards n)).map fun m =>
    ((List.range (2^n)).map fun t =>
      (drift (setting m) n t ((n+1)/2)).natAbs ^ 2).sum).sum
def meanSquare (n : ℕ) : ℝ := (total n : ℝ) / (boards n * (2:ℝ)^(3*n))
def varianceLimit : Prop :=
  ∃ v : ℝ, 0 < v ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    |meanSquare n - v * Real.sqrt n| ≤ ε * Real.sqrt n

-- Supporting lemmas
theorem boardCount : boards 5 = 32768 := by decide +kernel
theorem firstSum : total 1 = 2 := by decide +kernel
theorem secondSum : total 2 = 80 := by decide +kernel
theorem meanTwo : meanSquare 2 = 5/32 := by
  unfold meanSquare
  rw [secondSum, show boards 2 = 8 by decide]
  norm_num

end Pegs.Noise
end
