import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum

/-! EE-549 · The slowest cycle at every rank. -/

noncomputable section
namespace Intervals.Profile

def imageHull (p v : List ℕ) : List ℕ :=
  let z := v.map (fun i => p[i]?.getD 0)
  (List.range p.length).filter fun i =>
    (z.any fun j => decide (j ≤ i)) && (z.any fun j => decide (i ≤ j))

def atStep (p : List ℕ) (i : ℕ) : ℕ → List ℕ
  | 0 => [i,i+1]
  | k+1 => imageHull p (atStep p i k)

def remaining (p : List ℕ) (k : ℕ) :=
  ((List.range (p.length-1)).filter fun i =>
    (atStep p i k).length != p.length).length

def orbit (p : List ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => p[orbit p k]?.getD 0

def cycles (n : ℕ) :=
  (List.range n).permutations'.filter fun p =>
    ((List.range n).map (orbit p)).eraseDups.length == n

def profile (n : ℕ) : List ℕ :=
  if n % 2 = 1 then (List.range (n-1)).map fun i => n-2+i
  else [n-3,n-2,n-2,n-2] ++ ((List.range (n-5)).map fun i => n-1+i)

def predicted (n t : ℕ) := ((profile n).filter fun x => decide (t < x)).length
def lastTimes : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    (∃ p ∈ cycles n, ∀ t, remaining p t = predicted n t) ∧
    ∀ p ∈ cycles n, (∃ k, remaining p k = 0) → ∀ t, remaining p t ≤ predicted n t

-- Supporting lemmas
theorem length (n : ℕ) (h : 5 ≤ n) : (profile n).length = n-1 := by
  unfold profile
  split <;> simp
  omega
theorem odd : profile 5 = [3,4,5,6] := by decide
theorem even : profile 8 = [5,6,6,6,7,8,9] := by decide
theorem five : (List.range 7).map (remaining [2,4,3,1,0]) = [4,4,4,3,2,1,0] := by
  decide +kernel
theorem covered (p : List ℕ) (t : ℕ) : remaining p t ≤ p.length-1 := by
  unfold remaining
  exact (List.length_filter_le _ _).trans_eq (List.length_range)

end Intervals.Profile
end
