import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-513 · Protecting the least frequent leaves. -/

noncomputable section
namespace Quartets.Bottom

inductive Tree where
  | tip
  | fork (l r : Tree)
open Tree

def n : Tree → ℕ
  | tip => 1
  | fork l r => n l + n r

def grow : ℕ → ℕ → Tree
  | 0, _ => tip
  | k+1, m => if m ≤ 1 then tip else fork (grow k (m/2)) (grow k (m-m/2))

def evenTree (m : ℕ) := grow m m
def pairs (m : ℕ) := m*(m-1)/2

def counts : Tree → List ℕ
  | tip => [0]
  | fork l r =>
    ((counts l).map fun s => s+(n l-1)*pairs (n r)) ++
    ((counts r).map fun s => s+(n r-1)*pairs (n l))

def ins (a : ℕ) : List ℕ → List ℕ
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::ins a bs
def orderedCounts (t : Tree) := (counts t).foldr ins []

def low (t : Tree) (k : ℕ) := (((orderedCounts t)).take k).sum
def top (t : Tree) (k : ℕ) := (((orderedCounts t).reverse).take k).sum

def poorest : Prop :=
  ∀ t : Tree, ∀ k : ℕ, k ≤ n t → low t k ≤ low (evenTree (n t)) k

-- Supporting lemmas
theorem size (t : Tree) : (counts t).length = n t := by
  induction t with
  | tip => rfl
  | fork l r a b => simp [counts, n, a, b]
theorem built (m h : ℕ) (p : 1 ≤ m) (b : m ≤ h) : n (grow h m) = m := by
  induction h generalizing m with
  | zero => omega
  | succ h ih =>
    rw [grow]
    split
    · simp [n]; omega
    · rw [n, ih (m/2) (by omega) (by omega), ih (m-m/2) (by omega) (by omega)]
      omega
def skew := fork (evenTree 3) (evenTree 5)
theorem equal : counts (evenTree 8) = List.replicate 8 19 := by decide +kernel
theorem skewed : orderedCounts skew = [14,14,14,15,15,20,20,20] := by decide +kernel
theorem tail : low skew 3 = 42 ∧ low (evenTree 8) 3 = 57 := by decide +kernel

end Quartets.Bottom
end
