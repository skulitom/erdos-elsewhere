import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-419 · How high is the pass?. -/

noncomputable section
namespace Flips.Barrier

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

def walk (n h : ℕ) (t : Tri) : Tri → List Tri → Bool
  | s, [] => s == t
  | s, u::us => flip n s u && decide (spanCost n u ≤ h) && walk n h t u us
def connectedAt (n d : ℕ) : Prop :=
  ∀ s t, opt n s → opt n t → ∃ us, walk n (spanCost n s + d) t s us = true
def threshold : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    let n := 3*2^k
    connectedAt n (2^(k-1)) ∧ ¬ connectedAt n (2^(k-1)-1)

-- Supporting lemmas
def a : Tri := [(0,2),(0,4),(2,4)]
def b : Tri := [(1,3),(1,5),(3,5)]
def u : Tri := [(0,2),(2,4),(2,5)]
def v : Tri := [(1,5),(2,4),(2,5)]
def w : Tri := [(1,5),(2,5),(3,5)]
theorem endpoints : valid 6 a = true ∧ valid 6 b = true := by decide +kernel
theorem profile : [a,u,v,w,b].map (spanCost 6) = [6,7,7,7,6] := by decide +kernel
theorem crossing : walk 6 7 b a [u,v,w,b] = true := by decide +kernel
theorem noSlack : walk 6 6 b a [u,v,w,b] = false := by decide +kernel

end Flips.Barrier
end
