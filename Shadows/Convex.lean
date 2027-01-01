import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! EE-029 · Two paper cutouts. -/

noncomputable section
namespace Shadows.Convex

abbrev Image (n : ℕ) := Fin n → Fin n → Bool

def light {n : ℕ} (X : Image n) (i j : Fin n) : ℕ := if X i j then 1 else 0

def beam {n : ℕ} (X : Image n) (f : Fin n → Fin n → ℕ) (t : ℕ) :=
  ∑ i : Fin n, ∑ j : Fin n, if f i j = t then light X i j else 0

abbrev agree {n : ℕ} (X Y : Image n) : Prop :=
  (∀ i : Fin n, (∑ j, light X i j) = ∑ j, light Y i j) ∧
  (∀ j : Fin n, (∑ i, light X i j) = ∑ i, light Y i j) ∧
  (∀ t : Fin (2*n), beam X (fun i j => i.val+j.val) t.val =
    beam Y (fun i j => i.val+j.val) t.val) ∧
  (∀ t : Fin (2*n), beam X (fun i j => i.val+n-j.val) t.val =
    beam Y (fun i j => i.val+n-j.val) t.val)

abbrev bands {n : ℕ} (X : Image n) : Prop :=
  (∀ i, ∃ j, X i j = true) ∧
    ∀ i a b c, a ≤ b → b ≤ c → X i a = true → X i c = true → X i b = true

abbrev cutout {n : ℕ} (X : Image n) : Prop :=
  bands X ∧ bands (fun i j => X j i) ∧
    ∀ i k : Fin n, k.val = i.val+1 → ∃ j, X i j = true ∧ X k j = true

def delta {n : ℕ} (X Y : Image n) := ∑ i, ∑ j, if X i j = Y i j then 0 else (1 : ℕ)

def half : Prop :=
  ∃ n : ℕ, ∃ X Y : Image n, cutout X ∧ cutout Y ∧ agree X Y ∧ n^2 < 2*delta X Y

-- Supporting lemmas

def left : Image 4 := fun i j =>
  decide ((i.val = 0 ∧ j.val = 2) ∨ (i.val = 1 ∧ j.val < 3) ∨
    (i.val = 2 ∧ 0 < j.val) ∨ (i.val = 3 ∧ j.val = 1))

def right : Image 4 := fun i j => left i j.rev

set_option maxHeartbeats 4000000 in
theorem example_four : cutout left ∧ cutout right ∧ agree left right ∧
    delta left right = 8 := by
  unfold cutout bands agree
  repeat' apply And.intro
  all_goals decide +kernel

def area {n : ℕ} (X : Image n) := ∑ i, ∑ j, light X i j

theorem common {n : ℕ} (X Y : Image n) :
    delta X Y + 2 * area (fun i j => X i j && Y i j) = area X + area Y := by
  unfold delta area
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  simp only [light]
  have h (a b : Bool) : (if a = b then 0 else 1) + 2*(if (a && b) then 1 else 0) =
      (if a then 1 else 0) + (if b then 1 else 0) := by cases a <;> cases b <;> decide
  exact h _ _

theorem even_change {n : ℕ} {X Y : Image n} (h : agree X Y) :
    ∃ k, delta X Y = 2*k := by
  have same : area X = area Y := Finset.sum_congr rfl fun i _ => h.1 i
  have h' := common X Y
  exact ⟨area X - area (fun i j => X i j && Y i j), by omega⟩

end Shadows.Convex
end
