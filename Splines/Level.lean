import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-528 · Making every midpoint equally risky. -/

noncomputable section
namespace Splines.Level

abbrev Row := ℕ → ℝ

-- h records gap lengths, y the readings, p one sixth of the second derivatives.
def curve (n : ℕ) (h y p : Row) : Prop :=
  p 0 = 0 ∧ p n = 0 ∧ ∀ i : ℕ, i+1 < n →
    h i * p i + 2*(h i+h (i+1))*p (i+1) + h (i+1)*p (i+2) =
      (y (i+2)-y (i+1))/h (i+1) - (y (i+1)-y i)/h i

def midpoint (h y p : Row) (i : ℕ) :=
  (y i+y (i+1))/2 - 3*(h i)^2*(p i+p (i+1))/8

def small (n : ℕ) (y : Row) := ∀ i, i ≤ n → |y i| ≤ 1

def mesh (n : ℕ) (h : Row) := h 0 = 1 ∧ ∀ i, i < n → 0 < h i
def cap (n : ℕ) (h : Row) (b : ℝ) :=
  ∀ y p, small n y → curve n h y p → ∀ i, i < n → |midpoint h y p i| ≤ b

def equalPeaks : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ h b, mesh n h ∧ cap n h b ∧
    (∀ i, i < n → ∃ y p, small n y ∧ curve n h y p ∧ |midpoint h y p i| = b) ∧
    (∀ u, mesh n u → ∀ c, cap n u c →
      b ≤ c ∧ (c = b → ∀ i, i < n → u i = h i))

-- Supporting lemmas
theorem constantCurve (n : ℕ) (h : Row) (a : ℝ) :
    curve n h (fun _ => a) (fun _ => 0) := by simp [curve]
theorem constantValue (h : Row) (a : ℝ) (i : ℕ) :
    midpoint h (fun _ => a) (fun _ => 0) i = a := by
  unfold midpoint
  ring
theorem floorOne (n : ℕ) (hn : 0 < n) (h : Row) (b : ℝ) (hb : cap n h b) : 1 ≤ b := by
  have y : small n (fun _ => 1) := by simp [small]
  have H := hb _ _ y (constantCurve n h 1) 0 hn
  simpa [constantValue] using H
theorem edge : (24371:ℝ)/17784 < 311/224 := by norm_num
theorem middle : (32761:ℝ)/23940 < 311/224 := by norm_num

end Splines.Level
end
