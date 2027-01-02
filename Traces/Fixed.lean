import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-458 · A square-root number of breaks. -/

noncomputable section
namespace Traces.Fixed

abbrev Word := List Bool
def outputs : ℕ → Word → List Word
  | 0, w => [w]
  | _+1, [] => []
  | d+1, a::w => outputs d w ++ (outputs (d+1) w).map (a :: ·)
def pairs (l : List Word) := (l.map fun w => l.count w).sum
def score (d : ℕ) (v : Word) := pairs (outputs d v)
def best (n d : ℕ) (v : Word) :=
  v.length = n ∧ ∀ w : Word, w.length = n → score d v ≤ score d w

def scaled (n d : ℕ) (v : Word) :=
  ((score d v:ℝ) - (Nat.choose n d:ℝ))^2 / (n:ℝ)^(2*d-1)
def target (d : ℕ) : ℝ :=
  8 / ((Nat.factorial (d-1):ℝ) * (Nat.factorial (d-2):ℝ))
def fixedLoss : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    ∀ v, best n d v → |scaled n d v - target d| < ε

-- Supporting lemmas
theorem gap (x y : ℝ) : (x+y)^2 - 4*x*y = (x-y)^2 := by ring
theorem lower (x y : ℝ) : 4*x*y ≤ (x+y)^2 := by nlinarith [sq_nonneg (x-y)]
theorem repeated : score 2 [true,true,true,true] = 36 := by decide +kernel
theorem small : score 3 [true,false,false,true] = 8 := by decide +kernel
theorem constants : target 2 = 8 ∧ target 3 = 4 := by norm_num [target, Nat.factorial]

end Traces.Fixed
end
