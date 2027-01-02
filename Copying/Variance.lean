import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.NormNum

/-! EE-558 · A more predictable agreement time. -/

noncomputable section
namespace Copying.Variance

abbrev RingWord := List Bool
def readAt (v : RingWord) (i : ℕ) := v[i % v.length]?.getD false
def step (v : RingWord) (r : Bool) (i : ℕ) :=
  v.set i (readAt v (if r then i+1 else i+v.length-1))

def walls (v : RingWord) :=
  ((List.range v.length).filter fun i => readAt v i != readAt v (i+1)).length

def choices (v : RingWord) :=
  (List.range v.length).flatMap fun i => [step v false i,step v true i]

def avg (f : RingWord → ℝ) (v : RingWord) :=
  ((choices v).map f).sum / (2*(v.length:ℝ))

def mean (n : ℕ) (u : RingWord → ℝ) : Prop :=
  ∀ v : RingWord, v.length = n → u v = if walls v = 0 then 0 else 1+avg u v

def twice (m : ℕ) : RingWord :=
  let v := List.replicate m false ++ List.replicate m true
  v ++ v

def second (n : ℕ) (u s : RingWord → ℝ) : Prop :=
  ∀ v : RingWord, v.length = n →
    s v = if walls v = 0 then 0 else 2*u v-1 + avg s v

def steady : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ u s, mean (4*m) u → second (4*m) u s →
    ∀ v : RingWord, v.length = 4*m → v.count true = 2*m →
      s (twice m) - u (twice m)^2 ≤ s v - u v^2

-- Supporting lemmas
theorem size (m : ℕ) : (twice m).length = 4*m := by simp [twice]; omega
theorem half (m : ℕ) : (twice m).count true = 2*m := by
  have a : (List.replicate m false).count true = 0 :=
    List.count_eq_zero.mpr (by simp)
  simp [twice, a]
  omega
theorem four : walls (twice 2) = 4 := by decide +kernel
theorem expansion (u z : ℝ) : 1+2*(u-1)+z = 2*u-1+z := by ring
theorem tiny (s : ℝ) (h : s = 2*7-1+74) : s-7^2 = 38 := by linarith

end Copying.Variance
end
