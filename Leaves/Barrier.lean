import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-259 · Between the best shapes. -/

noncomputable section
namespace Leaves.Barrier

inductive Tree
  | tip
  | node (x y : Tree)

open Tree

def size : Tree → ℕ
  | tip => 1
  | node x y => size x + size y

def cost : Tree → ℕ
  | tip => 0
  | node x y => cost x + cost y + size x + size y

inductive Move : Tree → Tree → Prop
  | fwd (a b c) : Move (node (node a b) c) (node a (node b c))
  | back (a b c) : Move (node a (node b c)) (node (node a b) c)
  | left {x y} (z) : Move x y → Move (node x z) (node y z)
  | right {x y} (z) : Move x y → Move (node z x) (node z y)

inductive Route (cap : ℕ) (x : Tree) : Tree → Prop
  | start : cost x ≤ cap → Route cap x x
  | next {y z} : Route cap x y → Move y z → cost z ≤ cap → Route cap x z

def best (n : ℕ) (x : Tree) : Prop :=
  size x = n ∧ ∀ y, size y = n → cost x ≤ cost y

def enough (n b : ℕ) : Prop :=
  ∀ x y, best n x → best n y → Route (cost x+b) x y

def exactBarrier : Prop :=
  ∀ r : ℕ, 1 ≤ r →
    enough (3*2^r) (2^(r-1)) ∧ ¬ enough (3*2^r) (2^(r-1)-1)

-- Supporting lemmas
theorem balance (a b c : Tree) :
    cost (node (node a b) c) + size c = cost (node a (node b c)) + size a := by
  simp only [cost, size]
  omega

def duo := node tip tip
def trio := node duo tip

theorem six : size (node trio trio) = 6 := by decide +kernel
theorem before : cost (node trio trio) = 16 := by decide +kernel
theorem after : cost (node duo (node tip trio)) = 17 := by decide +kernel
theorem uphill : Move (node trio trio) (node duo (node tip trio)) := Move.fwd duo tip trio

end Leaves.Barrier
end
