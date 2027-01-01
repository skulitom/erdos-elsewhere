import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-305 · A ceiling at one third. -/

noncomputable section
namespace Cumulants.Envelope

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

def cat (i : ℕ) : ℝ := (Nat.choose (2*i) i : ℝ) / (i+1)

def catalanCeiling : Prop :=
  ∀ a : Law, legal a → 1/3 ≤ mom a 1 → ∀ r, free (mom a) r →
    ∀ j : ℕ, 0 < j → |r j| ≤ cat (j-1) * mom a 1^j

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
theorem fourth (m r : ℕ → ℝ) (h : free m r) (hq : 1/3 ≤ m 1)
    (lo : m 1^2 ≤ m 2) (hi : m 2 ≤ m 1) : |r 2| ≤ m 1^2 := by
  rw [(firstTwo m r h).2, abs_le]
  constructor
  · linarith
  · nlinarith
theorem obstruction (q : ℝ) (hq : 0 < q) (h : q < 1/3) : q^2 < q - 2*q^2 := by
  nlinarith
theorem boundary : ((1:ℝ)/3) - 2*(1/3)^2 = (1/3)^2 := by norm_num

end Cumulants.Envelope
end
