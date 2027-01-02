import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-423 · A rent for every remainder. -/

noncomputable section
namespace Rents.Balance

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
def peak : ℕ → ℕ
  | 0 => 0
  | n+1 => (n+1)*peak n + Nat.factorial n

def classCount (n : ℕ) (v : Profile) (r : ℕ) :=
  ((prices n v).filter fun p => p.sum % n == r).length
def balanced (n : ℕ) (v : Profile) :=
  ∀ r : ℕ, r < n → classCount n v r = classCount n v 0
def balancedMaximum : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    (∃ v ∈ profiles n, balanced n v ∧ count n v = n * peak (n-1)) ∧
    ∀ v ∈ profiles n, balanced n v → count n v ≤ n * peak (n-1)

-- Supporting lemmas
def exampleRows : Profile := [[1,3,2],[0,2,3],[0,1,3],[0,2,1]]
theorem rows : exampleRows.length = 4 ∧ exampleRows[0]? = some [1,3,2] ∧
    exampleRows[3]? = some [0,2,1] := by decide +kernel
theorem lower : accepts exampleRows [0,1,0,1] = true := by decide +kernel
theorem upper : accepts exampleRows [0,1,2,1] = false := by decide +kernel
theorem candidates : 4 * peak 3 = 44 ∧ 5 * peak 4 = 250 ∧ 6 * peak 5 = 1644 := by
  decide +kernel
theorem residue (s n k : ℕ) : (s + k*n) % n = s % n := by simp

end Rents.Balance
end
