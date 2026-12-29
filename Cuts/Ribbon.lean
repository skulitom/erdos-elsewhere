import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! EE-006 · Splitting a ribbon of 2n swatches at three seams. -/

namespace Cuts.Ribbon

/-- Only indices 0 through 2n-1 matter. The second condition is equivalent
to asking that adjacent weights differ by at most one, by telescoping. -/
def isRibbon (n : ℕ) (w : ℕ → ℝ) : Prop :=
  (∀ i, i < 2*n → 0 ≤ w i) ∧
  ∀ i d : ℕ, i+d < 2*n → |w (i+d) - w i| ≤ (d : ℝ)

noncomputable def total (w : ℕ → ℝ) (k : ℕ) : ℝ :=
  ∑ i ∈ Finset.range k, w i

/-- The two shares alternate, with cut positions a, a+b and n+b. -/
noncomputable def imbalance (w : ℕ → ℝ) (n a b : ℕ) : ℝ :=
  2 * (total w a + total w (n+b) - total w (a+b)) - total w (2*n)

/-- Every ribbon of size 2n admits a split with discrepancy at most R. -/
def works (n : ℕ) (R : ℝ) : Prop :=
  ∀ w, isRibbon n w → ∃ a ≤ n, ∃ b ≤ n, |imbalance w n a b| ≤ R

/-- Is the lower limit of D_n / n zero? The same n must work for all ribbons. -/
def smallSubsequence : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n > N, works n (ε * n)

/-- Which L equals the upper limit of D_(2m) / (2m)? -/
def evenLimsupIs (L : ℝ) : Prop :=
  (∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m > M, works (2*m) ((L+ε) * (2*m))) ∧
  (∀ ε : ℝ, 0 < ε → ∀ M : ℕ, ∃ m > M, ¬ works (2*m) ((L-ε) * (2*m)))

-- Supporting lemmas

theorem horizontal (w : ℕ → ℝ) (n a b : ℕ) :
    imbalance w n (a+1) b - imbalance w n a b = 2 * (w a - w (a+b)) := by
  unfold imbalance total
  rw [Nat.add_right_comm a 1 b, Finset.sum_range_succ, Finset.sum_range_succ]
  ring

theorem vertical (w : ℕ → ℝ) (n a b : ℕ) :
    imbalance w n a (b+1) - imbalance w n a b = 2 * (w (n+b) - w (a+b)) := by
  unfold imbalance total
  rw [← Nat.add_assoc, ← Nat.add_assoc a b, Finset.sum_range_succ, Finset.sum_range_succ]
  ring

/-- Opposite endpoint signs force a small value on a mesh with bounded jumps. -/
theorem crossing (f : ℕ → ℝ) (n : ℕ) (R : ℝ) (hr : 0 ≤ R)
    (hop : f 0 * f n ≤ 0) (hj : ∀ i < n, |f (i+1) - f i| ≤ 2*R) :
    ∃ i ≤ n, |f i| ≤ R := by
  by_contra h
  have out (i : ℕ) (hi : i ≤ n) : f i < -R ∨ R < f i := by
    by_cases hl : f i < -R
    · exact Or.inl hl
    exact Or.inr (lt_of_not_ge (fun hu => h ⟨i, hi, abs_le.mpr ⟨le_of_not_gt hl, hu⟩⟩))
  have same (i : ℕ) (hi : i ≤ n) :
      (f 0 < -R ∧ f i < -R) ∨ (R < f 0 ∧ R < f i) := by
    induction i with
    | zero =>
      rcases out 0 hi with h₀ | h₀
      · exact Or.inl ⟨h₀, h₀⟩
      · exact Or.inr ⟨h₀, h₀⟩
    | succ i ih =>
      obtain ⟨hl, hu⟩ := abs_le.mp (hj i hi)
      rcases ih (Nat.le_of_succ_le hi) with ⟨h₀, hi'⟩ | ⟨h₀, hi'⟩
      · left
        exact ⟨h₀, (out _ hi).resolve_right (by linarith)⟩
      · right
        exact ⟨h₀, (out _ hi).resolve_left (by linarith)⟩
  rcases same n le_rfl with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · exact (not_lt_of_ge hop) (mul_pos_of_neg_of_neg (by linarith) (by linarith))
  · exact (not_lt_of_ge hop) (mul_pos (by linarith) (by linarith))

/-- The middle row or the middle column always works, in either parity. -/
theorem half_bound (n : ℕ) : works n (↑((n+1)/2 : ℕ) : ℝ) := by
  intro w hw
  let m := n/2
  let R : ℝ := ↑((n+1)/2 : ℕ)
  have hm : m ≤ n := by unfold m; omega
  have hr : 0 ≤ R := Nat.cast_nonneg _
  have hmR : (m : ℝ) ≤ R := Nat.cast_le.mpr (by unfold m; omega)
  have hdR : ((n-m : ℕ) : ℝ) ≤ R := Nat.cast_le.mpr (by unfold m; omega)
  have he : imbalance w n m n = -imbalance w n 0 m := by
    unfold imbalance
    rw [zero_add, Nat.add_comm m n, ← two_mul n, show total w 0 = 0 by simp [total]]
    ring
  have ht : imbalance w n m 0 = imbalance w n n m := by
    unfold imbalance
    rw [add_zero, add_zero]
    ring
  by_cases hp : imbalance w n 0 m * imbalance w n n m ≤ 0
  · have hj (i : ℕ) (hi : i < n) :
        |imbalance w n (i+1) m - imbalance w n i m| ≤ 2*R := by
      rw [horizontal, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_sub_comm]
      exact mul_le_mul_of_nonneg_left ((hw.2 i m (by omega)).trans hmR) (by norm_num)
    obtain ⟨a, ha, hab⟩ := crossing (fun i => imbalance w n i m) n R hr hp hj
    exact ⟨a, ha, m, hm, hab⟩
  · have hs : imbalance w n m 0 * imbalance w n m n ≤ 0 := by
      rw [he, ht, mul_neg, mul_comm]
      exact neg_nonpos.mpr (le_of_not_ge hp)
    have hj (i : ℕ) (hi : i < n) :
        |imbalance w n m (i+1) - imbalance w n m i| ≤ 2*R := by
      rw [vertical, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      have h := hw.2 (m+i) (n-m) (by omega)
      rw [show m + i + (n-m) = n+i by omega] at h
      exact mul_le_mul_of_nonneg_left (h.trans hdR) (by norm_num)
    obtain ⟨b, hb, hab⟩ := crossing (imbalance w n m) n R hr hs hj
    exact ⟨m, hm, b, hb, hab⟩

end Cuts.Ribbon
