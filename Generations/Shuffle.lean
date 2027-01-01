import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-368 · Randomizing the environment. -/

noncomputable section
namespace Generations.Shuffle

abbrev Schedule := List Bool
-- false = two children on success, true = three. Earliest generation first.
def block (k : Bool) (m : ℕ) := List.replicate m k
def balanced (m : ℕ) (v : Schedule) : Prop := v.count true = m ∧ v.count false = m
def step (k : Bool) (x : ℝ) :=
  if k then x-x^2+x^3/3 else x-x^2/2
def survive : Schedule → ℝ
  | [] => 1
  | k::v => step k (survive v)
def reciprocal (v : Schedule) : ℝ := (survive v)⁻¹

def schedules : ℕ → List Schedule
  | 0 => [[]]
  | n+1 => ((schedules n).map (false :: ·)) ++ ((schedules n).map (true :: ·))
def values (m : ℕ) :=
  (((schedules (2*m)).filter fun v => v.count true == m).map reciprocal)
def mean (xs : List ℝ) := xs.sum / xs.length
def variance (m : ℕ) :=
  let xs := values m
  mean (xs.map fun x => (x - mean xs)^2)
def positiveLimit : Prop :=
  ∃ L : ℝ, 0 < L ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ m : ℕ, N ≤ m → |variance m - L| < ε

-- Supporting lemmas
theorem firstValues : values 1 = [18/5,24/7] := by
  change [reciprocal [false,true], reciprocal [true,false]] = _
  norm_num [reciprocal, survive, step]
theorem firstMean : mean (values 1) = 123/35 := by
  rw [firstValues]; norm_num [mean]
theorem firstVariance : variance 1 = 9/1225 := by
  dsimp only [variance]
  rw [firstMean, firstValues]
  norm_num [mean]
theorem positive : 0 < variance 1 := by rw [firstVariance]; norm_num

end Generations.Shuffle
end
