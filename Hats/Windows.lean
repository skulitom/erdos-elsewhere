import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-439 · Help in every short arc. -/

noncomputable section
namespace Hats.Windows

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

def arc (r k : ℕ) (f : Rule) (w : List Bool) (i : ℕ) :=
  ((List.range (2*k+1)).filter fun j => hit r f w (i+j)).length
def localDensity : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∃ r : ℕ, k ≤ r ∧ ∃ f : Rule, ∀ w : List Bool,
    2*r+1 ≤ w.length → ∀ i : ℕ, k ≤ arc r k f w i

-- Supporting lemmas
def w : List Bool := [false,true,false,false,false,false,true,false,false,true,true]
def guess := table 0xcfb438c3f00f0fe040bfff00fc0c01c2cfff380000051de200ffff0ff00c050e
theorem size : w.length = 11 := by decide +kernel
theorem first : arc 4 1 guess w 0 = 3 := by decide +kernel
theorem last : arc 4 1 guess w 10 = 3 := by decide +kernel
theorem full : score 4 guess w = 7 := by decide +kernel

end Hats.Windows
end
