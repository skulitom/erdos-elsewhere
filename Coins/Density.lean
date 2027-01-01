import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-193 · How much shelf can disks share?. -/

noncomputable section
namespace Coins.Density

abbrev Coin := ℝ × ℝ

def fits (w : ℝ) (s : List Coin) : Prop :=
  0 ≤ w ∧ (∀ p ∈ s, 0 < p.1 ∧ p.1^2 ≤ p.2 ∧ p.2 + p.1^2 ≤ w) ∧
    s.Pairwise (fun p q => p.2 + 2*p.1*q.1 ≤ q.2)

def total (s : List Coin) := (s.map fun p => 2*p.1^2).sum

def density : Prop :=
  ∀ w s, fits w s → (∀ p ∈ s, 1 ≤ p.1 ∧ p.1 ≤ 3) → 36*total s ≤ 53*w

-- Supporting lemmas
theorem separation (a b : ℝ) : (a^2+b^2)^2 - (a^2-b^2)^2 = (2*a*b)^2 := by ring

theorem neighbor (a b : ℝ) (ha : 1 ≤ a) (hb : 1 ≤ b) (ua : a ≤ 3) (ub : b ≤ 3) :
    3*(a^2+b^2) ≤ 5*(2*a*b) := by
  nlinarith [mul_nonneg (show 0 ≤ 3*a-b by linarith) (show 0 ≤ 3*b-a by linarith)]

def chain : List Coin := [(3,9),(1,15),(3/2,18),(1,21),(3,27)]

theorem layout : fits 36 chain := by
  norm_num [fits,chain,List.pairwise_cons]

theorem limiting (k : ℝ) : 53*(18*(k+1))-36*(18+53*k/2) = 306 := by ring

end Coins.Density
end
