import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-! EE-588 · Climbing toward the triangular numbers. -/

noncomputable section
namespace Trap.Modes

open Finset

abbrev Row := ℕ → ℝ

-- The diagonal term is zero with Lean's convention for division.
def repulsion (n : ℕ) (x : Row) (i : ℕ) :=
  ∑ j ∈ range n, (x i - x j) / |x i - x j|^3

def balanced (n : ℕ) (x : Row) :=
  (∀ i j : ℕ, i < j → j < n → x i < x j) ∧ ∀ i : ℕ, i < n → x i = repulsion n x i

def gap (x : Row) (i : ℕ) := x (i+1) - x i

def stiffness (n : ℕ) (x u : Row) (i : ℕ) :=
  u i + ∑ j ∈ range n, 2*((u i - u j) / |x i - x j|^3)

-- Frequency squares are indexed from one, vector coordinates from zero.
def spectrum (n : ℕ) (x L : Row) :=
  (∀ i j : ℕ, 1 ≤ i → i < j → j ≤ n → L i ≤ L j) ∧
  ∃ U : ℕ → Row,
    (∀ i j : ℕ, 1 ≤ i → i ≤ n → 1 ≤ j → j ≤ n →
      ∑ k ∈ range n, U i k * U j k = if i = j then 1 else 0) ∧
    ∀ k : ℕ, 1 ≤ k → k ≤ n → ∀ i : ℕ, i < n → stiffness n x (U k) i = L k * U k i

def rising : Prop :=
  ∀ (n : ℕ) (x y L M : Row), balanced n x → balanced (n+1) y →
    spectrum n x L → spectrum (n+1) y M →
    ∀ k : ℕ, 3 ≤ k → k ≤ n → L k < M k ∧ M k < (k:ℝ)*(k+1)/2

-- Supporting lemmas
theorem translation (n i : ℕ) (x : Row) :
    stiffness n x (fun _ => 1) i = 1 := by simp [stiffness]
theorem dilation (n i : ℕ) (x : Row) (h : balanced n x) (hi : i < n) :
    stiffness n x x i = 3*x i := by
  have he := h.2 i hi
  unfold repulsion at he
  rw [stiffness,← Finset.mul_sum,← he]
  ring
theorem threeMode : (1:ℝ) + 6/(5/4) = 29/5 := by norm_num
theorem below : (29:ℝ)/5 < 3*4/2 := by norm_num
theorem weighted (a b c : ℝ) :
    a*(c*(a-b)) + b*(c*(b-a)) = c*(a-b)^2 := by ring

end Trap.Modes
end
