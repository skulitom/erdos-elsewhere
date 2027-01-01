import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Rev
import Mathlib.Data.Finset.Card

/-! EE-123 · One fixed bank. -/

noncomputable section
namespace Meanders.Spectrum

abbrev Drawing (q : ℕ) := Fin q → Fin q

def planar {q : ℕ} (a : Drawing q) : Prop :=
  (∀ i, a (a i) = i) ∧ (∀ i, a i ≠ i) ∧
    ∀ i j, i < j → j < a i → a i < a j → False

abbrev first {q : ℕ} (a b : Drawing q) (x : Fin q) : Prop :=
  ∀ t : Fin q, x ≤ (b ∘ a)^[t.val] x ∧ x ≤ a ((b ∘ a)^[t.val] x)

def loops {q : ℕ} (a b : Drawing q) : ℕ :=
  (Finset.univ.filter (first a b)).card

open scoped Classical

def count {q : ℕ} (a : Drawing q) (k : ℕ) :=
  (Finset.univ.filter (fun b : Drawing q => planar b ∧ loops a b = k)).card

def loopConcavity : Prop :=
  ∀ n : ℕ, ∀ a : Drawing (2*n), planar a → ∀ j : ℕ, 1 < j → j < n →
    count a (j-1) * count a (j+1) ≤ (count a j)^2

-- Supporting lemmas
theorem no_real_zero (x : ℝ) : 0 < 2+2*x+x^2 := by
  nlinarith [sq_nonneg (x+1)]

theorem normalize_fails : (2:ℕ)*1 ≤ 2^2 ∧ (2/2:ℕ)^2 < 2*1 := by decide

theorem zero_first {q : ℕ} (a b : Drawing (q+1)) : first a b 0 :=
  fun _ => ⟨Fin.zero_le _,Fin.zero_le _⟩

theorem has_loop {q : ℕ} (a b : Drawing (q+1)) : 0 < loops a b := by
  apply Finset.card_pos.mpr
  exact ⟨0,Finset.mem_filter.mpr ⟨Finset.mem_univ _,zero_first a b⟩⟩

end Meanders.Spectrum
end
