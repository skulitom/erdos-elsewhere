import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-570 · What is lost when buyers are indivisible? -/

noncomputable section
namespace Prices.Loss

abbrev Group := List ℕ

def market (n r : ℕ) : Group :=
  (List.range n).flatMap fun i => List.replicate r (i+1)

def revenue (v : Group) (p : ℕ) :=
  p * (v.filter fun x => decide (p ≤ x)).length

def price (n : ℕ) (v : Group) :=
  (List.range n).foldl (fun p i =>
    if revenue v p < revenue v (i+1) then i+1 else p) 1

def gain (n : ℕ) (v : Group) := (v.map fun x => x - price n v).sum

def surplus (n : ℕ) (P : List Group) := (P.map (gain n)).sum

def partition (n r : ℕ) (P : List Group) :=
  P.flatten.Perm (market n r) ∧ ∀ v ∈ P, v ≠ []

def linearGap : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 1 ≤ n →
    ∃ P, partition n 1 P ∧ n*n/4 ≤ surplus n P + C*n

-- Supporting lemmas
theorem split (n : ℕ) (P Q : List Group) :
    surplus n (P ++ Q) = surplus n P + surplus n Q := by simp [surplus]
theorem first : surplus 9 [[1,2],[3,4,6,8],[5,7,9]] = 16 := by decide +kernel
theorem second : surplus 10 [[1,2],[3,4,7],[5,6,8,9,10]] = 19 := by decide +kernel
theorem third : surplus 11 [[1,2],[3,4,8],[5,6,7,9,10,11]] = 25 := by decide +kernel
theorem gapDrop : 11*11/4 - 25 < 10*10/4 - 19 := by decide
theorem demand (p k : ℕ) (h : (p+1)*k ≤ p*(k+1)) : k ≤ p := by
  nlinarith

end Prices.Loss
end
