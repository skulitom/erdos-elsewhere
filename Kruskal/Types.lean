import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum

/-! EE-565 · Can one junction beat every chain? -/

noncomputable section
namespace Kruskal.Types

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

def same (v w : List Edge) := v.all w.contains && w.all v.contains
def mass (n : ℕ) (v : List Edge) := ((outcomes 3 n).filter fun w => same v w).length

def dominates : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ v ∈ outcomes 3 n, ∀ w ∈ outcomes 3 n,
    hubs n v = 1 → hubs n w = 0 → mass n w < mass n v

-- Supporting lemmas
theorem square : forest 2 (edges 2 2) id = [(0,0),(0,1),(1,0)] := by decide +kernel
theorem first : hubs 2 (forest 3 (edges 3 2) id) = 1 := by decide
theorem other : hubs 2 (forest 3 [(0,0),(1,0),(1,1),(2,1),(0,1),(2,0)] id) = 0 := by
  decide +kernel
theorem separation : 47*221760 > 551*18480 := by decide
theorem order (v : List Edge) : same v v = true := by
  simp [same,List.all_eq_true]

end Kruskal.Types
end
