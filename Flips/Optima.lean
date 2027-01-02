import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-418 · How many cheapest triangulations?. -/

noncomputable section
namespace Flips.Optima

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
def opt (n : ℕ) (t : Tri) : Prop :=
  valid n t ∧ ∀ u, valid n u → spanCost n t ≤ spanCost n u

def tally (n h s m : ℕ) : Prop :=
  3 * (m + if n = 4*h then n/2 else 0) = n * Nat.choose (3*h) s
def minimumCount : Prop :=
  ∀ n k s : ℕ, 4 ≤ n → n = 3*2^k + s → s < 3*2^k →
    ∃ l : List Tri, l.Nodup ∧ (∀ t, t ∈ l ↔ opt n t) ∧ tally n (2^k) s l.length

-- Supporting lemmas
theorem eight : tally 8 2 2 36 := by unfold tally; decide +kernel
theorem nine : tally 9 2 3 60 := by unfold tally; decide +kernel
theorem twelve : tally 12 4 0 4 := by unfold tally; decide +kernel
theorem blockStart (h m : ℕ) (hp : 0 < h) :
    tally (3*h) h 0 m ↔ m = h := by
  have hi : 3*h ≠ 4*h := by omega
  simp [tally, hi]

end Flips.Optima
end
