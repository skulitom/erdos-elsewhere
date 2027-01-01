import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-390 · A single product wins at every threshold. -/

noncomputable section
namespace Strips.Layers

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

def shapes (n : ℕ) : List Shape :=
  (List.range (n/2+1)).flatMap fun t =>
    (List.range' t ((2*n-t)/3+1-t)).flatMap fun z =>
      (List.range' z ((2*n-t-z)/2+1-z)).map fun y => (2*n-t-z-y,y,z,t)
def layer (n a b r : ℕ) :=
  ((shapes n).filter fun v => decide (r ≤ mult n a b v)).length

def prediction (n : ℕ) :=
  let k := n/3
  (k+1)*(2*k^2+3*k+2)/2 + n%3*(k+1)^2
def allThresholds : Prop :=
  ∀ n d : ℕ, 3*d ≤ n →
    layer n (n/3) (n/3) (d+1) = prediction (n-3*d) ∧
    ∀ a b : ℕ, a ≤ b → 2*b ≤ n → layer n a b (d+1) ≤ prediction (n-3*d)

-- Supporting lemmas
theorem small : layer 3 1 1 1 = prediction 3 := by decide +kernel
theorem repeated : layer 3 1 1 2 = prediction 0 := by decide +kernel
theorem next : layer 4 1 1 1 = 11 ∧ layer 4 1 1 2 = 2 := by decide +kernel
theorem thirdDifference (k r : ℤ) :
    let f := fun x : ℤ => (x+1)*(2*x^2+3*x+2) + 2*r*(x+1)^2
    f (k+3) - 3*f (k+2) + 3*f (k+1) - f k = 12 := by
  dsimp
  ring

end Strips.Layers
end
