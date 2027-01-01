import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-237 · The tallest dyadic peak. -/

noncomputable section
namespace Tents.Peaks

def bound (n : ℕ) (D : ℕ → Prop) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = 0 ∧ ∀ i d : ℕ, D d → d ≤ i → i+d ≤ n →
    2*f i ≤ 2+f (i-d)+f (i+d)

def dyadic (d : ℕ) : Prop := ∃ j : ℕ, d = 2^j

def cap (r : ℕ) : ℝ := (6*(r : ℝ) + 2*(1-(-1/2 : ℝ)^r))/9

def sharpPeak : Prop :=
  ∀ r : ℕ, 1 ≤ r →
    (∀ f, bound (2^r) dyadic f → ∀ i ≤ 2^r, f i ≤ cap r) ∧
    (∃ f, bound (2^r) dyadic f ∧ ∃ i ≤ 2^r, f i = cap r)

-- Supporting lemmas
theorem bisect (a b c : ℝ) (h : 2*b ≤ 2+a+c) : b ≤ 1+(a+c)/2 := by linarith

theorem center (f : ℕ → ℝ) (k : ℕ) (h : bound (2^k+2^k) dyadic f) :
    f (2^k) ≤ 1 := by
  have e := h.2.2 (2^k) (2^k) ⟨k,rfl⟩ le_rfl le_rfl
  rw [Nat.sub_self, h.1, h.2.1] at e
  linarith

theorem first : cap 1 = 1 := by unfold cap; norm_num
theorem second : cap 2 = 3/2 := by unfold cap; norm_num
theorem third : cap 3 = 9/4 := by unfold cap; norm_num

end Tents.Peaks
end
