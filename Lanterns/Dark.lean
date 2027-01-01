import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-205 · Four lamps, one failure. -/

noncomputable section
namespace Lanterns.Dark

abbrev Point := ℝ × ℝ
def dot (p q : Point) := p.1*q.1 + p.2*q.2
def unit (p : Point) : Prop := dot p p = 1
def signal (p z : Point) := 3 / (5 - 4*dot p z)
def power (v : List Point) (z : Point) := (v.map fun p => signal p z).sum

def fourLights : Prop :=
  ∀ v : List Point, v.length = 4 → (∀ p ∈ v, unit p) →
    ∀ s : ℝ, 0 ≤ s → s^2 = 2 → ∃ z, unit z ∧
      ∃ p ∈ v, power v z - signal p z ≤ (9+6*s)/10

-- Supporting lemmas
theorem square : power [(0,1),(-1,0),(0,-1)] (1,0) = 23/15 := by
  norm_num [power,signal,dot]

theorem errorIdentity (a b s : ℝ) (hs : s^2 = 2) (h : a+b = 10) :
    10*(3*b+6*a) - (9+6*s)*a*b = 3*(b-s*a)^2 := by
  rw [← h]
  nlinarith [congrArg (fun v => 3*v*a^2) hs]

theorem guarantee (a b s : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hs : s^2 = 2) (h : a+b = 10) :
    (9+6*s)/10 ≤ 3/a + 6/b := by
  have t := errorIdentity a b s hs h
  rw [div_add_div _ _ ha.ne' hb.ne']
  apply (div_le_div_iff₀ (by norm_num : (0:ℝ) < 10) (mul_pos ha hb)).2
  nlinarith [sq_nonneg (b-s*a)]

theorem contact (s : ℝ) (hs : s^2 = 2) :
    let x := 5*(3-2*s)/4
    5+4*x = s*(5-4*x) := by
  dsimp
  nlinarith

end Lanterns.Dark
end
