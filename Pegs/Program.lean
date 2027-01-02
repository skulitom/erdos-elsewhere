import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Log

/-! EE-463 · One setting for every crowd. -/

noncomputable section
namespace Pegs.Program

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

def logarithmicBoard : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 2 ≤ n → ∃ b : Board, ∀ t j : ℕ, j ≤ n+1 →
    (drift b n t j).natAbs ≤ C * Nat.log 2 n * 2^n
def sample : Board := fun r _ => decide (r < 2)
def checkRow (t : ℕ) :=
  (List.range 5).all fun j => decide ((drift sample 3 t j).natAbs ≤ 4)

-- Supporting lemmas
theorem early : count sample 1 3 2 = 1 := by decide +kernel
theorem half : drift sample 3 1 2 = -4 := by decide +kernel
theorem full : (List.range 5).map (count sample 8 3) = [0,1,4,7,8] := by decide +kernel
theorem onePeriod : (List.range 8).all checkRow = true := by decide +kernel

end Pegs.Program
end
