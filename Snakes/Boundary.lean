import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-345 · A path around almost half as many holes. -/

noncomputable section
namespace Snakes.Boundary

abbrev Cell := ℤ × ℤ
abbrev Trail := List Cell

def dist (a b : Cell) := (a.1-b.1).natAbs + (a.2-b.2).natAbs
def snake : Trail → Bool
  | [] | [_] => true
  | a::b::w => dist a b == 1 && w.all (fun z => dist a z > 1) && snake (b::w)

def diagonal (a b : Cell) : Bool :=
  (a.1-b.1).natAbs == 1 && (a.2-b.2).natAbs == 1
-- Count only corner contacts outside ordinary bends.
def gain (x : Cell) (v : Trail) := ((v.drop 2).filter (diagonal x)).length
def holes : Trail → ℕ
  | [] => 0
  | x::v => gain x v + holes v

def boundaryCost : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    ∃ v : Trail, snake v = true ∧ v.length = n ∧
      ((n : ℝ) - 2*holes v)^2 ≤ (6+ε)*n

-- Supporting lemmas
def examplePath : Trail := [(-1,4),(-2,4),(-2,3),(-3,3),(-3,2),(-3,1),(-2,1),(-1,1),(-1,2),(0,2),(0,3),(1,3),(2,3),(2,2),(2,1),(1,1),(1,0),(0,0)]
theorem legal : snake examplePath = true := by decide +kernel
theorem shape : examplePath.length = 18 ∧ holes examplePath = 4 := by decide +kernel
theorem exposed (n : ℤ) : 4*n-2*(n-1) = 2*n+2 := by ring
theorem deficit (n h : ℝ) (p : 4*(n+h) ≤ (n+1-2*h)^2) :
    2*n+8*h ≤ (n-2*h)^2+1 := by nlinarith

end Snakes.Boundary
end
