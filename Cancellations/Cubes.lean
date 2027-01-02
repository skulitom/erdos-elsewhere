import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-590 · Counting the patterns that kill the cube. -/

noncomputable section
namespace Cancellations.Cubes

abbrev Board := ℕ → ℕ → ℤ
abbrev Cell := ℕ × ℕ

def cells (n : ℕ) : List Cell :=
  (List.range n).flatMap fun j => (List.range j).map fun i => (i,j)

-- Only entries above the diagonal are read.
def power (A : Board) : ℕ → Board
  | 0 => fun i j => if i = j then 1 else 0
  | k+1 => fun i j => ((List.range j).map fun h => power A k i h * A h j).sum

def evenPaths (A : Board) (n k : ℕ) :=
  (cells n).all fun e => power A k e.1 e.2 % 2 == 0

def plain (Z : List Cell) : Board := fun i j => if (i,j) ∈ Z then 0 else 1

def choose : ℕ → List Cell → List (List Cell)
  | 0, _ => [[]]
  | _+1, [] => []
  | z+1, a::as => choose (z+1) as ++ (choose z as).map (a :: ·)

def count (n k z : ℕ) :=
  ((choose z (cells n)).filter fun Z => evenPaths (plain Z) n k).length

def cubeCensus : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    2*count (2*m) 3 (m-1) + 11*m = 5*m*m+8 ∧ count (2*m+1) 3 (m-1) = m

-- Supporting lemmas
theorem four : count 4 3 1 = 3 := by decide +kernel
theorem five : count 5 3 1 = 2 := by decide +kernel
theorem six : count 6 3 2 = 10 := by decide +kernel
theorem nonlocalHole : evenPaths (plain [(2,3),(4,5),(2,7)]) 8 3 = true := by decide +kernel
theorem secondDifference (m : ℤ) :
    (5*(m+2)^2-11*(m+2)+8)-2*(5*(m+1)^2-11*(m+1)+8)+(5*m^2-11*m+8) = 10 := by ring

end Cancellations.Cubes
end
