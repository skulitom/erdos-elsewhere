import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Exp

/-! EE-568 · A cubic threshold for branching. -/

noncomputable section
namespace Kruskal.Triples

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

def distribution (m k : ℕ) : ℝ :=
  let W := outcomes m (m^3)
  ((W.filter fun v => hubs (m^3) v == k).length : ℝ)/W.length

def rare : Prop :=
  ∃ r : ℝ, 0 < r ∧ ∀ k : ℕ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ m : ℕ, N ≤ m →
    |distribution m k - Real.exp (-r)*r^k/k.factorial| < ε

-- Supporting lemmas
theorem bound (v : List Edge) (n : ℕ) : hubs n v ≤ n := by
  unfold hubs
  exact (List.length_filter_le _ _).trans_eq List.length_range
theorem none : hubs 1 [(0,0)] = 0 := by decide
theorem two : hubs 2 [(0,0),(1,0),(2,0),(2,1),(3,1),(4,1)] = 2 := by decide
theorem scale (m : ℕ) : m^3*m^3 = (m^2)^3 := by ring
theorem coefficient (a b : ℝ) :
    1-a^2-b*(2*b-b^2-a^2) = (1-b)*(1+b-b^2-a^2) := by ring

end Kruskal.Triples
end
