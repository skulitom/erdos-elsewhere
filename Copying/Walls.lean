import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.NormNum

/-! EE-559 · Can an observer see the direction? -/

noncomputable section
namespace Copying.Walls

abbrev RingWord := List Bool
def readAt (v : RingWord) (i : ℕ) := v[i % v.length]?.getD false
def step (v : RingWord) (r : Bool) (i : ℕ) :=
  v.set i (readAt v (if r then i+1 else i+v.length-1))

def walls (v : RingWord) :=
  ((List.range v.length).filter fun i => readAt v i != readAt v (i+1)).length


-- The direction is chosen before the next uniform site is drawn.
def paths (high : Bool) : List ℕ → RingWord → ℕ
  | [], _ => 1
  | b::bs, v =>
    let score := fun r : Bool => ((List.range v.length).map fun i =>
      let w := step v r i
      if walls w = b then paths high bs w else 0).sum
    if high then max (score false) (score true) else min (score false) (score true)

def blind : Prop :=
  ∀ v : RingWord, 3 ≤ v.length → ∀ bs, paths true bs v = paths false bs v

-- Supporting lemmas
theorem noSteps (r : Bool) (v : RingWord) : paths r [] v = 1 := rfl
theorem preserved (v : RingWord) (r : Bool) (i : ℕ) :
    (step v r i).length = v.length := by simp [step]
theorem initial : walls [false,true,false,true] = 4 := by decide
theorem forced : paths false [2] [false,true,false,true] = 4 := by decide +kernel
theorem possible : paths true [2,0] [false,true,false,true] = 4 := by decide +kernel

end Copying.Walls
end
