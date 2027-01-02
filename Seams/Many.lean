import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-518 · The cost of more changes. -/

noncomputable section
namespace Seams.Many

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

def endpoints (p : ℕ) (xs : List ℕ) := xs.flatMap fun j => [j%p,(j+1)%p]
def make (p : ℕ) (xs : List ℕ) := xs.foldl swap (List.range p)
def upper : Prop :=
  ∀ p k : ℕ, isPrime p → 1 ≤ k → ∀ xs : List ℕ, xs.length = 2*k →
    (endpoints p xs).Nodup → wins (make p xs) ≤ 2*((p*k)/(2*k+1))

-- Supporting lemmas
theorem occupied (p : ℕ) (xs : List ℕ) : (endpoints p xs).length = 2*xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs h =>
    unfold endpoints at *
    simp [h, Nat.mul_succ, Nat.add_comm]
    omega
theorem separate : (endpoints 11 [0,2,5,8]).Nodup := by decide +kernel
set_option maxHeartbeats 1400000 in
theorem sharp : wins (make 11 [0,2,5,8]) = 8 := by decide +kernel
set_option maxHeartbeats 1400000 in
theorem spare : wins (make 13 [0,2,6,8]) = 8 := by decide +kernel

end Seams.Many
end
