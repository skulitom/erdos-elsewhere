import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-195 · How many tangencies fit?. -/

noncomputable section
namespace Coins.Tangencies

abbrev Coin := ℝ × ℝ

def fits (w : ℝ) (s : List Coin) : Prop :=
  0 ≤ w ∧ (∀ p ∈ s, 0 < p.1 ∧ p.1^2 ≤ p.2 ∧ p.2 + p.1^2 ≤ w) ∧
    s.Pairwise (fun p q => p.2 + 2*p.1*q.1 ≤ q.2)

def farey (r : ℕ) :=
  ((List.range (r+1)).flatMap fun q =>
    (List.range (q+1)).filter fun p => decide (0 < p ∧ Nat.gcd p q = 1)).length

def contacts : List Coin → ℕ
  | [] => 0
  | p :: s => (s.filter fun q => decide (p.2 + 2*p.1*q.1 = q.2)).length + contacts s

def fareyBound : Prop :=
  ∀ r : ℕ, 2 ≤ r → ∀ w s, fits w s → 2 ≤ s.length →
    (∀ p ∈ s, 1 ≤ p.1 ∧ p.1 ≤ (r : ℝ)) →
    farey r * contacts s ≤ (2*farey r-1)*(s.length-1)

-- Supporting lemmas
def chain : List Coin := [(3,9),(1,15),(3/2,18),(1,21),(3,27)]

theorem countThree : farey 3 = 4 := by decide +kernel

theorem seven : contacts chain = 7 := by
  norm_num [contacts,chain,List.filter]

theorem sharp : farey 3 * contacts chain = (2*farey 3-1)*(chain.length-1) := by
  rw [countThree,seven]; rfl

theorem mediant (p q r s : ℤ) (h : q*r-p*s = 1) :
    q*(p+r)-p*(q+s) = 1 ∧ (q+s)*r-(p+r)*s = 1 := by
  constructor <;> linarith

end Coins.Tangencies
end
