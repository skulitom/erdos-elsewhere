import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-329 · The price of a two-entry catalyst. -/

noncomputable section
namespace Catalysts.Size

structure Case where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ

def legal (n : ℕ) (u : Case) : Prop :=
  0 < u.d ∧ u.d+2 ≤ u.b ∧ u.b+2 ≤ u.a ∧ u.a ≤ 2*u.b ∧
  u.a+4 ≤ u.c ∧ u.c ≤ n ∧ u.a^2 ≤ u.b*u.c ∧ u.a*u.d ≤ u.b^2

def fits (u : Case) (p q : ℕ) : Prop :=
  0 < q ∧ u.a*q ≤ u.b*p ∧ u.a*p ≤ u.c*q ∧ u.d*p ≤ u.b*q ∧ p ≤ 2*q

def shortRatio : Prop :=
  ∀ u : Case, legal u.c u → ∃ p q : ℕ, fits u p q ∧
    p+q ≤ 2*u.c+1 ∧ 9*(u.c-1) ≤ (2*u.c+1-(p+q))^2

-- Supporting lemmas
def first : Case := ⟨13,10,17,7⟩
theorem endpoint : fits first 13 10 := by unfold fits first; decide
theorem cost (p q : ℕ) (h : fits first p q) : 23 ≤ p+q := by
  simp only [fits, first] at h
  have gap : 3*p < 4*q := by omega
  have denom : 10 ≤ q := by omega
  omega
theorem sharp : 9*(first.c-1) = (2*first.c+1-(13+10))^2 := by decide
theorem neighbors (k : ℤ) :
    (k^2+1)*(k^2+2*k+2) - (k^2+k+1)^2 = 1 := by ring

end Catalysts.Size
end
