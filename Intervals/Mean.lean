import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-550 · How many gaps still fall short? -/

noncomputable section
namespace Intervals.Mean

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

def mean (n : ℕ) : ℝ :=
  (((cycles n).map (fun p => remaining p 3)).sum : ℕ) / ((cycles n).length : ℝ)
def correction : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    |mean n - 8*Real.log n - c| < ε

-- Supporting lemmas
theorem count : (cycles 4).length = 6 := by decide +kernel
theorem three : mean 3 = 0 := by
  have h : ((cycles 3).map (fun p => remaining p 3)).sum = 0 := by decide +kernel
  simp [mean,h]
theorem raw : ((cycles 4).map (fun p => remaining p 3)).sum = 4 := by decide +kernel
theorem width (x : ℝ) : 2*(2*x-x^2) = 4*x-2*x^2 := by ring

end Intervals.Mean
end
