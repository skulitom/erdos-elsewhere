import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-519 · One square watches the others go by. -/

noncomputable section
namespace Seams.Uniform

def atIndex (v : List ℕ) (i : ℕ) := v[i]?.getD 0
def least (f : ℕ → ℕ) (i : ℕ) : ℕ → ℕ → Bool
  | 0, _ => true
  | k+1, j => decide (i ≤ j) && least f i k (f j)

def cycles (n : ℕ) (f : ℕ → ℕ) :=
  ((List.range n).filter fun i => least f i n i).length

def perm (v : List ℕ) := v.Nodup ∧ ∀ a ∈ v, a < v.length

def swap (v : List ℕ) (i : ℕ) :=
  let a := i % v.length
  let b := (i+1) % v.length
  (v.set a (atIndex v b)).set b (atIndex v a)

def profile (v : List ℕ) :=
  (List.range v.length).map fun t => cycles v.length fun i =>
    (atIndex v i + t) % v.length
def wins (v : List ℕ) := (profile v).count 1

def isPrime (p : ℕ) := 2 ≤ p ∧ ∀ d, 2 ≤ d → d < p → p % d ≠ 0

def fixed (v : List ℕ) (t : ℕ) :=
  ((List.range v.length).filter fun i =>
    (atIndex v i+t)%v.length == i).length
def regular (v : List ℕ) :=
  (List.range v.length).all fun t => fixed v t == 1 &&
    cycles v.length (fun i => (atIndex v i+t)%v.length) == 2

def affineOnly : Prop :=
  ∀ v : List ℕ, 3 ≤ v.length → perm v → regular v = true →
    isPrime v.length ∧ ∃ a b : ℕ, ∀ i : ℕ, i < v.length →
      atIndex v i = (a*i+b) % v.length

-- Supporting lemmas
def times (n a : ℕ) := (List.range n).map fun i => (a*i)%n
theorem three : regular (times 7 3) = true := by decide +kernel
theorem two : regular (times 7 2) = false := by decide +kernel
theorem shorter : profile (times 7 2) = List.replicate 7 3 := by decide +kernel
theorem fixedTwo : (List.range 7).map (fixed (times 7 2)) = List.replicate 7 1 := by
  decide +kernel

end Seams.Uniform
end
