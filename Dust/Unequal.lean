import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-416 · A quarter turn in the residues. -/

noncomputable section
namespace Dust.Unequal

def levels : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, _, _ => 0
  | d+1, n, a, b, q =>
    let cut := 2*a+b
    let r := (n*cut) % (3*q)
    81^d*r*(3*q-r) + levels d n (3*a) cut (3*q) + levels d n cut (3*b) (3*q)
def score (d n : ℕ) := levels d n 0 1 1
def unit (d n : ℕ) := 0 < n ∧ n < 3^d ∧ n%3 ≠ 0
def phase (d k n : ℕ) :=
  (k*n) % (3^d) = 1 ∨ (k*n) % (3^d) = 3^d - 1

def extremePhases : Prop :=
  ∀ d n : ℕ, 1 ≤ d → unit d n →
    ((∀ m, unit d m → score d n ≤ score d m) ↔ phase d 4 n) ∧
    ((∀ m, unit d m → score d m ≤ score d n) ↔ phase d 2 n)

-- Supporting lemmas
theorem reflect (r q : ℕ) (h : r ≤ q) : (q-r)*(q-(q-r)) = r*(q-r) := by
  rw [Nat.sub_sub_self h, Nat.mul_comm]
theorem a : score 2 1 = 190 := by decide +kernel
theorem b : score 2 2 = 184 ∧ phase 2 4 2 := by
  unfold phase; decide +kernel
theorem c : score 2 4 = 196 ∧ phase 2 2 4 := by
  unfold phase; decide +kernel
theorem next : score 3 7 < score 3 4 ∧ score 3 4 < score 3 13 := by decide +kernel

end Dust.Unequal
end
