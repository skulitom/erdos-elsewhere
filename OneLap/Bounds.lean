import OneLap.Questions
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebraic steps and special cases from the three notes. -/

noncomputable section

namespace OneLap.Arc

/-- Adding more points to a configuration cannot enlarge its longest gap.
The injection used to retain labels in the note is a special case. -/
theorem gap_restrict {m n : ℕ} (x : Fin n → ℝ) (keep : Fin m → Fin n) :
    gap x ≤ gap (x ∘ keep) := by
  unfold gap
  apply csSup_le_csSup
  · exact ⟨1, fun _ hr => hr.1.2⟩
  · refine ⟨0, ⟨le_rfl, zero_le_one⟩, 0, ?_⟩
    intro i z hz
    exact (lt_irrefl _ (lt_of_lt_of_le (hz.1.trans hz.2) (by simp)))
  · rintro r ⟨hr, a, ha⟩
    exact ⟨hr, a, fun i z => ha (keep i) z⟩

/-- A fixed pair of labels lands in any prescribed ordered pair of bins
with probability 1/(k+1)^2. These are the two slot-count formulas, first
for the same bin and then for distinct bins, after choosing the empty bin. -/
theorem bin_formulas (k : ℝ) (hk : 2 ≤ k) :
    k / (k + 1) * (k / k ^ 2) * ((k - 1) / (k ^ 2 - 1)) = 1 / (k + 1) ^ 2 ∧
    (k - 1) / (k + 1) * (k / k ^ 2) * (k / (k ^ 2 - 1)) = 1 / (k + 1) ^ 2 := by
  have h₁ : k ≠ 0 := by linarith
  have h₂ : k + 1 ≠ 0 := by linarith
  have h₃ : k ^ 2 - 1 ≠ 0 := by nlinarith
  constructor <;> field_simp [h₁, h₂, h₃] <;> ring

/-- Cauchy–Schwarz for the count in a window gives the hypothesis on p,
the probability of an empty window. This checks the resulting bound. -/
theorem window_bound (n t p : ℝ) (hn : 1 ≤ n) (ht : 0 < t)
    (h : (n*t)^2 ≤ ((n*t)^2 + n*t*(1-t))*(1-p)) :
    p ≤ (1-t)/(1+(n-1)*t) := by
  have hp : 0 < 1 + (n - 1)*t := by
    linarith [mul_nonneg (sub_nonneg.mpr hn) ht.le]
  apply (le_div_iff₀ hp).2
  apply le_of_mul_le_mul_left _ (mul_pos (show 0 < n by linarith) ht)
  linarith only [h]

/-- The one-window bound at t = 1/(√n + 1), writing q = √n. -/
theorem window_choice (q : ℝ) (hq : 1 ≤ q) :
    let t := 1 / (q + 1)
    t + (1 - t) / (1 + (q^2 - 1) * t) = 2 / (q + 1) := by
  have h₁ : q + 1 ≠ 0 := by linarith
  have h₂ : q ≠ 0 := by linarith
  have he : 1 + (q^2 - 1) * (1 / (q + 1)) = q := by
    field_simp
    ring
  dsimp only
  rw [he]
  field_simp
  ring

end OneLap.Arc

namespace OneLap.Track

/-- A track whose antipodal positions sum to a constant has a stationary mark. -/
theorem fixed_mark (γ : ℝ → Plane) (c : Plane)
    (h : ∀ t, γ t + γ (t + 1/2) = c) :
    Set.range (mark γ) = {(1 / 2 : ℝ) • c} := by
  ext p
  constructor
  · rintro ⟨t, rfl⟩
    rw [Set.mem_singleton_iff, mark, h t]
  · intro hp
    rw [Set.mem_singleton_iff] at hp
    exact ⟨0, by rw [hp, mark, h 0]⟩

theorem symmetric_area (γ : ℝ → Plane) (c : Plane)
    (h : ∀ t, γ t + γ (t + 1/2) = c) : area γ = 0 := by
  rw [area, fixed_mark γ c h, convexHull_singleton]
  simp

/-- The triangle case uses x, y, z for the semiperimeter minus each side. -/
theorem product_bound (x y z : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) :
    8*x*y*z ≤ (y+z)*(z+x)*(x+y) := by
  linarith only [mul_nonneg hx (sq_nonneg (y-z)),
    mul_nonneg hy (sq_nonneg (z-x)), mul_nonneg hz (sq_nonneg (x-y))]

/-- After the half-angle and Cauchy–Schwarz steps, the perimeter is at most 1/4. -/
theorem triangle_perimeter (x y z P : ℝ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h : P^2 ≤ (1/2)*x*y*z/((y+z)*(z+x)*(x+y))) : P ≤ 1/4 := by
  have hd := mul_pos (mul_pos (add_pos hy hz) (add_pos hz hx)) (add_pos hx hy)
  have hp : P^2 ≤ 1/16 := by
    apply h.trans
    rw [div_le_iff₀ hd]
    linarith only [product_bound x y z hx.le hy.le hz.le]
  nlinarith

end OneLap.Track

namespace OneLap.Grid

/-- A common start for a set of exponents still works on any subset. -/
theorem restrict_grids {s t : Set ℕ} {C : ℝ} (hst : s ⊆ t) (h : works t C) :
    works s C := by
  refine ⟨h.1, ?_⟩
  intro f hf
  obtain ⟨u, hu, good⟩ := h.2 f hf
  exact ⟨u, hu, fun k hk => good k (hst hk)⟩

end OneLap.Grid

end
