import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-034 · Pay by the look. -/

noncomputable section
namespace Bridges.Queries

open Finset

abbrev Table := ℕ → ℕ → ℕ

def splitCost (C : Table) (n k i : ℕ) : ℕ :=
  n.choose k + ∑ j ∈ range (i+1), if j ≤ k then
    C i j * (n-i).choose (k-j) + i.choose j * C (n-i) (k-j) else 0

def best (f : ℕ → ℕ) (bound : ℕ) (xs : List ℕ) : ℕ :=
  xs.foldr (fun i r => min (f (i+1)) r) bound

def cost : ℕ → Table
  | 0 => fun n k => (n-1) * n.choose k
  | d+1 => fun n k => if k = 0 ∨ n ≤ k then 0 else
      best (splitCost (cost d) n k) ((n-1)*n.choose k) (List.range (n-1))

def halves : ℕ → Table
  | 0 => fun n k => (n-1) * n.choose k
  | d+1 => fun n k => if k = 0 ∨ n ≤ k then 0 else
      splitCost (halves d) n k (n/2)

def bisect : Prop :=
  ∀ d : ℕ, ∀ k ≤ 2^d, cost (2^d) (2^d) k = halves d (2^d) k

-- Supporting lemmas

theorem option (f : ℕ → ℕ) (bound i : ℕ) (xs : List ℕ) (h : i ∈ xs) :
    best f bound xs ≤ f (i+1) := by
  induction xs with
  | nil => simp at h
  | cons j xs ih =>
    change min (f (j+1)) (best f bound xs) ≤ _
    rcases List.mem_cons.mp h with e|e
    · subst j; exact min_le_left _ _
    · exact (min_le_right _ _).trans (ih e)

theorem query (d n k i : ℕ) (hi : 0 < i) (hl : i < n) :
    cost (d+1) n k ≤ splitCost (cost d) n k i := by
  rw [cost]
  dsimp only
  split
  · exact Nat.zero_le _
  · have h := option (splitCost (cost d) n k) ((n-1)*n.choose k) (i-1)
      (List.range (n-1)) (List.mem_range.mpr (by omega))
    rwa [show i-1+1 = i by omega] at h

theorem known (d n : ℕ) : cost (d+1) n 0 = 0 ∧ cost (d+1) n n = 0 := by
  simp [cost]

theorem four : cost 4 4 2 = 14 ∧ halves 2 4 2 = 14 := by decide +kernel

end Bridges.Queries
end
