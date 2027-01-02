import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-440 · How long can failure hide?. -/

noncomputable section
namespace Hats.Period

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

def fails (r : ℕ) (f : Rule) (w : List Bool) :=
  0 < w.length ∧ score r f w = 0
def firstLoss (r : ℕ) (f : Rule) (n : ℕ) : Prop :=
  (∃ w, fails r f w ∧ w.length = n) ∧ (∀ v, fails r f v → n ≤ v.length)
def hiddenFailure : Prop :=
  ∀ r : ℕ, 2 ≤ r →
    (∃ f, firstLoss r f (3*4^(r-1)+1)) ∧
    (∀ f n, firstLoss r f n → n ≤ 3*4^(r-1)+1)

-- Supporting lemmas
def a : List Bool := [true,false,false,true,true,true,false,true,true,false,false,false,false]
def b : List Bool := [true,false,false,false,true,true,false,true,false,true,true,false,false,true,true,true,true,false,false,true,false,true,false,false,true,true,false,false,false,true,false,true,true,true,true,true,true,false,true,true,true,false,true,false,false,false,false,false,false]
theorem shortLength : a.length = 13 := by decide +kernel
theorem longLength : b.length = 49 := by decide +kernel
theorem small : score 2 (table 0x9926) a = 0 := by decide +kernel
set_option maxHeartbeats 2400000 in
theorem large : score 3 (table 0x94b659696a69b2d6) b = 0 := by decide +kernel

end Hats.Period
end
