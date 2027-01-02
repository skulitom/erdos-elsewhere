import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-571 · When do two tied prices force the exact number of copies? -/

noncomputable section
namespace Prices.Even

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

def attainable (n r : ℕ) :=
  ∃ P, partition n r P ∧ surplus n P = r*(n*n/4)

def exactEven : Prop :=
  ∀ m : ℕ, 1 ≤ m → attainable (2*m) (m*(m+1)/2) ∧
    ∀ r : ℕ, 1 ≤ r → attainable (2*m) r → m*(m+1) ≤ 2*r

-- Supporting lemmas
theorem tie (m : ℕ) : m*(2*m+1-m) = (m+1)*(2*m+1-(m+1)) := by
  rw [show 2*m+1-m=m+1 by omega, show 2*m+1-(m+1)=m by omega, Nat.mul_comm]
theorem ceiling (m : ℕ) : (2*m)*(2*m)/4 = m*m := by
  rw [show 2*m*(2*m) = m*m*4 by ring, Nat.mul_div_cancel _ (by decide)]
theorem sizeBound (s r : ℕ) (h : 2*(s-r) ≤ s) : s ≤ 2*r := by omega
theorem doubleMarket : market 2 2 = [1,1,2,2] := by decide
theorem exampleGain : surplus 4 [[1,1,1,2,3,3],[2,2,3,4,4,4]] = 12 := by decide +kernel
theorem firstPrice : price 4 [1,1,1,2,3,3] = 1 := by decide +kernel

end Prices.Even
end
