import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.NormNum

/-! EE-557 · A deadline that reverses the ranking. -/

noncomputable section
namespace Copying.Residual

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

def spaced (n k : ℕ) := (List.range n).map fun i =>
  decide (i*k/n < (i+1)*k/n)

def residual (u : RingWord → ℝ) : ℕ → RingWord → ℝ
  | 0 => u
  | t+1 => avg (residual u t)

def leastExcess : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ u, mean n u → ∀ t : ℕ, ∀ v : RingWord, v.length = n →
    residual u t (spaced n (v.count true)) ≤ residual u t v

-- Supporting lemmas
theorem size (n k : ℕ) : (spaced n k).length = n := by simp [spaced]
theorem sample : spaced 5 2 = [false,false,true,false,true] := by decide +kernel
theorem spread : walls (spaced 10 4) = 8 := by decide +kernel
theorem start (u : RingWord → ℝ) : residual u 0 = u := rfl
theorem zero (n t : ℕ) (u : RingWord → ℝ) (h : mean n u) (v : RingWord)
    (p : v.length = n) (a : walls v = 0) (e : t = 0) :
    residual u t v = 0 := by rw [e, start, h v p, if_pos a]

end Copying.Residual
end
