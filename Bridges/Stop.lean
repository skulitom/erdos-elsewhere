import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-035 · Call the peak. -/

noncomputable section
namespace Bridges.Stop

open Finset

def cat (j : ℕ) := (2*j).choose j / (j+1)

def wins : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, _ => 0
  | d+1, a, b, k =>
    if k = 0 then 0 else if a < k then (a+b).choose a else
    max ((a+b).choose a - (a+b).choose (a-1) +
      ∑ j ∈ range a, cat j * wins d (a-j-1) (b-j) (k-1))
      (wins d (a-1) b k + ∑ j ∈ range a, cat j * wins d (a-j-1) (b-j-1) k)

def enough (n k : ℕ) := (2*n).choose n ≤ 2 * wins (n+1) n n k
def least (n k : ℕ) := enough n k ∧ ∀ j < k, ¬enough n j

def limit : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ k, least n k →
    |(k:ℝ)^2 / n - c| < ε

def below : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, ∃ k, enough n k ∧ 400*k^2 < 81*n

-- Supporting lemmas

theorem no_calls (a b d : ℕ) : wins d a b 0 = 0 := by cases d <;> simp [wins]

theorem all_levels (n : ℕ) : enough n (n+1) := by
  unfold enough
  rw [wins]
  simp only [Nat.succ_ne_zero, if_false, Nat.lt_succ_self, if_true, two_mul]
  omega

theorem small : least 2 1 := by
  unfold least enough
  constructor
  · decide +kernel
  · intro j hj
    have : j = 0 := by omega
    subst j
    decide +kernel

theorem ballot_comparison (a b : ℤ) :
    (b-a)*(b+1)-a*(b-a+2) = (b-a)*(b-a+1)-2*a := by ring

end Bridges.Stop
end
