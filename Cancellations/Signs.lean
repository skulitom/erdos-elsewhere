import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-591 · One sign for each destination. -/

noncomputable section
namespace Cancellations.Signs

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

def cancels (A : Board) (n k : ℕ) :=
  (cells n).all fun e => power A k e.1 e.2 == 0

def signed (Z : List Cell) (s : ℕ → ℤ) : Board := fun i j => plain Z i j * s j

def columnSigns : Prop :=
  ∀ (n k : ℕ) (Z : List Cell), 2 ≤ k → k ≤ n → Z.Nodup → Z ⊆ cells n →
    Z.length = (n-k+1)/2 → evenPaths (plain Z) n k = true →
    ∃ s : ℕ → ℤ, (∀ j, s j = 1 ∨ s j = -1) ∧ cancels (signed Z s) n k = true

-- Supporting lemmas
def holes : List Cell := [(2,3),(3,5)]
def witness (j : ℕ) : ℤ := if j = 3 ∨ j = 4 then -1 else 1

theorem good : evenPaths (plain holes) 6 3 = true := by decide +kernel
theorem failed : cancels (signed holes (fun j => (-1:ℤ)^j)) 6 3 = false := by decide +kernel
theorem works : cancels (signed holes witness) 6 3 = true := by decide +kernel
theorem signValue (j : ℕ) : witness j = 1 ∨ witness j = -1 := by
  unfold witness
  split <;> simp
theorem exact : power (plain holes) 3 0 5 = 4 := by decide +kernel

end Cancellations.Signs
end
