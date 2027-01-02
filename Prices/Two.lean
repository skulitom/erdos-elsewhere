import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-569 · What are two prices worth? -/

noncomputable section
namespace Prices.Two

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

def withinHalf : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    (∃ P, partition n 1 P ∧ P.length ≤ 2 ∧ 41*n*n ≤ 200*surplus n P + 100*n) ∧
    (∀ P, partition n 1 P → P.length ≤ 2 → 200*surplus n P ≤ 41*n*n + 100*n)

-- Supporting lemmas
theorem tie : price 4 [1,2,3,4] = 2 := by decide +kernel
theorem first : price 9 [1,2,3,4,6,9] = 3 := by decide +kernel
theorem second : price 9 [5,7,8] = 5 := by decide +kernel
theorem exampleGain : surplus 9 [[1,2,3,4,6,9],[5,7,8]] = 15 := by decide +kernel
theorem obstruction : 200*715*3 + 200*60 < 3*41*60*60 := by decide
theorem envelope (z : ℝ) :
    z - z^2/2 - ((1-z)^2 + (2*z-1)^2) =
    41/200 - (7/10)*(z-7/10) - (11/2)*(z-7/10)^2 := by ring

end Prices.Two
end
