import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-392 · The most popular output diagram. -/

noncomputable section
namespace Strips.Output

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

def row (n : ℕ) (v : Shape) (a : ℕ) :=
  ((List.range (n/2+1)).filter fun b => decide (0 < mult n a b v)).length
def hits (n : ℕ) (v : Shape) :=
  ((List.range (n/2+1)).map (row n v)).sum
def peak (n : ℕ) := (2*n^2 + (if n%2 = 0 then 7 else 5)*n + 10)/10
def incoming : Prop :=
  (∀ n : ℕ, 1 ≤ n →
    (∀ v, valid n v → hits n v ≤ peak n) ∧
    (∃ v, valid n v ∧ hits n v = peak n)) ∧
  (∀ k : ℕ, 1 ≤ k → ∀ v, valid (10*k) v → hits (10*k) v = peak (10*k) →
    v = (12*k,6*k,2*k,0))

-- Supporting lemmas
theorem counts : (List.range 6).map (row 10 (12,6,2,0)) = [3,5,6,6,5,3] := by
  decide +kernel
theorem ten : hits 10 (12,6,2,0) = 28 := by decide +kernel
theorem upperTie : hits 5 (7,3,0,0) = 8 := by decide +kernel
theorem lowerTie : hits 5 (6,3,1,0) = 8 := by decide +kernel

end Strips.Output
end
