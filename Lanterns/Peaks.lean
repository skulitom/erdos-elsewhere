import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-208 · Counting bright spots. -/

noncomputable section
namespace Lanterns.Peaks

abbrev Point := ℝ × ℝ
def dot (p q : Point) := p.1*q.1 + p.2*q.2
def unit (p : Point) : Prop := dot p p = 1
def signal (p z : Point) := 3 / (5 - 4*dot p z)
def power (v : List Point) (z : Point) := (v.map fun p => signal p z).sum

def gap (x y : Point) := (x.1-y.1)^2 + (x.2-y.2)^2

def peak (v : List Point) (z : Point) : Prop :=
  unit z ∧ ∃ r : ℝ, 0 < r ∧ ∀ y, unit y → 0 < gap y z → gap y z < r →
    power v y < power v z

def peaks : Prop :=
  ∀ v : List Point, 0 < v.length → (∀ p ∈ v, unit p) →
    ∀ z : List Point, z.Nodup → (∀ p ∈ z, peak v p) → z.length ≤ v.length

-- Supporting lemmas
def curvature (c s : ℝ) := 8*s^2-c*(5-4*c)

theorem far : 0 < curvature (4/5) (3/5) := by norm_num [curvature]
theorem near : curvature (12/13) (5/13) < 0 := by norm_num [curvature]

theorem reflected (c s x y : ℝ) :
    power [(c,s),(c,-s)] (x,y) = power [(c,s),(c,-s)] (x,-y) := by
  simp [power,signal,dot,add_comm]

theorem single (p z : Point) (hp : unit p) (hz : unit z) (h : 0 < gap p z) :
    power [p] z < power [p] p := by
  simp only [power,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,signal]
  unfold unit at *
  have a : dot p z < 1 := by
    unfold dot at *
    unfold gap at h
    nlinarith
  rw [hp]
  apply (div_lt_div_iff₀ (by linarith) (by norm_num)).2
  linarith

end Lanterns.Peaks
end
