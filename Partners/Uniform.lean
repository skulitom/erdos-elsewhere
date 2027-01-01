import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-070 · Equal chances. -/

noncomputable section
namespace Partners.Uniform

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

def freq (n : ℕ) (A : Board) (i j : ℕ) : ℕ :=
  ((assignments n A).filter fun p => asMap p i == j).length

def cut (n : ℕ) (A : Board) (t : ℕ) : Prop :=
  ∀ p : Choice, stable n A p →
    (∀ i < n, A i (p i) ≤ t) ∨ (∀ i < n, t < A i (p i))

def commonCut : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ A : Board, latin n A →
    (∀ i < n, ∀ j < n, freq n A i j = freq n A 0 0) →
    ∃ t : ℕ, t+1 < n ∧ cut n A t

-- Supporting lemmas
theorem neighbors {n t : ℕ} {A : Board} {p : Choice} (hp : perm n p)
    (h : ∀ i < n, A i (p i) = t ∨ A i (p i) = t+1) : stable n A p := by
  refine ⟨hp, ?_⟩
  intro i hi k hk hb
  have e := h i hi
  have f := h k hk
  omega

theorem no_cut {n t i k : ℕ} {A : Board} {p : Choice} (hs : stable n A p)
    (hi : i < n) (hk : k < n) (a : A i (p i) ≤ t) (b : t < A k (p k)) :
    ¬ cut n A t := by
  intro hc
  exact (hc p hs).elim (fun h => (not_lt_of_ge (h k hk)) b)
    (fun h => (not_lt_of_ge a) (h i hi))

theorem freq_le (n i j : ℕ) (A : Board) :
    freq n A i j ≤ (assignments n A).length :=
  List.length_filter_le _ _

end Partners.Uniform
end
