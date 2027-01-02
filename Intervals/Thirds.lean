import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Exp

/-! EE-551 · A Poisson law from two fixed images. -/

noncomputable section
namespace Intervals.Thirds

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

def pinned (m : ℕ) := (cycles (3*m)).filter fun p =>
  p[m]?.getD 0 == 0 && p[2*m]?.getD 0 == 3*m-1

def law (m k : ℕ) : ℝ :=
  (((pinned m).filter fun p => remaining p 3 == k).length : ℝ) / (pinned m).length

def poisson : Prop :=
  ∀ k : ℕ, ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m : ℕ, M ≤ m →
    |law m k - Real.exp (-5) * 5^k / k.factorial| < ε

-- Supporting lemmas
theorem small : (pinned 1).length = 0 := by decide +kernel
theorem pinnedExample : (List.range 6).map (orbit [1,4,0,2,5,3]) = [0,1,4,5,3,2] := by decide
theorem firstTerm : (2:ℝ)*(2*(2/3)^2-(1/3)^2) = 14/9 := by norm_num
theorem geometric :
    (2:ℝ)*(2*((2/3)^2/(1-2/3))-(1/3)^2/(1-1/3)) = 5 := by norm_num
theorem nonnegative (m k : ℕ) : 0 ≤ law m k := by
  exact div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)

end Intervals.Thirds
end
