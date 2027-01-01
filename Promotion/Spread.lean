import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-343 · A row sum that oscillates. -/

noncomputable section
namespace Promotion.Spread

abbrev Word := List Bool
def ballot (m k : ℕ) (v : Word) : Prop :=
  v.length = 2*m+k ∧ (v.filter id).length = m+k ∧
    ∀ i ≤ v.length, i ≤ 2*((v.take i).filter id).length
-- T = true. The initial T has been dropped and its unmatched height is h.
def shift : ℕ → Word → Word
  | _, [] => [true]
  | h, true::v => true :: shift (h+1) v
  | h, false::v => if h = 1 then true :: (v ++ [false]) else false :: shift (h-1) v
def step (v : Word) := shift 1 v.tail
def run : ℕ → Word → Word
  | 0, v => v
  | n+1, v => run n (step v)

def score (v : Word) : ℕ :=
  ((List.range v.length).map fun i => if v.getD i true then 0 else i+1).sum
def cap (m : ℕ) := ((m+1)*(m+2)+2)/3
def spread : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    (∀ v, ballot m 2 v → ∀ t, score v ≤ cap m + score (run t v)) ∧
    ∃ v, ballot m 2 v ∧ ∃ t, score v = cap m + score (run t v)

-- Supporting lemmas
def initial := [true,true,true,true,true,true,false,true,false,false,false,false]
theorem high : score initial = 49 := by decide +kernel
theorem later : run 25 initial = [true,true,true,false,false,false,true,false,true,true,true,false] := by decide +kernel
theorem low : score (run 25 initial) = 35 := by rw [later]; decide +kernel
theorem sharpFive : score initial = cap 5 + score (run 25 initial) := by
  rw [high, low]; decide +kernel
theorem rounded (m : ℕ) : (m+1)*(m+2) ≤ 3*cap m ∧ 3*cap m ≤ (m+1)*(m+2)+2 := by
  unfold cap
  omega

end Promotion.Spread
end
