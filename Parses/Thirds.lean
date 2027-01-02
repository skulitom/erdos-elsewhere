import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fin.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-548 · The seven-residue test. -/

noncomputable section
namespace Parses.Thirds

abbrev Color := Fin 3
def next (c : Color) : Color := c + 1
def weight (c : Color) : ℕ := if c = 0 then 1 else if c = 1 then 4 else 2
def mass (w : List Color) := (w.map weight).sum

inductive Reads : Color → List Color → Prop where
  | leaf (c : Color) : Reads c [c]
  | node (c : Color) {v w : List Color} :
      Reads (next c) v → Reads (next c) w → Reads c (v++w)

def words : ℕ → List (List Color)
  | 0 => [[]]
  | n+1 => (words n).flatMap fun w => [0 :: w, 1 :: w, 2 :: w]

open Classical in
def misses (n : ℕ) :=
  ((words n).filter fun w => decide (mass w % 7 = 1 ∧ ¬ Reads 0 w)).length

def exponential : Prop :=
  ∃ r : ℝ, 0 < r ∧ r < 3 ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n → (misses n : ℝ) ≤ r^n

-- Supporting lemmas
theorem invariant : ∀ c : Color, (weight (next c) + weight (next c)) % 7 =
    weight c % 7 := by decide
theorem add (v w : List Color) : mass (v++w) = mass v + mass w := by simp [mass, List.sum_append]
theorem check {c : Color} {v : List Color} (h : Reads c v) :
    mass v % 7 = weight c % 7 := by
  induction h with
  | leaf c => simp [mass]
  | node c a b i j =>
    rw [add, Nat.add_mod, i, j, ← Nat.add_mod, invariant]
theorem root {v : List Color} (h : Reads 0 v) : mass v % 7 = 1 := check h
theorem exampleTree : Reads 0 [1,2,2] := by
  exact Reads.node 0 (v := [1]) (w := [2,2]) (Reads.leaf _)
    (Reads.node 1 (v := [2]) (w := [2]) (Reads.leaf _) (Reads.leaf _))

end Parses.Thirds
end
