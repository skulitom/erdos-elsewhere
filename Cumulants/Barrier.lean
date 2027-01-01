import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-307 · How much variance can positive cumulants carry?. -/

noncomputable section
namespace Cumulants.Barrier

-- m j is the moment of order 2j. The coefficient is [z^d] M(z)^k.
def coeff (m : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, d => if d = 0 then 1 else 0
  | k+1, d => ((List.range (d+1)).map fun i => m i * coeff m k (d-i)).sum

def free (m r : ℕ → ℝ) : Prop :=
  m 0 = 1 ∧ ∀ j : ℕ, m (j+1) = r (j+1) +
    ((List.range j).map fun i => r (i+1) * coeff m (2*(i+1)) (j-i)).sum

-- The pairs are squared radii and probabilities.
abbrev Law := List (ℝ × ℝ)
def legal (a : Law) : Prop :=
  (a.map Prod.snd).sum = 1 ∧ ∀ b ∈ a, 0 ≤ b.1 ∧ b.1 ≤ 1 ∧ 0 ≤ b.2
def mom (a : Law) (j : ℕ) := (a.map fun b => b.2*b.1^j).sum

def varianceBarrier : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ a : Law, legal a → ∀ r, free (mom a) r →
    (∀ i : ℕ, 1 ≤ i → i ≤ k → 0 ≤ r i) →
    r 1 + r 2 ≤ 1 / (4 * Real.cos (Real.pi / (k+2))^2)

-- Supporting lemmas
theorem firstTwo (m r : ℕ → ℝ) (h : free m r) :
    r 1 = m 1 ∧ r 2 = m 2 - 2*m 1^2 := by
  have h1 := h.2 0
  have h2 := h.2 1
  norm_num [List.range_succ, coeff, h.1] at h1 h2
  constructor
  · exact h1.symm
  · rw [h1] at h2 ⊢
    linarith
theorem smallest (m r : ℕ → ℝ) (h : free m r) (hi : m 2 ≤ m 1) :
    r 1 + r 2 ≤ 1/2 := by
  rw [(firstTwo m r h).1, (firstTwo m r h).2]
  nlinarith [sq_nonneg (m 1 - 1/2)]
theorem sharp (q : ℝ) :
    2*q*(1/2-q) = q - 2*q^2 := by ring
theorem fiveRadii :
    (0.238:ℝ)-2*0.34^2 = 0.0068 ∧
    (0.2134:ℝ)-6*0.34*0.238+7*0.34^3 = 0.003008 := by norm_num

end Cumulants.Barrier
end
