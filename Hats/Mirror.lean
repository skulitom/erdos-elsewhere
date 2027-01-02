import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-438 · No agreement on clockwise. -/

noncomputable section
namespace Hats.Mirror

abbrev Rule := List Bool → Bool
def bit (w : List Bool) (i : ℕ) := w[i % w.length]?.getD false
-- Index by the start of a window, so its hidden bit sits at i+r.
def view (r : ℕ) (w : List Bool) (i : ℕ) :=
  ((List.range r).map fun j => bit w (i+j)) ++
  ((List.range r).map fun j => bit w (i+r+1+j))
def hit (r : ℕ) (f : Rule) (w : List Bool) (i : ℕ) : Bool :=
  f (view r w i) == bit w (i+r)
def score (r : ℕ) (f : Rule) (w : List Bool) :=
  ((List.range w.length).filter (hit r f w)).length
def index (v : List Bool) := v.foldl (fun n x => 2*n + if x then 1 else 0) (0:ℕ)
def table (m : ℕ) : Rule := fun v => m.testBit (index v)
def safe (r a b : ℕ) (f : Rule) : Prop :=
  ∀ w : List Bool, 2*r+1 ≤ w.length → a*w.length ≤ b*score r f w

def mirror (r : ℕ) (f : Rule) :=
  ∀ v : List Bool, v.length = 2*r → f v = f v.reverse
def oneMore : Prop :=
  ∀ r a b : ℕ, 1 ≤ r → 0 < b → (∃ f, safe r a b f) →
    ∃ g, mirror (r+1) g ∧ safe (r+1) a b g

-- Supporting lemmas
def sample : List Bool := [false,false,false,true,false,true,true]
def guess := table 0x9ec103f01fc0c378
def u := view 3 sample 0
def v := view 3 sample 1
theorem distinct : u ≠ u.reverse ∧ v ≠ v.reverse := by decide +kernel
theorem first : guess u = guess u.reverse := by decide +kernel
theorem second : guess v = guess v.reverse := by decide +kernel
theorem scoreCheck : score 3 guess sample = 3 := by decide +kernel

end Hats.Mirror
end
