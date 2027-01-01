import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Rev
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range

/-! EE-122 · Rotations that make one loop. -/

noncomputable section
namespace Meanders.Rotations

abbrev Drawing (q : ℕ) := Fin q → Fin q

def planar {q : ℕ} (a : Drawing q) : Prop :=
  (∀ i, a (a i) = i) ∧ (∀ i, a i ≠ i) ∧
    ∀ i j, i < j → j < a i → a i < a j → False

abbrev first {q : ℕ} (a b : Drawing q) (x : Fin q) : Prop :=
  ∀ t : Fin q, x ≤ (b ∘ a)^[t.val] x ∧ x ≤ a ((b ∘ a)^[t.val] x)

def loops {q : ℕ} (a b : Drawing q) : ℕ :=
  (Finset.univ.filter (first a b)).card

def move {q : ℕ} (s : ℕ) (x : Fin q) : Fin q :=
  ⟨(x.val+s)%q, Nat.mod_lt _ (Nat.zero_lt_of_lt x.isLt)⟩

def turn {q : ℕ} (a : Drawing q) (s : ℕ) : Drawing q :=
  fun x => move s (a (move (q-s) x))

def failures {q : ℕ} (a : Drawing q) :=
  ((Finset.range q).filter fun s => 1 < loops a (turn a s)).card

def rotationDeficit : Prop :=
  ∃ C : ℕ, 0 < C ∧ ∀ n : ℕ, n % 2 = 1 → n % 3 = 0 →
    ∀ a : Drawing (2*n), planar a → n ≤ C * failures a

-- Supporting lemmas
theorem no_turn {q : ℕ} (a : Drawing q) : turn a 0 = a := by
  funext x
  have h : move (q-0) x = x := by
    apply Fin.ext
    simp [move,Nat.mod_eq_of_lt x.isLt]
  unfold turn
  rw [h]
  apply Fin.ext
  simp [move,Nat.mod_eq_of_lt (a x).isLt]

theorem half_turn_six :
    turn (Fin.rev : Drawing 6) 3 = Fin.rev := by
  funext x
  revert x
  decide +kernel

theorem nested_six : failures (Fin.rev : Drawing 6) = 2 := by decide +kernel

end Meanders.Rotations
end
