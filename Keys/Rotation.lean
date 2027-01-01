import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination

/-! EE-118 · A flat half-turn. -/

noncomputable section
namespace Keys.Rotation

abbrev Word := ℕ → ℂ

def signed (a : Word) : Prop := ∀ j, a j = 1 ∨ a j = -1

def wave (a : Word) (n : ℕ) (z : ℂ) := ∑ j ∈ Finset.range n, a j * z^j

def rotate (a : Word) (n s : ℕ) := wave (fun j => a ((s+j)%n)) n

def flatRun : Prop :=
  ∃ c C : ℝ, 0 < c ∧ c ≤ C ∧ ∀ k : ℕ, ∃ n ≥ k, 0 < n ∧ n % 2 = 0 ∧
    ∃ a : Word, signed a ∧ ∀ s < n/2, ∀ z : ℂ, Complex.normSq z = 1 →
      c * (n : ℝ) ≤ Complex.normSq (rotate a n s z) ∧
        Complex.normSq (rotate a n s z) ≤ C * (n : ℝ)

-- Supporting lemmas
theorem advance (a : Word) (n s : ℕ) (z : ℂ) :
    z * rotate a n (s+1) z = rotate a n s z + a (s%n) * (z^n-1) := by
  have h : wave (fun j => a ((s+j)%n)) (n+1) z =
      z * rotate a n (s+1) z + a (s%n) := by
    unfold rotate wave
    rw [Finset.sum_range_succ', Finset.mul_sum]
    simp only [Nat.add_zero, pow_zero, mul_one]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    rw [show s+(i+1) = s+1+i by omega, pow_succ]
    ring
  unfold wave at h
  rw [Finset.sum_range_succ] at h
  simp only [Nat.add_mod_right] at h
  unfold rotate wave at *
  linear_combination -h

theorem same_roots (a : Word) (n s : ℕ) (z : ℂ)
    (hz : Complex.normSq z = 1) (hr : z^n = 1) :
    Complex.normSq (rotate a n (s+1) z) = Complex.normSq (rotate a n s z) := by
  have h := congrArg Complex.normSq (advance a n s z)
  simpa [Complex.normSq_mul,hz,hr] using h

end Keys.Rotation
end
