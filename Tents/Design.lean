import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-240 · The best places to test a midpoint. -/

noncomputable section
namespace Tents.Design

def bound (n : ℕ) (D : ℕ → Prop) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = 0 ∧ ∀ i d : ℕ, D d → d ≤ i → i+d ≤ n →
    2*f i ≤ 2+f (i-d)+f (i+d)

def dyadic (d : ℕ) : Prop := ∃ j : ℕ, d = 2^j

def cap (r : ℕ) : ℝ := (6*(r : ℝ) + 2*(1-(-1/2 : ℝ)^r))/9

def uniqueDesign : Prop :=
  ∀ (r : ℕ) (ds : List ℕ), 1 ≤ r → ds.Nodup → ds.length = r →
    (∀ d ∈ ds, 1 ≤ d ∧ 2*d ≤ 2^r) → (∃ d ∈ ds, ¬ dyadic d) →
    ∃ f, bound (2^r) (fun d => d ∈ ds) f ∧ ∃ i ≤ 2^r, cap r < f i

-- Supporting lemmas
def spike (a : ℝ) (i : ℕ) := if i = 1 then a else 0

theorem tip (a : ℝ) : spike a 1 = a := by simp [spike]
theorem nonneg (a : ℝ) (ha : 0 ≤ a) (i : ℕ) : 0 ≤ spike a i := by
  unfold spike
  split <;> linarith

theorem missing (n : ℕ) (hn : 2 ≤ n) (D : ℕ → Prop)
    (hD : ∀ d, D d → 2 ≤ d) (a : ℝ) (ha : 0 ≤ a) :
    bound n D (spike a) := by
  refine ⟨by simp [spike], by simp [spike, show n ≠ 1 by omega], ?_⟩
  intro i d hd hi _
  have h := hD d hd
  have hz : spike a i = 0 := if_neg (by omega)
  linarith [nonneg a ha (i-d), nonneg a ha (i+d)]

theorem escape (a : ℝ) : a < spike (a+1) 1 := by rw [tip]; linarith

end Tents.Design
end
