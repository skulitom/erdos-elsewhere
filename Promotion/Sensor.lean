import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-344 · Watching the largest label. -/

noncomputable section
namespace Promotion.Sensor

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

def see (v : Word) (n : ℕ) := (run n v).getLast?
def polynomial : Prop :=
  ∃ C d : ℕ, ∀ m : ℕ, 1 ≤ m → ∀ vs : List Word, vs.Nodup →
    (∀ v ∈ vs, ballot m 2 v) →
    (∀ v ∈ vs, ∀ u ∈ vs, ∀ n, see v n = see u n) →
    vs.length ≤ C*m^d

-- Supporting lemmas
def a := [true,true,true,true,true,false,false,true,true,true,false,false,false,true,true,false,false,false]
def b := [true,true,true,true,true,false,false,false,true,true,false,false,true,true,true,false,false,false]
theorem distinct : a ≠ b := by decide +kernel
theorem swap : run 5 a = b ∧ run 5 b = a := by decide +kernel
theorem firstBlock (n : ℕ) (h : n < 5) : see a n = see b n := by
  match n with
  | 0 | 1 | 2 | 3 | 4 => decide +kernel
  | _+5 => omega
theorem invisible (n : ℕ) : see a n = see b n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 5
    · exact firstBlock n hn
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt hn)
    rw [Nat.add_comm]
    change (run k (run 5 a)).getLast? = (run k (run 5 b)).getLast?
    rw [swap.1, swap.2]
    exact (ih k (by omega)).symm

end Promotion.Sensor
end
