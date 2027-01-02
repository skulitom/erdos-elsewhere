import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum

/-! EE-567 · A star left after pruning. -/

noncomputable section
namespace Kruskal.Star

abbrev Edge := ℕ × ℕ

def edges (m n : ℕ) := (List.range m).flatMap fun i =>
  (List.range n).map fun j => (i,j)

-- The right vertex j has internal label m+j.
def forest (m : ℕ) : List Edge → (ℕ → ℕ) → List Edge
  | [], _ => []
  | e::es, c =>
    let a := c e.1
    let b := c (m+e.2)
    if a = b then forest m es c
    else e :: forest m es (fun i => if c i = b then a else c i)

def outcomes (m n : ℕ) := (edges m n).permutations'.map fun es => forest m es id

def degree (v : List Edge) (j : ℕ) := (v.filter fun e => e.2 == j).length

def hubs (n : ℕ) (v : List Edge) :=
  ((List.range n).filter fun j => decide (3 ≤ degree v j)).length

def center (v : List Edge) := (List.range 4).any fun i =>
  (v.filter fun e => e.1 == i && degree v e.2 == 2).length == 3

def clean (n : ℕ) := (outcomes 4 n).filter fun v => hubs n v == 0
def star (n : ℕ) : ℝ := (((clean n).filter center).length : ℝ) / (clean n).length

def starLimit : Prop :=
  (∀ n : ℕ, 3 ≤ n → star (n+1) < star n) ∧
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |star n - 4/15| < ε

-- Supporting lemmas
theorem yes : center [(0,0),(1,0),(0,1),(2,1),(0,2),(3,2)] = true := by decide
theorem no : center [(0,0),(1,0),(1,1),(2,1),(2,2),(3,2)] = false := by decide
theorem four : (4:ℝ)*6/(6*5*3) = 4/15 := by norm_num
theorem comparison : 423*1732618 > 494641*1459 ∧ 494641*15 > 4*1732618 := by decide
theorem upper (n : ℕ) : star n ≤ 1 := by
  apply div_le_one_of_le₀ _ (Nat.cast_nonneg _)
  exact Nat.cast_le.mpr (List.length_filter_le _ _)

end Kruskal.Star
end
