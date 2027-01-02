import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-589 · How many arrows must disappear? -/

noncomputable section
namespace Cancellations.Density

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

def valid (n : ℕ) (A : Board) :=
  ∀ e ∈ cells n, A e.1 e.2 = 0 ∨ A e.1 e.2 = 1

def holes (n : ℕ) (A : Board) :=
  ((cells n).filter fun e => A e.1 e.2 == 0).length

def deletionCost : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k ≤ n →
    (∀ A : Board, valid n A → evenPaths A n k = true → n ≤ k + 2*holes n A) ∧
    ∃ A : Board, valid n A ∧ evenPaths A n k = true ∧ holes n A = (n-k+1)/2

-- Supporting lemmas
theorem exampleSize : holes 6 (plain [(2,3),(3,5)]) = 2 := by decide +kernel
theorem exampleEven : evenPaths (plain [(2,3),(3,5)]) 6 3 = true := by decide +kernel
theorem emptyFails : evenPaths (plain []) 6 3 = false := by decide +kernel
theorem validity (Z : List Cell) (n : ℕ) : valid n (plain Z) := by
  intro e _
  unfold plain
  split <;> simp
theorem countSingles (n k : ℕ) (h : k ≤ n) :
    n - 2*((n-k+1)/2) = k ∨ n - 2*((n-k+1)/2) = k-1 := by omega

end Cancellations.Density
end
