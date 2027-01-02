import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-422 · The smallest space of rents. -/

noncomputable section
namespace Rents.Cycle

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

def coeff : ℕ → ℕ → ℕ
  | 0, s => if s = 0 then 1 else 0
  | n+1, s => ((List.range 4).map fun i => if i ≤ s then coeff n (s-i) else 0).sum
def cycleMinimum : Prop :=
  ∀ n : ℕ, 3 ≤ n → (∃ v ∈ profiles n, count n v = coeff n n) ∧
    ∀ v ∈ profiles n, coeff n n ≤ count n v

-- Supporting lemmas
def cyclic : Profile := [[1,2],[2,0],[0,1]]
theorem legal : cyclic ∈ profiles 3 := by decide +kernel
theorem tiny : coeff 3 3 = 10 := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem tight : count 3 cyclic = coeff 3 3 := by decide +kernel
theorem increments (a b : ℕ) (h : a ≤ b+1) (k : b ≤ a+2) :
    -1 ≤ (b:ℤ)-a ∧ (b:ℤ)-a ≤ 2 := by omega

end Rents.Cycle
end
