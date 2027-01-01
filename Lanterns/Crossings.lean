import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-207 · How many readings identify the lamps?. -/

noncomputable section
namespace Lanterns.Crossings

abbrev Point := ℝ × ℝ
def dot (p q : Point) := p.1*q.1 + p.2*q.2
def unit (p : Point) : Prop := dot p p = 1
def signal (p z : Point) := 3 / (5 - 4*dot p z)
def power (v : List Point) (z : Point) := (v.map fun p => signal p z).sum

def identify : Prop :=
  ∀ a b : List Point, 0 < a.length → a.length = b.length →
    (∀ p ∈ a ++ b, unit p) → ∀ z : List Point, z.Nodup →
    2*a.length < z.length → (∀ x ∈ z, unit x ∧ power a x = power b x) → a.Perm b

-- Supporting lemmas
theorem diagonal (s : ℝ) :
    power [(1,0),(-1,0)] (s,s) = power [(0,1),(0,-1)] (s,s) := by
  simp [power,signal,dot]

theorem otherDiagonal (s : ℝ) :
    power [(1,0),(-1,0)] (s,-s) = power [(0,1),(0,-1)] (s,-s) := by
  simp [power,signal,dot,add_comm]

theorem separate : power [(1,0),(-1,0)] (1,0) ≠ power [(0,1),(0,-1)] (1,0) := by
  norm_num [power,signal,dot]

theorem pole (z : ℝ) : 5*z - 2*(z^2+1) = -(2*z-1)*(z-2) := by ring

end Lanterns.Crossings
end
