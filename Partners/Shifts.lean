import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Sqrt

/-! EE-071 · A random order of shifts. -/

noncomputable section
namespace Partners.Shifts

abbrev Board := ℕ → ℕ → ℕ
abbrev Choice := ℕ → ℕ

def perm (n : ℕ) (p : Choice) : Prop :=
  (∀ i < n, p i < n) ∧ (∀ j < n, ∃! i, i < n ∧ p i = j)

def latin (n : ℕ) (A : Board) : Prop :=
  (∀ i < n, perm n (A i)) ∧ (∀ j < n, perm n (fun i => A i j))

def stable (n : ℕ) (A : Board) (p : Choice) : Prop :=
  perm n p ∧ ∀ i < n, ∀ k < n,
    ¬(A i (p i) > A i (p k) ∧ A i (p k) > A k (p k))

open scoped Classical

def asMap (p : List ℕ) : Choice := fun i => (p[i]?).getD 0

def assignments (n : ℕ) (A : Board) : List (List ℕ) :=
  (List.range n).permutations.filter fun p => decide (stable n A (asMap p))

def cyclic (n : ℕ) (w : List ℕ) : Board :=
  fun i j => w.idxOf ((j+n-i)%n)

def orders (n : ℕ) := (List.range n).permutations

def total (n : ℕ) :=
  ((orders n).map fun w => (assignments n (cyclic n w)).length).sum

def rootLoss : Prop :=
  ∃ d : ℕ, 0 < d ∧ ∃ K : ℕ, ∀ k ≥ K,
    let n := 2^k
    2^(Nat.sqrt (n*k)/d) * total n ≤ 2^n * (orders n).length

-- Supporting lemmas
theorem orbit_zero (n : ℕ) (w : List ℕ) (j : ℕ) :
    cyclic n w 0 j = w.idxOf (j%n) := by simp [cyclic]

theorem diagonal (n : ℕ) (w : List ℕ) (i : ℕ) :
    cyclic n w i i = w.idxOf 0 := by simp [cyclic, Nat.add_comm]

theorem double_count (r : ℕ) : 2 * (2^r)^2 = (2:ℕ)^(2*r+1) := by
  rw [mul_comm 2 r, pow_succ (2:ℕ) (r*2), pow_mul, mul_comm]

theorem prefix_exponent {n t : ℕ} (h : 1 ≤ t) :
    (t-1)*n+n = t*n := by
  rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel h]

end Partners.Shifts
end
