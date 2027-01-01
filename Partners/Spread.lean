import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-068 · The two extremes. -/

noncomputable section
namespace Partners.Spread

abbrev Board := ℕ → ℕ → ℕ
abbrev Choice := ℕ → ℕ

def perm (n : ℕ) (p : Choice) : Prop :=
  (∀ i < n, p i < n) ∧ (∀ j < n, ∃! i, i < n ∧ p i = j)

def latin (n : ℕ) (A : Board) : Prop :=
  (∀ i < n, perm n (A i)) ∧ (∀ j < n, perm n (fun i => A i j))

def stable (n : ℕ) (A : Board) (p : Choice) : Prop :=
  perm n p ∧ ∀ i < n, ∀ k < n,
    ¬(A i (p i) > A i (p k) ∧ A i (p k) > A k (p k))

def fullSpan : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n : ℕ, N < n ∧
    ∃ (A : Board) (p : Choice), latin n A ∧ stable n A p ∧
      ∃ i < n, ∃ k < n, (1-ε)*n + A k (p k) ≤ (A i (p i) : ℝ)

-- Supporting lemmas
theorem unique_at {n i j : ℕ} {p : Choice} (h : perm n p)
    (hi : i < n) (hj : j < n) (e : p i = p j) : i = j :=
  (h.2 (p j) (h.1 j hj)).unique ⟨hi,e⟩ ⟨hj,rfl⟩

theorem no_both {n i k : ℕ} {A : Board} {p : Choice} (hn : 1 < n)
    (ha : latin n A) (hs : stable n A p) (hi : i < n) (hk : k < n)
    (h0 : A k (p k) = 0) (ht : A i (p i) = n-1) : False := by
  have hj := hs.1.1 k hk
  have hx := (ha.1 i hi).1 (p k) hj
  have hne : i ≠ k := by intro e; subst k; omega
  have h1 : A i (p k) ≠ A i (p i) := by
    intro e
    exact hne (unique_at hs.1 hi hk (unique_at (ha.1 i hi) hj (hs.1.1 i hi) e).symm)
  have h2 : A i (p k) ≠ A k (p k) := by
    intro e
    exact hne (unique_at (ha.2 (p k) hj) hi hk e)
  exact hs.2 i hi k hk ⟨by omega, by omega⟩

theorem block_order {a b d s : ℕ} (hab : a < b) (hs : s < d) :
    d*a+s < d*b := by
  have h := Nat.mul_le_mul_left d hab
  rw [Nat.mul_succ] at h
  omega

end Partners.Spread
end
