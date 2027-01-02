import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Fib.Basic

/-! EE-448 · Three shadows of one placement. -/

noncomputable section
namespace Rooks.Triple

abbrev Board := List ℕ
def pos (v : Board) (i : ℕ) := v[i]?.getD 0
def count (v : Board) (a w b h : ℕ) :=
  let n := v.length
  ((List.range w).filter fun i => (pos v ((a+i)%n) + n - b)%n < h).length
def largest (n : ℕ) (f : ℕ → ℕ) :=
  ((List.range n).map f).foldl max 0
def hole (v : Board) (k : ℕ) :=
  let n := v.length
  largest n fun a => largest n fun b =>
    largest (n+1) fun w => largest (n+1) fun h =>
      if count v a w b h ≤ k then w*h else 0
def boards (n : ℕ) := (List.range n).permutations'

def optimum (n : ℕ) (v : Board) :=
  v ∈ boards n ∧ ∀ w ∈ boards n, hole v 0 ≤ hole w 0
def related (p q t : Board) :=
  (List.range p.length).all fun i => pos t (pos p i) == pos q i
def threeBest : Prop :=
  ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ ∃ p q t, optimum n p ∧ optimum n q ∧
    optimum n t ∧ related p q t = true

-- Supporting lemmas
def a : Board := [0,2,4,6,1,3,5]
def b : Board := [0,4,1,5,2,6,3]
theorem columns : a.Nodup ∧ b.Nodup := by decide +kernel
theorem linked : related a b a = true := by decide +kernel
theorem firstGap : count a 0 2 3 4 = 0 := by decide +kernel
theorem secondGap : count b 0 4 2 2 = 0 := by decide +kernel

end Rooks.Triple
end
