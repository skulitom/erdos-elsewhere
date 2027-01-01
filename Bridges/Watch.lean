import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pi

/-! EE-033 · A calendar for the peak. -/

noncomputable section
namespace Bridges.Watch

open Finset

def height {n : ℕ} (w : Fin (2*n) → Bool) (t : ℕ) : ℤ :=
  ∑ i : Fin (2*n), if i.val < t then (if w i then (1:ℤ) else -1) else 0

def failures (n : ℕ) (S : Finset ℕ) : Finset (Fin (2*n) → Bool) := by
  classical
  exact univ.filter fun w => height w (2*n) = 0 ∧
    ∀ i < 2*n, (∀ j < 2*n, height w j ≤ height w i) → i ∈ S

def marks (n k b : ℕ) := (range k).image (fun i => 2*(i*n/k)+b)

def calendar (n m : ℕ) := marks n (m/2) 0 ∪ marks n (m-m/2) 1

def evenly : Prop :=
  ∀ n ≥ 1, ∀ m ≤ 2*n, ∀ S ⊆ range (2*n), S.card = m →
    (failures n (calendar n m)).card ≤ (failures n S).card

-- Supporting lemmas

theorem monotone {S T : Finset ℕ} (h : S ⊆ T) (n : ℕ) :
    failures n S ⊆ failures n T := by
  intro w hw
  simp only [failures, mem_filter] at hw ⊢
  exact ⟨hw.1, hw.2.1, fun i hi hm => h (hw.2.2 i hi hm)⟩

theorem separation {i j k n : ℕ} (hk : k ≤ n) (h : i < j) (hj : j < k) :
    i*n/k < j*n/k := by
  have hp : 0 < k := by omega
  apply (Nat.div_lt_iff_lt_mul hp).mpr
  have u := Nat.lt_mul_div_succ (j*n) hp
  have v := Nat.mul_le_mul_right n (show i+1 ≤ j by omega)
  rw [Nat.succ_mul] at v
  nlinarith

theorem mark_count (n k b : ℕ) (hk : k ≤ n) : (marks n k b).card = k := by
  unfold marks
  rw [card_image_of_injOn, card_range]
  intro i hi j hj eq
  simp only [mem_coe, mem_range] at hi hj
  dsimp at eq
  rcases lt_trichotomy i j with h|h|h
  · have := separation hk h hj; omega
  · exact h
  · have := separation hk h hi; omega

theorem valid {n k b : ℕ} (hk : k ≤ n) (hb : b ≤ 1) : marks n k b ⊆ range (2*n) := by
  intro x hx
  obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
  rw [mem_range] at hi ⊢
  have h : i*n/k < n := (Nat.div_lt_iff_lt_mul (by omega : 0 < k)).mpr (by
    rw [mul_comm n k]
    exact Nat.mul_lt_mul_of_pos_right hi (by omega))
  omega

end Bridges.Watch
end
