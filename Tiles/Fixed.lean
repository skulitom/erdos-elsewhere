import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-085 · Where to look. -/

noncomputable section
namespace Tiles.Fixed

abbrev Cell (n : ℕ) := Fin n × Fin n
abbrev Cover (n : ℕ) := Cell n → Cell n

def adjacent {n : ℕ} (u v : Cell n) : Prop :=
  (u.1 = v.1 ∧ (u.2.val+1 = v.2.val ∨ v.2.val+1 = u.2.val)) ∨
  (u.2 = v.2 ∧ (u.1.val+1 = v.1.val ∨ v.1.val+1 = u.1.val))

def tiled {n : ℕ} (p : Cover n) : Prop :=
  ∀ u, p (p u) = u ∧ adjacent u (p u)

def horizontal {n : ℕ} (p : Cover n) (u : Cell n) := decide (u.1 = (p u).1)

def separates {n : ℕ} (s : List (Cell n)) : Prop :=
  ∀ p q : Cover n, tiled p → tiled q →
    (∀ u ∈ s, horizontal p u = horizontal q u) → p = q

def fixedLower : Prop :=
  ∀ n : ℕ, 0 < n → ∀ s : List (Cell (2*n)), s.Nodup → separates s →
    2*n^2-1 ≤ s.length

-- Supporting lemmas
theorem partners_agree {n : ℕ} {p : Cover n} (h : tiled p) (u : Cell n) :
    horizontal p (p u) = horizontal p u := by
  simp [horizontal, (h u).1, eq_comm]

theorem no_fixed {n : ℕ} {p : Cover n} (h : tiled p) (u : Cell n) : p u ≠ u := by
  intro e
  have a := (h u).2
  rw [e] at a
  rcases a with ⟨_,h₁⟩ | ⟨_,h₁⟩ <;> omega

theorem larger {n : ℕ} {s t : List (Cell n)} (h : separates s)
    (hsub : ∀ u ∈ s, u ∈ t) : separates t := by
  intro p q hp hq he
  exact h p q hp hq (fun u hu => he u (hsub u hu))

theorem pairs_in_band (n : ℕ) (h : 0 < n) :
    n * (2*n-1) + n = 2*n^2 := by
  have e : 2*n-1+1 = 2*n := by omega
  calc
    _ = n*(2*n-1+1) := by rw [Nat.mul_add, Nat.mul_one]
    _ = _ := by rw [e]; ring

end Tiles.Fixed
end
