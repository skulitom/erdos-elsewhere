import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-238 · One high point under both inequalities. -/

noncomputable section
namespace Tents.Mirror

def bound (n : ℕ) (D : ℕ → Prop) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = 0 ∧ ∀ i d : ℕ, D d → d ≤ i → i+d ≤ n →
    2*f i ≤ 2+f (i-d)+f (i+d)

def dyadic (d : ℕ) : Prop := ∃ j : ℕ, d = 2^j


def keepOne : Prop :=
  ∀ (r t : ℕ), t ≤ 2^r → ∃ g,
    bound (2^r) dyadic g ∧ bound (2^r) dyadic (fun i => -g i) ∧
    (∀ i ≤ 2^r, 0 ≤ g i) ∧ ∀ f, bound (2^r) dyadic f → f t ≤ g t

-- Supporting lemmas
theorem bothTooHigh (a b c : ℝ) (h : 2*(-b) ≤ 2+(-a)+(-c)) (hb : b = 1)
    (ha : a = 9/4) : c ≤ 7/4 := by linarith

theorem reduced : (9/4 : ℝ)+3/4-2*1 ≤ 2 := by norm_num

theorem inserted (a b : ℝ) : 2*((a+b)/2)-a-b = 0 := by ring

theorem oldPoint (a b c : ℝ) :
    2*b-(a+b)/2-(b+c)/2 = (2*b-a-c)/2 := by ring

theorem averaged (x y : ℝ) (hx : x ≤ 2) (hy : y ≤ 2) :
    (x+y)/2 ≤ 2 := by linarith

end Tents.Mirror
end
