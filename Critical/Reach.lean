import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-372 · The root farthest from help. -/

noncomputable section
namespace Critical.Reach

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

def indices (n : ℕ) := [0] ++ ((List.range (n-2)).map fun j => 2*j+1) ++ [2*n-4]
def candidate (n : ℕ) := polyGrid n (indices n)
def reach : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∀ v, half n v → irregular n v →
    ∀ a ∈ v, ∃ b ∈ candidate n, ∃ y, slope v y = 0 ∧
      ∀ z, slope (candidate n) z = 0 → sq (a-y) ≤ sq (b-z)

-- Supporting lemmas
theorem first : indices 5 = [0,1,3,5,6] := by decide +kernel
theorem exampleEight : indices 8 = [0,1,3,5,7,9,11,12] := by decide +kernel
theorem size (n : ℕ) (h : 2 ≤ n) : (indices n).length = n := by
  simp [indices]; omega
theorem exchange (u v a b z : ℂ) (s : Points) :
    value (u::v::s) z * ((z-a)*(z-b)) = value (a::b::s) z * ((z-u)*(z-v)) := by
  simp [value]; ring
theorem squaredDistance (u v : ℂ) :
    sq (u-v) = sq u + sq v - 2*(u.re*v.re+u.im*v.im) := by
  simp [sq]; ring

end Critical.Reach
end
