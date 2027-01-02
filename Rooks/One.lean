import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Fib.Basic

/-! EE-446 · One mark may disappear. -/

noncomputable section
namespace Rooks.One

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
def step (n s a : ℕ) := (List.range n).map fun i => (a+s*i)%n
def target (m : ℕ) :=
  (Nat.fib ((m+3)/2)-1)*(Nat.fib ((m+4)/2)-1)

def oneMark : Prop :=
  ∀ m : ℕ, 6 ≤ m →
    (∃ v ∈ boards (Nat.fib m), hole v 1 = target (m+1)) ∧
    ∀ v ∈ boards (Nat.fib m), target (m+1) ≤ hole v 1

-- Supporting lemmas
def sample := step 8 3 0
theorem left : count sample 0 4 2 4 = 1 := by decide +kernel
theorem right : count sample 0 4 4 4 = 1 := by decide +kernel
theorem larger : count sample 0 4 4 5 = 2 := by decide +kernel
theorem next : [7,8,9].map target = [16,28,49] := by decide +kernel

end Rooks.One
end
