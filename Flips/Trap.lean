import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-420 · An entire plateau is stuck. -/

noncomputable section
namespace Flips.Trap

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

def plateau (n c : ℕ) (P : Tri → Prop) :=
  (∃ t, P t) ∧ (∃ s, valid n s ∧ spanCost n s < c) ∧
    ∀ t, P t → valid n t ∧ spanCost n t = c ∧
      ∀ u, flip n t u → c ≤ spanCost n u ∧ (spanCost n u = c → P u)
def alwaysTrapped : Prop := ∀ n : ℕ, 11 ≤ n → ∃ c P, plateau n c P

-- Supporting lemmas
def base : Tri := [(1,10),(2,4),(2,10),(4,7),(4,10),(5,7),(7,10),(8,10)]
def tie : Tri := [(0,2),(2,4),(2,10),(4,7),(4,10),(5,7),(7,10),(8,10)]
def up : Tri := [(1,10),(2,10),(3,10),(4,7),(4,10),(5,7),(7,10),(8,10)]
def cheaper : Tri := [(1,10),(2,4),(2,6),(2,10),(4,6),(6,8),(6,10),(8,10)]
theorem sample : valid 11 base = true ∧ spanCost 11 base = 22 := by decide +kernel
theorem lateral : flip 11 base tie = true ∧ spanCost 11 tie = 22 := by decide +kernel
theorem costly : flip 11 base up = true ∧ spanCost 11 up = 24 := by decide +kernel
theorem other : valid 11 cheaper = true ∧ spanCost 11 cheaper = 21 := by decide +kernel

end Flips.Trap
end
