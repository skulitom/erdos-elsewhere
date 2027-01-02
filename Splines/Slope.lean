import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-527 · Put the shortest steps together. -/

noncomputable section
namespace Splines.Slope

abbrev Row := ℕ → ℝ

-- h records gap lengths, y the readings, p one sixth of the second derivatives.
def curve (n : ℕ) (h y p : Row) : Prop :=
  p 0 = 0 ∧ p n = 0 ∧ ∀ i : ℕ, i+1 < n →
    h i * p i + 2*(h i+h (i+1))*p (i+1) + h (i+1)*p (i+2) =
      (y (i+2)-y (i+1))/h (i+1) - (y (i+1)-y i)/h i


def small (n : ℕ) (y : Row) := ∀ i, i ≤ n → |y i| ≤ 1
def width (v : List ℝ) : Row := fun i => v[i]?.getD 1
def slope (h y p : Row) (i : ℕ) :=
  (y (i+1)-y i)/h i - h i*(2*p i+p (i+1))
def rightSlope (h y p : Row) (i : ℕ) :=
  (y (i+1)-y i)/h i + h i*(p i+2*p (i+1))

def largestSlope : Prop :=
  ∀ v : List ℝ, 2 ≤ v.length → (∀ a ∈ v, 0 < a) →
    (∀ i, i+1 < v.length → width v i ≤ width v (i+1)) →
    ∃ y p, small v.length y ∧ curve v.length (width v) y p ∧
      ∀ w : List ℝ, w.Perm v → ∀ u z, small w.length u → curve w.length (width w) u z →
        ∀ i, i < w.length →
          max |slope (width w) u z i| |rightSlope (width w) u z i| ≤
            |slope (width v) y p 0|

-- Supporting lemmas
theorem joins (n : ℕ) (h y p : Row) (i : ℕ) (hi : i+1 < n) (hc : curve n h y p) :
    rightSlope h y p i = slope h y p (i+1) := by
  unfold rightSlope slope
  linarith [hc.2.2 i hi]
theorem left (h y p : Row) (hp : p 0 = 0) :
    slope h y p 0 = (y 1-y 0)/h 0 - h 0*p 1 := by simp [slope, hp]
theorem threeGaps : ((396:ℝ)+432+40+4)/336 = 109/42 := by norm_num
theorem reordered : ((486:ℝ)+512+35+9)/426 < 109/42 := by norm_num

end Splines.Slope
end
