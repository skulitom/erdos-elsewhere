import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-391 · Can a histogram identify its factors?. -/

noncomputable section
namespace Strips.Histograms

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

def pattern (n a b u v : ℕ) : Prop :=
  ∃ k : ℕ,
    (n = 3*k ∧ 2 ≤ k ∧ (a,b,u,v) = (k-1,k-1,k-1,k)) ∨
    (n = 3*k ∧ 3 ≤ k ∧ (a,b,u,v) = (k-2,k-1,k-1,k+1)) ∨
    (n = 3*k+2 ∧ 1 ≤ k ∧ (a,b,u,v) = (k,k,k+1,k+1))
def classify : Prop :=
  ∀ n a b u v : ℕ, a ≤ b → 2*b ≤ n → u ≤ v → 2*v ≤ n →
    (a < u ∨ (a = u ∧ b < v)) →
    (pattern n a b u v ↔
      0 < layer n a b 2 ∧ ∀ r : ℕ, layer n a b (r+1) = layer n u v (r+1))

-- Supporting lemmas
def short (a : ℕ) := [1,2,3].map (layer 5 a a)
set_option maxHeartbeats 1500000 in
theorem first : short 1 = [15,3,0] := by decide +kernel
set_option maxHeartbeats 1500000 in
theorem second : short 2 = [15,3,0] := by decide +kernel
set_option maxHeartbeats 1500000 in
theorem noHigher :
    ((shapes 5).all fun v => decide (mult 5 1 1 v ≤ 2 ∧ mult 5 2 2 v ≤ 2)) = true := by
  decide +kernel
theorem separate : mult 5 1 1 (7,2,1,0) = 2 ∧ mult 5 2 2 (7,2,1,0) = 0 := by
  decide +kernel
theorem reverse : mult 5 1 1 (4,3,2,1) = 0 ∧ mult 5 2 2 (4,3,2,1) = 2 := by
  decide +kernel

end Strips.Histograms
end
