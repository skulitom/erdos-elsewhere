import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-437 · How many can one rule save?. -/

noncomputable section
namespace Hats.Fractional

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

def pairSteps : Prop :=
  ∀ r : ℕ, 1 ≤ r →
    (∃ f, safe r (r/2) (2*(r/2)+2) f) ∧
    (∀ f, ∃ w : List Bool, 2*r+1 ≤ w.length ∧
      (2*(r/2)+2)*score r f w ≤ (r/2)*w.length)

-- Supporting lemmas
def sample : List Bool := [false,false,false,true,false,true,true]
def guess := table 0x8e8e
theorem first : view 2 sample 0 = [false,false,true,false] := by decide +kernel
theorem code : index (view 2 sample 0) = 2 := by decide +kernel
theorem exampleScore : score 2 guess sample = 3 := by decide +kernel
theorem alternating (f : Rule) (a : f [false,false] = false) (b : f [true,true] = true) :
    score 1 f [true,false,true,false] = 0 := by
  change ([0,1,2,3].filter (hit 1 f [true,false,true,false])).length = 0
  norm_num [List.filter, hit, view, bit, List.range_succ, a, b]

end Hats.Fractional
end
