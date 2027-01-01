import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-086 · Choose the next window. -/

noncomputable section
namespace Tiles.Adaptive

abbrev Cell (n : ℕ) := Fin n × Fin n
abbrev Cover (n : ℕ) := Cell n → Cell n

def adjacent {n : ℕ} (u v : Cell n) : Prop :=
  (u.1 = v.1 ∧ (u.2.val+1 = v.2.val ∨ v.2.val+1 = u.2.val)) ∨
  (u.2 = v.2 ∧ (u.1.val+1 = v.1.val ∨ v.1.val+1 = u.1.val))

def tiled {n : ℕ} (p : Cover n) : Prop :=
  ∀ u, p (p u) = u ∧ adjacent u (p u)

def horizontal {n : ℕ} (p : Cover n) (u : Cell n) := decide (u.1 = (p u).1)

inductive Plan (n : ℕ) where
  | finish (p : Cover n)
  | ask (u : Cell n) (yes no : Plan n)

def result {n : ℕ} (p : Cover n) : Plan n → Cover n
  | .finish q => q
  | .ask u yes no => if horizontal p u then result p yes else result p no

def depth {n : ℕ} : Plan n → ℕ
  | .finish _ => 0
  | .ask _ yes no => max (depth yes) (depth no) + 1

def nearInformation : Prop :=
  ∀ n : ℕ, 0 < n → ∀ s : List (Cover (2*n)), s.Nodup →
    (∀ p, p ∈ s ↔ tiled p) → ∀ b : ℕ, s.length ≤ 2^b →
    ∃ q : Plan (2*n), depth q ≤ b+n-1 ∧ ∀ p ∈ s, result p q = p

-- Supporting lemmas
def leaves {n : ℕ} : Plan n → List (Cover n)
  | .finish p => [p]
  | .ask _ yes no => leaves yes ++ leaves no

theorem leaf_output {n : ℕ} (p : Cover n) (q : Plan n) : result p q ∈ leaves q := by
  induction q with
  | finish v => simp [leaves, result]
  | ask u a b ih jh =>
    by_cases h : horizontal p u = true <;> simp [leaves, result, h, ih, jh]

theorem leaf_count {n : ℕ} (q : Plan n) : (leaves q).length ≤ 2^depth q := by
  induction q with
  | finish v => simp [leaves, depth]
  | ask u a b ih jh =>
    simp only [leaves, List.length_append, depth, pow_succ]
    have ha := Nat.pow_le_pow_right (by decide : 0 < 2) (le_max_left (depth a) (depth b))
    have hb := Nat.pow_le_pow_right (by decide : 0 < 2) (le_max_right (depth a) (depth b))
    omega

theorem square_six : (2:ℕ)^12 < 6728 ∧ 6728 ≤ (2:ℕ)^13 := by decide

theorem rectangle : (2:ℕ)^8 < 281 ∧ 281 ≤ (2:ℕ)^9 := by decide

end Tiles.Adaptive
end
