import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-421 · Everyone has the same backup list. -/

noncomputable section
namespace Rents.Common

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

def shared (n : ℕ) (v : Profile) :=
  ∃ w ∈ (List.range n).permutations', v = (List.range n).map fun i => w.erase i
def commonMaximum : Prop :=
  ∀ n : ℕ, 2 ≤ n → (∃ v ∈ profiles n, count n v = peak n) ∧
    ∀ v ∈ profiles n, count n v ≤ peak n ∧ (count n v = peak n ↔ shared n v)

-- Supporting lemmas
def sample : Profile := [[1,2],[0,2],[0,1]]
theorem commonExample : shared 3 sample := by
  exact ⟨[0,1,2], by decide +kernel, by rfl⟩
theorem small : peak 2 = 3 ∧ peak 3 = 11 ∧ peak 4 = 50 ∧ peak 5 = 274 := by
  decide +kernel
set_option maxHeartbeats 1200000 in
theorem three : count 3 sample = peak 3 := by decide +kernel
theorem noEnvy : accepts sample [1,2,0] = true := by decide +kernel

end Rents.Common
end
