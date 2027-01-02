import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Data.Real.Sqrt

/-! EE-459 · More collisions than counting predicts?. -/

noncomputable section
namespace Traces.Rate

abbrev Word := List Bool
def outputs : ℕ → Word → List Word
  | 0, w => [w]
  | _+1, [] => []
  | d+1, a::w => outputs d w ++ (outputs (d+1) w).map (a :: ·)
def pairs (l : List Word) := (l.map fun w => l.count w).sum
def score (d : ℕ) (v : Word) := pairs (outputs d v)
def best (n d : ℕ) (v : Word) :=
  v.length = n ∧ ∀ w : Word, w.length = n → score d v ≤ score d w

def total (v : Word) := ((List.range (v.length+1)).map fun d => score d v).sum
def strictRate : Prop :=
  ∃ c : ℝ, 3/2+Real.sqrt 2 < c ∧ ∃ N : ℕ, ∀ v : Word,
    N ≤ v.length → c^v.length ≤ (total v:ℝ)

-- Supporting lemmas
theorem mixed : total [false,true,true,false] = 26 := by decide +kernel
theorem alternating : total [false,true,false,true] = 26 := by decide +kernel
theorem constant : total [false,false,false,false] = 70 := by decide +kernel
theorem base (s : ℝ) (h : s^2 = 2) : (1+s/2)^2 = 3/2+s := by nlinarith

end Traces.Rate
end
