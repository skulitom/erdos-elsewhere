import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# EE-003 · The three-grid witness

This file checks the area identity and the pointwise error bound from
the folded formulas in "One start for every grid". The periodic extension,
integration of the linear pieces and the Lipschitz argument are in the note.
-/

namespace OneLap.Witness

noncomputable section

def b : ℝ := 19 / 250
def r : ℝ := 57 / 500
def d : ℝ := Real.sqrt 63 / 500

def tent (x : ℝ) : ℝ := max 0 (d - |x - r|)
def U (x : ℝ) : ℝ := b / 2 - max 0 (x - r) - tent x
def V (x : ℝ) : ℝ := min x r - tent x

theorem d_bounds : 0 < d ∧ d < 2 / 125 := by
  have hs : Real.sqrt 63 < 8 := by
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 63 by norm_num)]
  unfold d
  exact ⟨div_pos (Real.sqrt_pos.mpr (by norm_num)) (by norm_num), by linarith⟩

/-- The signed area computed in the note vanishes exactly. -/
theorem mass_identity : b / 4 - (1 / 4 - r) ^ 2 - 2 * d ^ 2 = 0 := by
  have hd : d ^ 2 = (63 : ℝ) / 500 ^ 2 := by
    unfold d
    rw [div_pow, Real.sq_sqrt (by norm_num)]
  rw [hd]
  norm_num [b, r]

private theorem right_piece {x : ℝ} (hx : r + d ≤ x) :
    U x = b / 2 - (x - r) ∧ V x = r := by
  have h : 0 ≤ x - r := by linarith [d_bounds.1]
  have ht : tent x = 0 := by
    unfold tent
    rw [abs_of_nonneg h, max_eq_left (by linarith : d - (x - r) ≤ 0)]
  unfold U V
  rw [ht, max_eq_right h, min_eq_right (by linarith : r ≤ x), sub_zero, sub_zero]
  exact ⟨rfl, rfl⟩

private theorem both_starts {u v : ℝ} (hp : b ≤ u + v) (hm : b ≤ v - u) :
    b ≤ |u + v| ∧ b ≤ |u - v| := by
  refine ⟨hp.trans (le_abs_self _), ?_⟩
  exact le_trans (by linarith : b ≤ -(u - v)) (neg_le_abs _)

/-- A folded coordinate lies in [0, 1/4]. The algebraic inequality holds
even on the entire real line. At each coordinate the one-point error is
large for both starts, or a common two-point or four-point error is large. -/
theorem cover (x : ℝ) :
    (b ≤ |U x + V x| ∧ b ≤ |U x - V x|) ∨
      b ≤ |2 * U x| ∨ b ≤ |2 * U x + 2 * U (1 / 4 - x)| := by
  by_cases h₁ : x ≤ r - d
  · refine Or.inr (Or.inl (le_trans ?_ (le_abs_self _)))
    have hx : x - r ≤ 0 := by linarith [d_bounds.1]
    unfold U tent
    rw [max_eq_left hx, abs_of_nonpos hx,
      max_eq_left (by linarith : d - -(x - r) ≤ 0)]
    linarith
  by_cases h₂ : x ≤ r
  · refine Or.inr (Or.inr (le_trans ?_ (le_abs_self _)))
    have hy : r + d ≤ 1 / 4 - x := by
      unfold r at h₂ ⊢
      linarith [d_bounds.2]
    have hx : x - r ≤ 0 := by linarith
    rw [(right_piece hy).1]
    unfold U tent
    rw [max_eq_left hx, abs_of_nonpos hx,
      max_eq_right (by linarith : 0 ≤ d - -(x - r))]
    unfold b r
    linarith [d_bounds.2]
  by_cases h₃ : x ≤ r + d
  · apply Or.inl
    have hx : 0 ≤ x - r := by linarith
    unfold U V tent
    rw [max_eq_right hx, min_eq_right (by linarith : r ≤ x), abs_of_nonneg hx,
      max_eq_right (by linarith : 0 ≤ d - (x - r))]
    apply both_starts
    all_goals
      unfold b r
      unfold r at hx
      linarith [d_bounds.2]
  have h := right_piece (show r + d ≤ x by linarith)
  by_cases h₄ : 2 * U x ≤ -b
  · refine Or.inr (Or.inl (le_trans ?_ (neg_le_abs _)))
    linarith
  apply Or.inl
  rw [h.2]
  have hu : U x ≤ b / 2 := by linarith [h.1]
  apply both_starts
  all_goals
    have hr : r = 3 * b / 2 := by norm_num [r, b]
    linarith

end

end OneLap.Witness
