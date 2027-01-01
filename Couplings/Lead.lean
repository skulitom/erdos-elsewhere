import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum

/-! EE-058 · One die keeps winning. -/

noncomputable section
namespace Couplings.Lead

abbrev Joint := ℕ → ℕ → ℝ

def cells (n : ℕ) : List (ℕ × ℕ) :=
  (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)

def mass (n : ℕ) (w : Joint) (test : ℕ → ℕ → Bool) : ℝ :=
  ((cells n).map fun z => if test z.1 z.2 then w z.1 z.2 else 0).sum

/-- Weights are in units of 1/(n(2n-1)). Only indices below n are used. -/
def flat (n : ℕ) (w : Joint) : Prop :=
  (∀ i < n, ∀ j < n, 0 ≤ w i j) ∧
  (∀ i < n, ((List.range n).map (w i)).sum = 2*(n:ℝ)-1) ∧
  (∀ j < n, ((List.range n).map fun i => w i j).sum = 2*(n:ℝ)-1) ∧
  (∀ s < 2*n-1, mass n w (fun i j => i+j == s) = n)

def loss (n : ℕ) (w : Joint) := mass n w fun i j => decide (i ≤ j)

def logarithmicCost : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k ≥ K,
    let n : ℕ := 2^k
    (∀ w : Joint, flat n w → (c-ε)*(2*(n:ℝ)-1)*k ≤ loss n w) ∧
    (∃ w : Joint, flat n w ∧ loss n w ≤ (c+ε)*(2*(n:ℝ)-1)*k)

-- Supporting lemmas
theorem weight_potential (w u v z cost : ℝ) (hw : 0 ≤ w) (h : u+v+z ≤ cost) :
    w*u+w*v+w*z ≤ w*cost := by
  rw [← mul_add, ← mul_add]
  exact mul_le_mul_of_nonneg_left h hw

def ticket : ℕ → ℕ → ℕ
  | 0,0 | 2,1 | 3,3 => 4
  | 1,0 | 3,2 => 3
  | 0,2 | 1,1 | 1,3 | 2,2 => 2
  | 0,1 | 2,3 => 1
  | _,_ => 0

def four : Joint := fun i j => ticket i j

theorem four_flat : flat 4 four := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i _ j _
    exact Nat.cast_nonneg _
  · intro i hi
    interval_cases i <;> norm_num [four, List.range_succ, ticket]
  · intro i hi
    interval_cases i <;> norm_num [four, List.range_succ, ticket]
  · intro s hs
    interval_cases s <;> norm_num [mass, cells, four, List.range_succ, ticket]

theorem four_loss : loss 4 four = 18 := by
  norm_num [loss, mass, cells, four, List.range_succ, ticket]

end Couplings.Lead
end
