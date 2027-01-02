import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Fib.Basic

/-! EE-445 · Fibonacci steps on a grid. -/

noncomputable section
namespace Rooks.Step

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

def fibBoard (m : ℕ) (v : Board) :=
  ∃ a : ℕ, a < Nat.fib m ∧
    (v = step (Nat.fib m) (Nat.fib (m-2)) a ∨ v = step (Nat.fib m) (Nat.fib (m-1)) a)
def sharpAndRigid : Prop :=
  ∀ m : ℕ, 5 ≤ m →
    (∃ v ∈ boards (Nat.fib m), hole v 0 = target m) ∧
    ∀ v ∈ boards (Nat.fib m), target m ≤ hole v 0 ∧ (hole v 0 = target m ↔ fibBoard m v)

-- Supporting lemmas
def sample := step 8 3 0
theorem columns : sample = [0,3,6,1,4,7,2,5] := by decide +kernel
theorem wide : count sample 0 2 4 4 = 0 := by decide +kernel
theorem tall : count sample 0 4 4 2 = 0 := by decide +kernel
theorem values : [5,6,7,8,9].map target = [4,8,16,28,49] := by decide +kernel

end Rooks.Step
end
