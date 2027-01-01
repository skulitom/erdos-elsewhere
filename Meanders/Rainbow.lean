import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Rev
import Mathlib.Data.Finset.Card

/-! EE-121 · Nest every upper arch. -/

noncomputable section
namespace Meanders.Rainbow

abbrev Drawing (q : ℕ) := Fin q → Fin q

def planar {q : ℕ} (a : Drawing q) : Prop :=
  (∀ i, a (a i) = i) ∧ (∀ i, a i ≠ i) ∧
    ∀ i j, i < j → j < a i → a i < a j → False

abbrev first {q : ℕ} (a b : Drawing q) (x : Fin q) : Prop :=
  ∀ t : Fin q, x ≤ (b ∘ a)^[t.val] x ∧ x ≤ a ((b ∘ a)^[t.val] x)

def loops {q : ℕ} (a b : Drawing q) : ℕ :=
  (Finset.univ.filter (first a b)).card

open scoped Classical

def tailCount {q : ℕ} (a : Drawing q) (t : ℕ) :=
  (Finset.univ.filter (fun b : Drawing q => planar b ∧ loops a b ≤ t)).card

def rainbowTails : Prop :=
  ∀ n : ℕ, 0 < n → ∀ a : Drawing (2*n), planar a →
    ∀ t : ℕ, tailCount a t ≤ tailCount (Fin.rev : Drawing (2*n)) t

-- Supporting lemmas
theorem nested (n : ℕ) : planar (Fin.rev : Drawing (2*n)) := by
  refine ⟨Fin.rev_rev, ?_, ?_⟩
  · intro i h
    have hv := congrArg Fin.val h
    simp only [Fin.val_rev] at hv
    omega
  · intro i j hij _ h
    simp only [Fin.lt_def, Fin.val_rev] at *
    omega

theorem tail_mono {q : ℕ} (a : Drawing q) (s t : ℕ) (h : s ≤ t) :
    tailCount a s ≤ tailCount a t := by
  unfold tailCount
  apply Finset.card_le_card
  intro b hb
  simp only [Finset.mem_filter] at *
  exact ⟨hb.1,hb.2.1,hb.2.2.trans h⟩

theorem two_dots : loops (Fin.rev : Drawing 2) Fin.rev = 1 := by decide +kernel

end Meanders.Rainbow
end
