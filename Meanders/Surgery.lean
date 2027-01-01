import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Rev
import Mathlib.Data.Finset.Card

/-! EE-124 · The price of keeping one loop. -/

noncomputable section
namespace Meanders.Surgery

abbrev Drawing (q : ℕ) := Fin q → Fin q

def planar {q : ℕ} (a : Drawing q) : Prop :=
  (∀ i, a (a i) = i) ∧ (∀ i, a i ≠ i) ∧
    ∀ i j, i < j → j < a i → a i < a j → False

abbrev first {q : ℕ} (a b : Drawing q) (x : Fin q) : Prop :=
  ∀ t : Fin q, x ≤ (b ∘ a)^[t.val] x ∧ x ≤ a ((b ∘ a)^[t.val] x)

def loops {q : ℕ} (a b : Drawing q) : ℕ :=
  (Finset.univ.filter (first a b)).card

def flip {q : ℕ} (b c : Drawing q) : Prop :=
  (Finset.univ.filter (fun i => b i ≠ c i)).card = 4

def walk {q : ℕ} (a : Drawing q) : ℕ → Drawing q → Drawing q → Prop
  | 0, b, c => b = c
  | d+1, b, c => b = c ∨ ∃ u v, planar u ∧ planar v ∧ flip b u ∧ flip u v ∧
      loops a v = 1 ∧ walk a d v c

def shortSurgery : Prop :=
  ∀ n : ℕ, ∀ a b c : Drawing (2*n), planar a → planar b → planar c →
    loops a b = 1 → loops a c = 1 → walk a (n - loops b c) b c

-- Supporting lemmas
theorem flip_symm {q : ℕ} (b c : Drawing q) (h : flip b c) : flip c b := by
  unfold flip at *
  simpa only [ne_comm] using h

theorem stay {q : ℕ} (a b : Drawing q) (d : ℕ) : walk a d b b := by
  cases d with
  | zero => rfl
  | succ d => exact Or.inl rfl

theorem direct {q : ℕ} (a b c u : Drawing q) (d : ℕ)
    (hu : planar u) (hc : planar c) (f : flip b u) (g : flip u c) (h : loops a c = 1) :
    walk a (d+1) b c :=
  Or.inr ⟨u,c,hu,hc,f,g,h,stay a c d⟩

end Meanders.Surgery
end
