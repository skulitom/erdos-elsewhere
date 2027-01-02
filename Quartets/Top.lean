import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-514 · Where to put the red leaves. -/

noncomputable section
namespace Quartets.Top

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

def ordered : Tree → Bool
  | tip => true
  | fork l r => decide (n l ≤ n r) && ordered l && ordered r

def greedyWinner : Prop :=
  ∀ t : Tree, ∀ k : ℕ, k ≤ n t → ∃ u : Tree, n u = n t ∧ ordered u ∧
    top t k ≤ ((counts u).take k).sum

-- Supporting lemmas
def fourSix := fork (evenTree 4) (evenTree 6)
theorem topThree :
    top (fork (evenTree 3) (evenTree 5)) 3 = 60 ∧ top (evenTree 8) 3 = 57 := by
  decide +kernel
theorem exampleOrder : ordered fourSix := by
  decide +kernel
theorem topFive : ((counts fourSix).take 5).sum = 220 := by decide +kernel
theorem total : (counts fourSix).sum = 400 ∧ (counts (evenTree 10)).sum = 424 := by
  decide +kernel

end Quartets.Top
end
