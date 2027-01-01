import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-369 · Which roots push a critical point farthest out?. -/

noncomputable section
namespace Critical.Edge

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
def rootStep (n : ℕ) : ℂ :=
  (Real.cos (Real.pi / n) : ℂ) + Real.sin (Real.pi / n) * Complex.I
def polyGrid (n : ℕ) (v : List ℕ) := v.map fun i => (rootStep n)^i

def arc (n : ℕ) := polyGrid n (List.range n)
def arcMax : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ v, half n v → ∀ z, slope v z = 0 →
    ∃ y, slope (arc n) y = 0 ∧ sq z ≤ sq y

-- Supporting lemmas
theorem cubic (a b z : ℂ) (hs : a+b = 1) (hp : a*b = 1) :
    slope [1,a,b] z = 3*z^2-4*z+2 := by
  calc
    _ = 3*z^2-2*(1+(a+b))*z+(a+b)+a*b := by simp [slope, value]; ring
    _ = _ := by rw [hs,hp]; ring
theorem criticalCubic (u : ℂ) (hu : u^2 = -2) :
    3*((2+u)/3)^2-4*((2+u)/3)+2 = 0 := by
  calc
    _ = (u^2+2)/3 := by ring
    _ = _ := by rw [hu]; ring
theorem radius (x : ℝ) (hx : x^2 = 2) : (2/3 : ℝ)^2+(x/3)^2 = 2/3 := by nlinarith
theorem symmetric (x : ℂ) : sq (-x) = sq x := by simp [sq]

end Critical.Edge
end
