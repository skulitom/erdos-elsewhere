import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-424 · The price of one more roommate. -/

noncomputable section
namespace Rents.Typical

abbrev Profile := List (List ℕ)
abbrev Prices := List ℕ
def choices : List (List (List ℕ)) → List Profile
  | [] => [[]]
  | ws::rest => ws.flatMap fun w => (choices rest).map (w :: ·)
def profiles (n : ℕ) := choices ((List.range n).map fun i =>
  ((List.range n).erase i).permutations')
def lists (n : ℕ) : ℕ → List Prices
  | 0 => [[]]
  | k+1 => (List.range n).flatMap fun i => (lists n k).map (i :: ·)
def accepts (v : Profile) (p : Prices) : Bool :=
  p.contains 0 && (List.range v.length).all fun i =>
    let w := v[i]?.getD []
    (List.range w.length).all fun j =>
      decide (p[i]?.getD 0 ≤ p[w[j]?.getD 0]?.getD 0 + (j+1))
def prices (n : ℕ) (v : Profile) := (lists n n).filter (accepts v)
def count (n : ℕ) (v : Profile) := (prices n v).length

def mean (n : ℕ) : ℝ :=
  (((profiles n).map (count n)).sum : ℝ) / (profiles n).length
def growthRatio : Prop :=
  ∃ c : ℝ, 355/100 < c ∧ c < 360/100 ∧ ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |mean (n+1) / mean n - c| < ε

-- Supporting lemmas
theorem single : profiles 2 = [[[1],[0]]] := by decide +kernel
theorem small : count 2 [[1],[0]] = 3 := by decide +kernel
theorem pair : mean 2 = 3 := by norm_num [mean, single, small]
theorem threeProfiles : (profiles 3).length = 8 := by decide +kernel
theorem forbidden : accepts [[1,2],[0,2],[0,1]] [2,0,0] = false := by decide +kernel

end Rents.Typical
end
