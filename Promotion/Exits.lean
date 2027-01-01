import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-342 · How often does the slide drop?. -/

noncomputable section
namespace Promotion.Exits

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

def bottom : ℕ → Word → ℕ
  | 0, _ => 0
  | t+1, v =>
    let u := step v
    (if u.getLast? = some false then 1 else 0) + bottom t u

def exitBound : Prop :=
  ∀ m k : ℕ, 0 < m → 0 < k → ∀ v, ballot m k v →
    ∀ t, 0 < t → run t v = v → (m+k)*bottom t v ≤ m*t

-- Supporting lemmas
def high := [true,true,true,true,true,false,false,false]
def low := [true,true,true,false,true,false,true,false]
theorem short : run 5 high = high ∧ bottom 5 high = 3 := by decide +kernel
theorem longer : run 7 low = low ∧ bottom 7 low = 3 := by decide +kernel
theorem atBound : (3+2)*bottom 5 high = 3*5 := by rw [short.2]
theorem accounting (L m j : ℤ) (hj : 2 ≤ j) :
    -m+(L+1-j) ≤ -m+(L-1) := by omega

end Promotion.Exits
end
