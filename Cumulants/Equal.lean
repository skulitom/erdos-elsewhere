import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-308 · A fair die for nonnegative cumulants. -/

noncomputable section
namespace Cumulants.Equal

-- m j is the moment of order 2j. The coefficient is [z^d] M(z)^k.
def coeff (m : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, d => if d = 0 then 1 else 0
  | k+1, d => ((List.range (d+1)).map fun i => m i * coeff m k (d-i)).sum

def free (m r : ℕ → ℝ) : Prop :=
  m 0 = 1 ∧ ∀ j : ℕ, m (j+1) = r (j+1) +
    ((List.range j).map fun i => r (i+1) * coeff m (2*(i+1)) (j-i)).sum

-- Entries are the squares of the displayed nonnegative numbers.
def mom (a : List ℝ) (j : ℕ) := (a.map fun t => t^j).sum / a.length

def cubicDice : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ k : ℕ, 2 ≤ k → ∀ a : List ℝ, 0 < a.length →
    (∀ x ∈ a, 0 ≤ x ∧ x ≤ 1) → ∀ r, free (mom a) r →
    1/4 ≤ r 1 → (∀ i : ℕ, 2 ≤ i → i ≤ k → 0 ≤ r i) →
    c*k^3 ≤ a.length

-- Supporting lemmas
def six : List ℝ := [0,0,3/10,3/10,3/10,9/10]
theorem variance : mom six 1 = 3/10 := by norm_num [mom, six]
theorem fourth : mom six 2 = 2*(3/10)^2 := by norm_num [mom, six]
theorem sixth : mom six 3 = 5*(3/10)^3 := by norm_num [mom, six]
theorem eighth : mom six 4 = 14*(3/10)^4 := by norm_num [mom, six]
theorem ratio (q : ℝ) : 14*q^4 = q*(2*(5*q^3)+2*q*(2*q^2)) := by ring

end Cumulants.Equal
end
