import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-081 · All but the outer two. -/

noncomputable section
namespace Turning.Balance

abbrev RootsAt := ℕ → ℝ

def ordered (n : ℕ) (x : RootsAt) : Prop :=
  ∀ i j : ℕ, i < j → j < n → x i < x j

def force (n : ℕ) (x : RootsAt) (t : ℝ) : ℝ :=
  ((List.range n).map fun i => 1/(t-x i)).sum

def mid (x : RootsAt) (i : ℕ) := (x i + x (i+1))/2

def bias (n : ℕ) (x : RootsAt) (i : ℕ) := force n x (mid x i)

def balanced (m : ℕ) (x : RootsAt) : Prop :=
  ordered (2*m+1) x ∧ x 1 - x 0 = 1 ∧
    (∀ i ≤ 2*m, x i + x (2*m-i) = 0) ∧
    (∀ i : ℕ, 1 ≤ i → i < 2*m-1 → bias (2*m+1) x i = 0)

def uniqueBalance : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ x : RootsAt, balanced m x ∧
    ∀ y : RootsAt, balanced m y → ∀ i ≤ 2*m, x i = y i

-- Supporting lemmas
theorem numerator (a : ℝ) :
    3*a*(3*a+2) - (a+2)*(3*a+2) - (a+2)*(3*a) = 3*a^2-8*a-4 := by ring

theorem above_two (a : ℝ) (h : 0 < a) (e : 3*a^2-8*a-4 = 0) : 2 < a := by
  by_contra! ha
  nlinarith [mul_nonneg h.le (sub_nonneg.mpr ha)]

theorem only_one (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (ea : 3*a^2-8*a-4 = 0) (eb : 3*b^2-8*b-4 = 0) : a = b := by
  have h : (a-b)*(3*(a+b)-8) = 0 := by nlinarith
  have g : 0 < 3*(a+b)-8 := by linarith [above_two a ha ea, above_two b hb eb]
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right g.ne')

theorem centered {m : ℕ} {x : RootsAt} (h : balanced m x) : x m = 0 := by
  have e := h.2.2.1 m (by omega)
  rw [show 2*m-m = m by omega] at e
  linarith

end Turning.Balance
end
