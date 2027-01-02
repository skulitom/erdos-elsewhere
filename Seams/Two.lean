import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-517 · How far apart should two swaps be? -/

noncomputable section
namespace Seams.Two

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

def two (p x : ℕ) := swap (swap (List.range p) 0) x
def bestSpacing : Prop :=
  ∀ p : ℕ, 5 ≤ p → isPrime p →
    wins (two p (p/2)) = 2*(p/3) ∧
    ∀ x : ℕ, 2 ≤ x → x ≤ p/2 → wins (two p x) ≤ 2*(p/3)

-- Supporting lemmas
theorem swapSize (v : List ℕ) (i : ℕ) : (swap v i).length = v.length := by simp [swap]
theorem size (p x : ℕ) : (two p x).length = p := by simp [two, swapSize]
theorem near : profile (two 7 2) = [5,3,1,3,3,1,3] := by decide +kernel
theorem opposite : profile (two 7 3) = [5,3,1,1,1,1,3] := by decide +kernel
theorem tie : wins (two 11 3) = 6 ∧ wins (two 11 5) = 6 := by decide +kernel

end Seams.Two
end
