import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-069 · Where to put the marks. -/

noncomputable section
namespace Partners.Veto

abbrev Board := ℕ → ℕ → ℕ
abbrev Choice := ℕ → ℕ

def perm (n : ℕ) (p : Choice) : Prop :=
  (∀ i < n, p i < n) ∧ (∀ j < n, ∃! i, i < n ∧ p i = j)

def latin (n : ℕ) (A : Board) : Prop :=
  (∀ i < n, perm n (A i)) ∧ (∀ j < n, perm n (fun i => A i j))

def stable (n : ℕ) (A : Board) (p : Choice) : Prop :=
  perm n p ∧ ∀ i < n, ∀ k < n,
    ¬(A i (p i) > A i (p k) ∧ A i (p k) > A k (p k))

def loadAt (n : ℕ) (p : Choice) (i : ℕ) :=
  ((List.range n).filter fun t => p t == i).length

def meets (n : ℕ) (A : Board) (r c : Choice) : Prop :=
  ∀ p : Choice, stable n A p → ∃ t < n, p (r t) = c t

def threeMarks : Prop :=
  ∀ n : ℕ, 0 < n → ∀ A : Board, latin n A →
    ∃ r c : Choice, (∀ t < n, r t < n ∧ c t < n ∧ A (r t) (c t) = t) ∧
      meets n A r c ∧ (∀ i < n, loadAt n r i ≤ 3 ∧ loadAt n c i ≤ 3)

-- Supporting lemmas
theorem one_color {n a : ℕ} {A : Board} {p : Choice}
    (hp : perm n p) (h : ∀ i < n, A i (p i) = a) : stable n A p := by
  refine ⟨hp, ?_⟩
  intro i hi k hk hb
  have e := h i hi
  have f := h k hk
  omega

theorem color_disjoint {n a b : ℕ} {A : Board} {p q : Choice}
    (hp : ∀ i < n, A i (p i) = a) (hq : ∀ i < n, A i (q i) = b)
    (hne : a ≠ b) (i : ℕ) (hi : i < n) : p i ≠ q i := by
  intro h
  exact hne ((hp i hi).symm.trans ((congrArg (A i) h).trans (hq i hi)))

theorem mark_required {n a : ℕ} {A : Board} {r c p : Choice}
    (hm : meets n A r c) (hr : ∀ t < n, r t < n)
    (hp : perm n p) (ha : ∀ i < n, A i (p i) = a) :
    ∃ t < n, A (r t) (c t) = a := by
  obtain ⟨t,ht,h⟩ := hm p (one_color hp ha)
  exact ⟨t,ht,h ▸ ha (r t) (hr t ht)⟩

end Partners.Veto
end
