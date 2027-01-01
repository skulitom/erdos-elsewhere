import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-046 · Three rows of dominoes. -/

noncomputable section
namespace Moves.Tiles

abbrev Board := List ℕ

def options (cells : Board) : List Board :=
  cells.flatMap fun i =>
    (([i+1,i+3].filter fun j => cells.contains j &&
      (j == i+3 || j/3 == i/3))).map fun j =>
        cells.filter fun t => t != i && t != j

def play : ℕ → Bool → Board → ℕ
  | 0, _, _ => 0
  | k+1, high, cells =>
    match (options cells).map (play k (!high)) with
    | [] => 0
    | x :: xs => 1 + if high then xs.foldl max x else xs.foldl min x

def score (n : ℕ) (high : Bool) := play (3*n/2) high (List.range (3*n))

def threeRows : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ high : Bool, score n high = (4*n+1)/3

-- Supporting lemmas
theorem no_wraparound : options [2,3] = [] := by decide +kernel

theorem one_domino : play 1 true [0,3] = 1 ∧ play 1 false [1,2] = 1 := by decide +kernel

theorem two_columns : score 2 true = 3 ∧ score 2 false = 3 := by decide +kernel

theorem no_cells (k : ℕ) (high : Bool) : play k high [] = 0 := by
  cases k <;> rfl

end Moves.Tiles
end
