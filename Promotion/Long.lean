import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-341 · A long cycle in two rows. -/

noncomputable section
namespace Promotion.Long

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

def seed (m : ℕ) : Word :=
  List.replicate (m-1) true ++ [false,true,false,false,true,true] ++
    List.replicate (m-3) false
def firstReturn (v : Word) (k : ℕ) :=
  0 < k ∧ run k v = v ∧ ∀ j < k, 0 < j → run j v ≠ v

def longest : Prop :=
  ∀ m : ℕ, 6 ≤ m →
    let bound := 4*m^2-2*m-18
    ballot m 2 (seed m) ∧ firstReturn (seed m) bound ∧
      ∀ v, ballot m 2 v → ∃ k : ℕ, 0 < k ∧ k ≤ bound ∧ run k v = v

-- Supporting lemmas
theorem start : seed 6 = [true,true,true,true,true,false,true,false,false,true,true,false,false,false] := by decide +kernel
theorem first : step (seed 6) = [true,true,true,true,false,true,false,false,true,true,false,false,false,true] := by decide +kernel
theorem halfWay : run 57 (seed 6) = [true,true,false,false,true,true,false,true,true,false,false,false,true,true] := by decide +kernel
theorem back : run 114 (seed 6) = seed 6 := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem noEarlier :
    ((List.range 113).all fun i => run (i+1) (seed 6) != seed 6) = true := by decide +kernel

end Promotion.Long
end
