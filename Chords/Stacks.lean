import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-036 · Two stacks. -/

noncomputable section
namespace Chords.Stacks

abbrev Chord := ℕ × ℕ

def cross (a b : Chord) : Bool := decide
  ((a.1 < b.1 ∧ b.1 < a.2 ∧ a.2 < b.2) ∨
   (b.1 < a.1 ∧ a.1 < b.2 ∧ b.2 < a.2))

abbrev perfect (n : ℕ) (M : List Chord) : Prop :=
  M.length = n ∧ M.all (fun a => decide (a.1 < a.2 ∧ a.2 < 2*n)) = true ∧
    (M.flatMap fun a => [a.1, a.2]).Nodup

def span (n : ℕ) (a : Chord) := min (a.2-a.1) (2*n-(a.2-a.1))

abbrev admissible (n : ℕ) (M : List Chord) : Prop :=
  perfect n M ∧ M.all (fun a => M.all fun b => M.all fun c =>
    !(cross a b && cross b c && cross c a)) = true

def score (n : ℕ) (M : List Chord) : ℕ := (M.map fun a => span n a ^ 2).sum

def layout (n a : ℕ) : List Chord :=
  ((List.range a).map fun i => (i, n+a-1-i)) ++
  ((List.range (n-a)).map fun j => (a+j, 2*n-1-j))

def twoStacks : Prop :=
  ∀ n : ℕ, ∀ M : List Chord, admissible n M →
    ∃ a ≤ n, admissible n (layout n a) ∧ score n M ≤ score n (layout n a)

-- Supporting lemmas
theorem span_le (n : ℕ) (a : Chord) : span n a ≤ n := by
  unfold span
  omega

theorem total_bound (n : ℕ) (M : List Chord) : score n M ≤ M.length * n^2 := by
  induction M with
  | nil => simp [score]
  | cons a M ih =>
    change span n a ^ 2 + score n M ≤ (M.length + 1) * n^2
    rw [Nat.add_mul, Nat.one_mul, Nat.add_comm (M.length * n^2)]
    exact Nat.add_le_add (Nat.pow_le_pow_left (span_le n a) 2) ih

theorem unbalanced_legal : admissible 4 (layout 4 1) := by decide +kernel

theorem unbalanced_gain :
    score 4 (layout 4 1) = 40 ∧ score 4 (layout 4 2) = 36 := by decide +kernel

end Chords.Stacks
end
