import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Log

/-! EE-572 · Is a logarithmic factor enough in odd markets? -/

noncomputable section
namespace Prices.Odd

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

def logarithmic : Prop :=
  ∃ C : ℕ, ∀ m : ℕ, 2 ≤ m → ∃ r : ℕ,
    1 ≤ r ∧ r ≤ C*m*(Nat.log 2 m + 1) ∧ attainable (2*m-1) r

-- Supporting lemmas
theorem adjacent (r m : ℕ) (h : 1 ≤ m) :
    r*m*m = r*(m+1)*(m-1) + r := by
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [show 1+a-1=a by omega]
  ring
theorem jump (p r R N : ℝ)
    (b : R ≤ p*N) (c : 2*p*N ≤ 4*p^2*r + R) : R ≤ 4*p^2*r := by
  linarith
theorem residue (m k t : ℕ) (a : k ≤ m) (b : (m+1)*t ≤ m*k)
    (c : 1 ≤ k) : m+1-k ≤ m*k-(m+1)*t := by
  have h : t < k := by nlinarith
  have e := Nat.mul_le_mul_left (m+1) h
  rw [Nat.mul_succ, Nat.add_mul m 1 k, Nat.one_mul] at e
  omega
theorem oddExample : surplus 3 [[1,1,2,3],[2,3]] = 4 := by decide +kernel
theorem logStep : Nat.log 2 (2^3) = 3 := Nat.log_pow (by decide) _

end Prices.Odd
end
