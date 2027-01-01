import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-113 · A week without planting. -/

noncomputable section
namespace Gardens.Outage

def reaches (p : ℕ → ℕ) (i x : ℕ) := p i ≤ x+i ∧ x ≤ p i+i

def safe (k d : ℕ) (p : ℕ → ℕ) : Prop :=
  (∀ i < k, p i < k^2/2) ∧ ∀ a, a+d ≤ k → ∀ x < k^2/2,
    ∃ i < k, (i < a ∨ a+d ≤ i) ∧ reaches p i x

def outageBound : Prop :=
  ∀ k d : ℕ, 4 ≤ k → k % 2 = 0 → d ≤ k → k^2 ≤ 2*(k-d)^2 →
    ∃ p, safe k d p

-- Supporting lemmas
theorem separated (a d i j : ℕ) (h : i+d ≤ j) :
    (i < a ∨ a+d ≤ i) ∨ (j < a ∨ a+d ≤ j) := by omega

theorem two_rows (k d : ℕ) (p : ℕ → ℕ) (hp : ∀ i < k, p i < k^2/2)
    (h : ∀ x < k^2/2, ∃ i < k, ∃ j < k, i+d ≤ j ∧ reaches p i x ∧ reaches p j x) :
    safe k d p := by
  refine ⟨hp, ?_⟩
  intro a _ x hx
  obtain ⟨i,hi,j,hj,hij,pi,pj⟩ := h x hx
  rcases separated a d i j hij with h' | h'
  · exact ⟨i,hi,h',pi⟩
  · exact ⟨j,hj,h',pj⟩

theorem one_more_day (i : ℕ) : i^2 + (2*i+1) = (i+1)^2 := by ring

theorem eight : 8^2 ≤ 2*(8-2)^2 ∧ 2*(8-3)^2 < (8:ℕ)^2 := by decide

end Gardens.Outage
end
