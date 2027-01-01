import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-370 · A gap around the regular polygon. -/

noncomputable section
namespace Critical.Gap

abbrev Points := List ℂ

def half (n : ℕ) (v : Points) : Prop :=
  v.length = n ∧ v.Nodup ∧ ∀ a ∈ v, a^(2*n) = 1
-- On this grid the two regular choices are characterized by constant nth power.
def irregular (n : ℕ) (v : Points) : Prop :=
  ∃ a ∈ v, ∃ b ∈ v, a^n ≠ b^n

def value : Points → ℂ → ℂ
  | [], _ => 1
  | a::v, z => (z-a)*value v z
-- Product rule for the monic polynomial.
def slope : Points → ℂ → ℂ
  | [], _ => 0
  | a::v, z => value v z + (z-a)*slope v z
def sq (z : ℂ) : ℝ := z.re^2 + z.im^2

def outerGap : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ v, half n v → irregular n v →
    ∃ z, slope v z = 0 ∧ 1 ≤ 4*(sq z)^n

-- Supporting lemmas
theorem opposite (a z : ℂ) :
    slope [1,-1,a,-a] z = 2*z*(2*z^2-1-a^2) := by simp [slope, value]; ring
theorem factor (a z : ℂ) (ha : a^2 = Complex.I) (hz : 2*z^2 = 1+Complex.I) :
    slope [1,-1,a,-a] z = 0 := by
  rw [opposite, ha, hz]; ring
theorem product (u v : ℂ) : sq (u*v) = sq u * sq v := by
  simp [sq, Complex.mul_re, Complex.mul_im]; ring
theorem diagonal : sq (1+Complex.I) = 2 := by norm_num [sq]
theorem radius (z : ℂ) (hz : 2*z^2 = 1+Complex.I) : 4*(sq z)^2 = 2 := by
  have h := congrArg sq hz
  rw [product, diagonal, pow_two, product] at h
  have h2 : sq 2 = 4 := by norm_num [sq]
  rw [h2] at h
  rw [pow_two]
  exact h

end Critical.Gap
end
