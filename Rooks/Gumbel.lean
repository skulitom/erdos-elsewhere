import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-447 · A random clear patch. -/

noncomputable section
namespace Rooks.Gumbel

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

def cdf (n : ℕ) (x : ℝ) :=
  (((boards n).filter fun v =>
    (hole v 0 : ℝ)/n - Real.log n - 3*Real.log (Real.log n) ≤ x).length : ℝ) /
    (boards n).length
def gumbelLaw : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ x : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    |cdf n x - Real.exp (-c * Real.exp (-x))| < ε

-- Supporting lemmas
theorem three : (boards 3).length = 6 := by decide +kernel
theorem four : (boards 4).length = 24 := by decide +kernel
theorem seam : count [0,1,2,3,4] 4 2 1 3 = 0 := by decide +kernel
theorem both : count [0,1,2,3,4] 4 2 4 2 = 2 := by decide +kernel

end Rooks.Gumbel
end
