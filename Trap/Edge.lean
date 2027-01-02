import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-! EE-587 · How far apart are the first two particles? -/

noncomputable section
namespace Trap.Edge

open Finset

abbrev Row := ℕ → ℝ

-- The diagonal term is zero with Lean's convention for division.
def repulsion (n : ℕ) (x : Row) (i : ℕ) :=
  ∑ j ∈ range n, (x i - x j) / |x i - x j|^3

def balanced (n : ℕ) (x : Row) :=
  (∀ i j : ℕ, i < j → j < n → x i < x j) ∧ ∀ i : ℕ, i < n → x i = repulsion n x i

def gap (x : Row) (i : ℕ) := x (i+1) - x i

def edgeScale : Prop :=
  ∃ L : ℝ, 0 < L ∧ ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 2 ≤ n → ∀ x : Row, balanced n x →
      |(n:ℝ)*gap x 0 ^ 6 - L| < ε

-- Supporting lemmas
theorem two (g : ℝ) (h : g^3 = 2) : 2*g^6 = 8 := by
  rw [show g^6=(g^3)^2 by ring,h]
  norm_num
theorem three (g : ℝ) (h : g^3 = 5/4) : 3*g^6 = 75/16 := by
  rw [show g^6=(g^3)^2 by ring,h]
  norm_num
theorem rescale (a b : ℝ) : (a*b^2)^3 = a^3*b^6 := by ring
theorem cut (x : Row) (i : ℕ) :
    x (i+2)-x i = gap x i + gap x (i+1) := by
  unfold gap
  ring
theorem sumGaps (x : Row) (n : ℕ) : ∑ i ∈ range n, gap x i = x n - x 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ,ih]; unfold gap; ring

end Trap.Edge
end
