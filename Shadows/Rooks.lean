import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Sym.Card
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Lattice.Fold

/-! EE-028 · Rooks behind glass. -/

noncomputable section
namespace Shadows.Rooks

open Finset

abbrev Board (n : ℕ) := Equiv.Perm (Fin n)
abbrev Scan (n : ℕ) := Sym (Fin (2*n)) n × Sym (Fin (2*n)) n

def bag {n : ℕ} (f : Fin n → Fin (2*n)) : Sym (Fin (2*n)) n :=
  Sym.mk (List.ofFn f) (by simp)

def record {n : ℕ} (p : Board n) : Scan n :=
  (bag fun i => ⟨i.val + (p i).val, by omega⟩,
   bag fun i => ⟨i.val + n - (p i).val, by omega⟩)

def multiplicity {n : ℕ} (s : Scan n) := (univ.filter fun p => record p = s).card

def peak (n : ℕ) := (univ : Finset (Scan n)).sup multiplicity

def rate : Prop :=
  ∃ r : ℝ, 0 < r ∧ ∀ ε : ℝ, 0 < ε → ε < r → ∃ N : ℕ, ∀ n ≥ N,
    (r-ε)^n ≤ (peak n : ℝ) / n.factorial ∧
    (peak n : ℝ) / n.factorial ≤ (r+ε)^n

def frequent : Prop := ∃ N : ℕ, ∀ n ≥ N, n.factorial ≤ 16^n * peak n

-- Supporting lemmas

theorem records (n : ℕ) : Fintype.card (Scan n) = ((2*n+n-1).choose n)^2 := by
  rw [Fintype.card_prod, Sym.card_sym_eq_choose, Fintype.card_fin, sq]

theorem counting (n : ℕ) : n.factorial ≤ ((2*n+n-1).choose n)^2 * peak n := by
  have h : (univ : Finset (Board n)).toSet.MapsTo record (univ : Finset (Scan n)) :=
    fun _ _ => mem_univ _
  calc
    _ = (univ : Finset (Board n)).card := by
      rw [card_univ, Fintype.card_perm, Fintype.card_fin]
    _ = ∑ s : Scan n, multiplicity s := card_eq_sum_card_fiberwise h
    _ ≤ ∑ _s : Scan n, peak n := sum_le_sum fun _ hs => le_sup (f := multiplicity) hs
    _ = _ := by rw [sum_const, card_univ, records, smul_eq_mul]

theorem exponential (n : ℕ) : n.factorial ≤ 64^n * peak n := by
  apply (counting n).trans
  apply Nat.mul_le_mul_right
  by_cases hn : n = 0
  · subst n; decide
  have h : (2*n+n-1).choose n ≤ 2^(3*n) :=
    (Nat.choose_le_two_pow _ _ (by omega)).le.trans (Nat.pow_le_pow_right (by decide) (by omega))
  apply (Nat.pow_le_pow_left h 2).trans
  rw [← pow_mul, show 3*n*2 = 6*n by omega, pow_mul]
  exact le_rfl

theorem cap (n : ℕ) : peak n ≤ n.factorial := by
  apply Finset.sup_le
  intro s _
  simpa [Board, Fintype.card_perm] using card_le_univ (univ.filter fun p => record p = s)

theorem second_moment (i j : ℤ) : (i+j)^2 + (i-j)^2 = 2*(i^2+j^2) := by ring

end Shadows.Rooks
end
