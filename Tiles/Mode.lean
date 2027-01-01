import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-087 · The most common score. -/

noncomputable section
namespace Tiles.Mode

abbrev Cell (n : ℕ) := Fin n × Fin n
abbrev Cover (n : ℕ) := Cell n → Cell n

def adjacent {n : ℕ} (u v : Cell n) : Prop :=
  (u.1 = v.1 ∧ (u.2.val+1 = v.2.val ∨ v.2.val+1 = u.2.val)) ∨
  (u.2 = v.2 ∧ (u.1.val+1 = v.1.val ∨ v.1.val+1 = u.1.val))

def tiled {n : ℕ} (p : Cover n) : Prop :=
  ∀ u, p (p u) = u ∧ adjacent u (p u)

def horizontal {n : ℕ} (p : Cover n) (u : Cell n) := decide (u.1 = (p u).1)

abbrev Place := ℕ × ℕ

def inside {n : ℕ} (a : Place) (u : Cell n) : Prop :=
  a.1 ≤ u.1.val ∧ u.1.val ≤ a.1+1 ∧ a.2 ≤ u.2.val ∧ u.2.val ≤ a.2+1

def flippable {n : ℕ} (p : Cover n) (a : Place) : Prop :=
  a.1+1 < n ∧ a.2+1 < n ∧ ∀ u, inside a u → inside a (p u)

open scoped Classical

def blocks (n : ℕ) : List Place :=
  (List.range (n-1)).flatMap fun i => (List.range (n-1)).map fun j => (i,j)

def score {n : ℕ} (p : Cover n) :=
  ((blocks n).filter fun a => decide (flippable p a)).length

def countAt {n : ℕ} (s : List (Cover n)) (k : ℕ) :=
  (s.filter fun p => score p == k).length

def flipMode : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ s : List (Cover (2*n)), s.Nodup →
    (∀ p, p ∈ s ↔ tiled p) → ∀ k : ℕ, k ≠ n^2 → countAt s k < countAt s (n^2)

-- Supporting lemmas
theorem row_total (w : ℕ) (s : List ℕ) :
    (s.flatMap fun i => (List.range w).map fun j => (i,j)).length = s.length*w := by
  induction s with
  | nil => simp
  | cons a s ih => simp [ih, Nat.succ_mul, Nat.add_comm]

theorem board_total (n : ℕ) : (blocks n).length = (n-1)^2 := by
  rw [blocks, row_total, List.length_range, pow_two]

theorem score_le {n : ℕ} (p : Cover n) : score p ≤ (n-1)^2 := by
  rw [← board_total]
  exact List.length_filter_le _ _

theorem count_le {n : ℕ} (s : List (Cover n)) (k : ℕ) : countAt s k ≤ s.length :=
  List.length_filter_le _ _

end Tiles.Mode
end
