import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-! EE-593 · Can one coordinate beat the whole cube? -/

noncomputable section
namespace Kings.Cube

abbrev Point (n d : ℕ) := Fin d → Fin n

def nearby {n d : ℕ} (x y : Point n d) :=
  ∀ i, (x i).val ≤ (y i).val+1 ∧ (y i).val ≤ (x i).val+1

def score (n d : ℕ) (f : Point n d → ℝ) :=
  (n:ℝ)^d * (∑ x, f x ^ 2) - (∑ x, f x)^2

def oneCoordinate : Prop :=
  ∀ n d : ℕ, 2 ≤ n → 1 ≤ d → ∀ f : Point n d → ℝ,
    (∀ x y, nearby x y → |f x - f y| ≤ 1) →
    12 * score n d f ≤ ((n:ℝ)^2-1)*((n:ℝ)^d)^2

-- Supporting lemmas
theorem adjacent {n d : ℕ} (x y : Point n d) (h : nearby x y) (i : Fin d) :
    (x i).val ≤ (y i).val+1 := (h i).1
theorem flip {n d : ℕ} (x y : Point n d) (h : nearby x y) : nearby y x :=
  fun i => ⟨(h i).2,(h i).1⟩
theorem shifted (N S Q t : ℝ) :
    N*(Q+2*t*S+N*t^2)-(S+N*t)^2 = N*Q-S^2 := by ring
theorem pairBound (u v : ℝ) (hu : |u-v| ≤ 1) : (u-v)^2 ≤ 1 := by
  rw [abs_le] at hu
  nlinarith
theorem linearVariance (n : ℝ) :
    (n-1)*(2*n-1)/6 - ((n-1)/2)^2 = (n^2-1)/12 := by ring

end Kings.Cube
end
