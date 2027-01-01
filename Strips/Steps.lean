import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-389 · One more copy for every staircase. -/

noncomputable section
namespace Strips.Steps

abbrev Shape := ℕ × ℕ × ℕ × ℕ
def valid (n : ℕ) (v : Shape) : Prop :=
  let (x,y,z,t) := v
  x ≥ y ∧ y ≥ z ∧ z ≥ t ∧ x+y+z+t = 2*n
-- First difference of the level sizes of a three-dimensional box.
-- The side lengths count lattice points, so a zero length means an empty box.
def box (i j k h : ℕ) :=
  (h + (h-(i+j)) + (h-(j+k)) + (h-(i+k))) -
    ((h-i) + (h-j) + (h-k) + (h-(i+j+k)))
def mult (n a b : ℕ) (v : Shape) :=
  let (x,y,z,t) := v
  let p := max (n-a) y
  let q := max a z
  box (x+1-p) (min (n-a) y+1-q) (min a z+1-t) (n+b+1-(p+q+t))

def peel : Prop :=
  ∀ n a b d : ℕ, a ≤ b → 2*b ≤ n → ∀ x y z t : ℕ, valid n (x,y,z,t) →
    (d < mult n a b (x,y,z,t) ↔
      d ≤ a ∧ 2*b+d ≤ n ∧ y+d ≤ x ∧ z+d ≤ y ∧ t+d ≤ z ∧
      0 < mult (n-3*d) (a-d) (b-d) (x-3*d,y-2*d,z-d,t))

-- Supporting lemmas
theorem diagonal (d : ℕ) : mult (3*d) d d (3*d,2*d,d,0) = d+1 := by
  simp only [mult, box]
  omega
theorem shifted : mult 6 2 2 (7,4,1,0) = 2 ∧ mult 3 1 1 (4,2,0,0) = 1 := by
  decide +kernel
theorem equalRows : mult 3 1 1 (2,2,2,0) = 1 := by decide +kernel
theorem tooLong : mult 3 1 1 (6,0,0,0) = 0 := by decide +kernel

end Strips.Steps
end
