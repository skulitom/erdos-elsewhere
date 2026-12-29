import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.Convex.Hull
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! EE-005 · Midpoints of full chords cutting off one third of the area. -/

open MeasureTheory Set

namespace Cuts.Sheet

abbrev Plane := EuclideanSpace ℝ (Fin 2)

def isSheet (K : Set Plane) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty

noncomputable def area (S : Set Plane) : ℝ := (volume S).toReal

/-- Orient each cutting line so that the smaller piece is on its lower side.
The entire intersection with the line must be the marked segment. -/
def marks (K : Set Plane) : Set Plane :=
  {p | ∃ (f : Plane →L[ℝ] ℝ) (c : ℝ) (u v : Plane),
    f ≠ 0 ∧ u ≠ v ∧ K ∩ {x | f x = c} = segment ℝ u v ∧
    3 * area (K ∩ {x | f x ≤ c}) = area K ∧ p = midpoint ℝ u v}

def bound : Prop :=
  ∀ K, isSheet K → 6 * area (convexHull ℝ (marks K)) ≤ area K

def rigid : Prop :=
  ∀ K, isSheet K → 6 * area (convexHull ℝ (marks K)) = area K →
    ∃ a b c : Plane, K = convexHull ℝ {a, b, c}

-- Supporting lemmas

/-- Every mark belongs to the sheet, so its entire hull does too. -/
theorem hull_subset {K : Set Plane} (h : Convex ℝ K) : convexHull ℝ (marks K) ⊆ K := by
  refine convexHull_min ?_ h
  rintro _ ⟨f, c, u, v, _, _, hline, _, rfl⟩
  have hm : midpoint ℝ u v ∈ K ∩ {x | f x = c} := by
    rw [hline]
    exact midpoint_mem_segment u v
  exact hm.1

/-- The two intercept fractions on the sides of a triangle give a mark
with all three barycentric coordinates in the indicated interval. -/
theorem triangle_box (u v : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) (hv : v ∈ Icc (0 : ℝ) 1)
    (hp : u*v = 1/3 ∨ u*v = 2/3) :
    1 - (u+v)/2 ∈ Icc (1/6 : ℝ) (1/2) ∧
    u/2 ∈ Icc (1/6 : ℝ) (1/2) ∧ v/2 ∈ Icc (1/6 : ℝ) (1/2) := by
  have hl : 1/3 ≤ u*v := by rcases hp with h | h <;> linarith
  have hh : u*v ≤ 2/3 := by rcases hp with h | h <;> linarith
  obtain ⟨hu₀, hu₁⟩ := hu
  obtain ⟨hv₀, hv₁⟩ := hv
  have hs : 1 ≤ u+v := by nlinarith [sq_nonneg (u-v)]
  have ht : u+v ≤ 5/3 := by nlinarith [mul_nonneg (sub_nonneg.mpr hu₁) (sub_nonneg.mpr hv₁)]
  have h₁ : u*v ≤ u := by nlinarith
  have h₂ : u*v ≤ v := by nlinarith
  simp only [mem_Icc]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩

/-- Subtract three equal corner triangles from a half-scale triangle. -/
theorem hexagon_fraction : (1/2 : ℝ)^2 - 3*(1/6 : ℝ)^2 = 1/6 := by
  norm_num

/-- Bounding the area below the cut by two affine profiles gives this
quadratic restriction on the slope a of the right supporting line. -/
theorem slope_bound (R a : ℝ) (hR : 1 ≤ R)
    (h : 2*a^2 + (2-4*R)*a - (R+1)^2 ≤ 0) : a ≤ (9*R-1)/4 := by
  by_contra! ha
  have hpos := mul_pos (sub_pos.mpr ha)
    (show 0 < 2*a + 2*((9*R-1)/4) + 2 - 4*R by linarith)
  linarith only [hpos, h, mul_nonneg (sub_nonneg.mpr hR) (show 0 ≤ R+11 by linarith)]

/-- Final scalar step of the centroid estimate. The two normalized first
moments above and below the cut are u and v respectively. -/
theorem centroid_step (R a u v : ℝ) (hR : 1 ≤ R)
    (ha : -2*(R+1) ≤ a) (hb : a ≤ (9*R-1)/4)
    (hu : u ∈ Icc (0 : ℝ) (1/3)) (hv : v ∈ Icc (0 : ℝ) (1/3)) :
    R - 1/3 + ((4*a+4)*u + (2-a)*v)/3 ≤ 2*R := by
  obtain ⟨hu₀, hu₁⟩ := hu
  obtain ⟨hv₀, hv₁⟩ := hv
  by_cases hneg : a ≤ -1
  · linarith [mul_nonpos_of_nonpos_of_nonneg (show 4*a+4 ≤ 0 by linarith) hu₀,
      mul_le_mul_of_nonneg_left hv₁ (show 0 ≤ 2-a by linarith)]
  have hupper := mul_le_mul_of_nonneg_left hu₁ (show 0 ≤ 4*a+4 by linarith)
  by_cases hpos : 2 ≤ a
  · linarith [mul_nonpos_of_nonpos_of_nonneg (show 2-a ≤ 0 by linarith) hv₀]
  linarith [mul_le_mul_of_nonneg_left hv₁ (show 0 ≤ 2-a by linarith)]

end Cuts.Sheet
