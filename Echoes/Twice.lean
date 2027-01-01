import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-106 · Use each distance at most twice. -/

noncomputable section
namespace Echoes.Twice

abbrev Ruler := List ℕ

def valid (s : Ruler) : Prop :=
  s.Pairwise (· < ·) ∧ s.head? = some 0

def readings : Ruler → List ℕ
  | [] => []
  | x :: xs => (xs.map fun y => y-x) ++ readings xs

def same (s t : Ruler) : Prop := (readings s).Perm (readings t)

def flip (s : Ruler) := s.reverse.map fun i => s.getLast?.getD 0 - i

def sparse (s : Ruler) : Prop :=
  ∀ d ∈ readings s, (readings s).count d ≤ 2

def arbitrarilyMany : Prop :=
  ∀ k : ℕ, ∃ s t : Ruler, valid s ∧ valid t ∧ k ≤ s.length ∧
    s.length = t.length ∧ s ≠ t ∧ flip s ≠ t ∧ same s t ∧ sparse s

-- Supporting lemmas
def a : Ruler := [0,1,4,5,11,16,18,24,26]
def b : Ruler := [0,1,6,7,11,14,22,24,26]

theorem different : a ≠ b ∧ flip a ≠ b := by decide +kernel
theorem matching : same a b := by unfold same; decide +kernel
theorem bounded : sparse a := by unfold sparse; decide +kernel

theorem reading_count (s : Ruler) :
    2 * (readings s).length + s.length = s.length^2 := by
  induction s with
  | nil => rfl
  | cons x xs ih =>
    rw [readings, List.length_append, List.length_map, List.length_cons]
    nlinarith

end Echoes.Twice
end
