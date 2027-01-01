import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum

/-! EE-120 · A deep zero at one. -/

noncomputable section
namespace Keys.Moments

abbrev Word := ℕ → ℂ

def signed (a : Word) : Prop := ∀ j, a j = 1 ∨ a j = -1

def wave (a : Word) (n : ℕ) (z : ℂ) := ∑ j ∈ Finset.range n, a j * z^j

def moment (a : Word) (n r : ℕ) := ∑ j ∈ Finset.range n, a j * (j:ℂ)^r

def silentMoments : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ k : ℕ, ∃ d ≥ k, ∃ a : Word, signed a ∧
    (∀ r < d, moment a (2^d) r = 0) ∧
    ∀ z : ℂ, Complex.normSq z = 1 → Complex.normSq (wave a (2^d) z) ≤ C * (2:ℝ)^d

-- Supporting lemmas
theorem triple (p u : ℂ) (hu : Complex.normSq u = 1) (hr : u.re = -(1/2)) :
    Complex.normSq (p*(1-u)) = 3 * Complex.normSq p := by
  rw [Complex.normSq_mul,Complex.normSq_sub]
  simp [hu,hr]
  ring

def four (j : ℕ) : ℂ := if j = 0 ∨ j = 3 then 1 else -1

theorem four_signed : signed four := by
  intro j
  unfold four
  split <;> simp

theorem first_two : moment four 4 0 = 0 ∧ moment four 4 1 = 0 := by
  norm_num [moment, Finset.sum_range_succ, four]

end Keys.Moments
end
