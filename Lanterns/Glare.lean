import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-206 · Shade the brightest lamp. -/

noncomputable section
namespace Lanterns.Glare

abbrev Point := ℝ × ℝ
def dot (p q : Point) := p.1*q.1 + p.2*q.2
def unit (p : Point) : Prop := dot p p = 1
def signal (p z : Point) := 3 / (5 - 4*dot p z)
def power (v : List Point) (z : Point) := (v.map fun p => signal p z).sum

def target (n : ℕ) : ℝ :=
  n*((2:ℝ)^n-1)/(2^n+1) - 3/(5-4*Real.cos (Real.pi/n))

def midpoint : Prop :=
  ∀ v : List Point, 2 ≤ v.length → (∀ p ∈ v, unit p) →
    ∃ z, unit z ∧ ∀ p ∈ v, target v.length ≤ power v z - signal p z

-- Supporting lemmas
theorem antipodes : target 2 = 3/5 := by norm_num [target,Real.cos_pi_div_two]

theorem nonnegative (u : ℝ) (hu : 0 ≤ u) (h : u ≤ 1) :
    3/5 ≤ 3/(5-4*u) := by
  apply (div_le_div_iff₀ (by norm_num : (0:ℝ) < 5) (by linarith : 0 < 5-4*u)).2
  linarith

theorem equilateral : (3:ℝ)*(8-1)/(8+1)-3/(5-4*(1/2)) = 4/3 := by norm_num

theorem doubled : power [(1,0),(-1,0),(-1,0)] (1,0) = 11/3 := by
  norm_num [power,signal,dot]

end Lanterns.Glare
end
