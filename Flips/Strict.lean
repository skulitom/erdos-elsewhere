import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-417 · The shapes that cannot budge. -/

noncomputable section
namespace Flips.Strict

abbrev Edge := ℕ × ℕ
abbrev Tri := List Edge
-- Sorted endpoints, lexicographic order and no alternating endpoints.
def compatible (e f : Edge) : Bool :=
  decide ((e.1 < f.1 ∨ (e.1 = f.1 ∧ e.2 < f.2)) ∧
    ¬ (e.1 < f.1 ∧ f.1 < e.2 ∧ e.2 < f.2))
def clean : Tri → Bool
  | [] => true
  | e::es => es.all (compatible e) && clean es
def valid (n : ℕ) (t : Tri) : Bool :=
  decide (t.length + 3 = n) && clean t &&
    t.all (fun e => decide (e.1 + 1 < e.2 ∧ e.2 < n ∧ e.2-e.1+1 < n))
def spanCost (n : ℕ) (t : Tri) : ℕ :=
  (t.map fun e => min (e.2-e.1) (n-(e.2-e.1))).sum
def flip (n : ℕ) (s t : Tri) : Bool :=
  valid n s && valid n t && decide ((s.filter fun e => !t.contains e).length = 1)

def strict (n : ℕ) (t : Tri) : Prop :=
  valid n t ∧ ∀ u, flip n t u → spanCost n t < spanCost n u
def strictSizes : Prop :=
  ∀ n : ℕ, 4 ≤ n → ((∃ t, strict n t) ↔ ∃ k : ℕ, 1 ≤ k ∧ n = 3*2^k)

-- Supporting lemmas
def a : Tri := [(0,2),(0,4),(2,4)]
def neighbors : List Tri :=
  [[(0,4),(1,4),(2,4)], [(0,2),(2,4),(2,5)], [(0,2),(0,3),(0,4)]]
theorem hex : valid 6 a = true ∧ spanCost 6 a = 6 := by decide +kernel
theorem attempts : neighbors.all (flip 6 a) = true := by decide +kernel
theorem increase : neighbors.map (spanCost 6) = [7,7,7] := by decide +kernel
theorem localTest (p q r s : ℕ) :
    p+q < min (q+r) (p+s) ↔ p < r ∧ q < s := by omega

end Flips.Strict
end
