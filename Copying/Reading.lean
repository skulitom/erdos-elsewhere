import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.NormNum

/-! EE-560 · Reading the ring through a single counter. -/

noncomputable section
namespace Copying.Reading

abbrev RingWord := List Bool
def readAt (v : RingWord) (i : ℕ) := v[i % v.length]?.getD false
def step (v : RingWord) (r : Bool) (i : ℕ) :=
  v.set i (readAt v (if r then i+1 else i+v.length-1))


def paths : List ℕ → RingWord → ℕ
  | [], _ => 1
  | b::bs, v =>
    ((List.range v.length).map fun i =>
      let w := step v false i
      if w.count true = b then paths bs w else 0).sum

def identifies (n t : ℕ) : Prop :=
  ∀ v w : RingWord, v.length = n → w.length = n → v.count true = w.count true →
    (∀ bs : List ℕ, bs.length = t → paths bs v = paths bs w) →
    ∃ i : ℕ, i < n ∧ v.drop i ++ v.take i = w

def horizon : Prop :=
  ∀ n : ℕ, 6 ≤ n → identifies n (2*n/3-1) ∧ ¬ identifies n (2*n/3-2)

-- Supporting lemmas
def u : RingWord := [false,false,true,false,true,true]
def v : RingWord := [false,false,true,true,false,true]
theorem same : u.count true = v.count true := by decide
theorem afterOne : paths [4] u = paths [4] v := by decide +kernel
theorem separates : paths [4,3,3] u = paths [4,3,3] v + 2 := by decide +kernel
theorem gain (n : ℕ) : 2*(n+3)/3-1 = 2*n/3+1 := by omega

end Copying.Reading
end
