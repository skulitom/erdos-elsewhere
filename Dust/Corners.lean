import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Data.Real.Irrational

/-! EE-414 · A corner at every rational?. -/

noncomputable section
namespace Dust.Corners

-- f i is n times the integral of the quantile on [0,i/n].
def primitive (n : ℕ) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = (n:ℝ)/2 ∧ ∀ i : ℕ, i < n →
    f i = if 2*i < n then f (2*i) / 6 else
      (n:ℝ)/12 + ((2*i-n:ℕ):ℝ)/3 + f (2*i-n) / 6
def center (f : ℕ → ℝ) (i : ℕ) := f (i+1) - f i
def cost (n : ℕ) (f : ℕ → ℝ) : ℝ :=
  3*(n:ℝ)/8 - ((List.range n).map fun i => (center f i)^2).sum

def tracks (P : ℝ → ℝ) (t : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
    ∀ n : ℕ, n % 2 = 1 → (n:ℝ) ≤ 2^k*t → 2^k*t < (n:ℝ)+2 →
    ∀ f, primitive n f → |3^k*(cost n f - 4/119) - P t| < ε
def rationalCorners : Prop :=
  ∃ P : ℝ → ℝ, ∀ t : ℝ, 1 < t → t < 2 →
    tracks P t ∧ ContinuousAt P t ∧ (DifferentiableAt ℝ P t ↔ Irrational t)

-- Supporting lemmas
def interaction (u z : ℝ) := u * max 0 (1-u-z)
theorem diagonal : (1:ℝ)/12*(2/7) + 1/6*(1/17) = 4/119 := by norm_num
theorem left (u z : ℝ) (h : z ≤ 1-u) :
    interaction u z = u*(1-u) - u*z := by
  unfold interaction
  rw [max_eq_right (by linarith : 0 ≤ 1-u-z)]
  ring
theorem right (u z : ℝ) (h : 1-u ≤ z) : interaction u z = 0 := by
  unfold interaction
  rw [max_eq_left (by linarith : 1-u-z ≤ 0), mul_zero]
theorem sample : interaction (1/2) (1/3) = 1/12 := by
  rw [left _ _ (by norm_num)]
  norm_num

end Dust.Corners
end
