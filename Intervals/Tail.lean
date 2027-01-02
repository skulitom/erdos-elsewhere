import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-552 · Who needs a fifth step? -/

noncomputable section
namespace Intervals.Tail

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

def late (n : ℕ) : ℝ :=
  (((cycles n).filter fun p => remaining p 4 != 0).length : ℝ) / (cycles n).length

def slowTail : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    |n * late n / Real.log n - 16| < ε

-- Supporting lemmas
theorem finite : remaining [2,4,3,1,0] 4 = 2 := by decide +kernel
theorem neverStarts : imageHull [2,3,1,0] [0,1] = [2,3] := by decide
theorem returns : imageHull [2,3,1,0] [2,3] = [0,1] := by decide
theorem four : (((cycles 4).filter fun p => remaining p 4 != 0).length) = 2 := by
  decide +kernel
theorem bounded (n : ℕ) : late n ≤ 1 := by
  apply div_le_one_of_le₀ _ (Nat.cast_nonneg _)
  exact Nat.cast_le.mpr (List.length_filter_le _ _)

end Intervals.Tail
end
