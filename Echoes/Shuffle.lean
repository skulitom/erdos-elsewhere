import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-108 · Scramble the gaps. -/

noncomputable section
namespace Echoes.Shuffle

abbrev Ruler := List ℕ

def valid (s : Ruler) : Prop :=
  s.Pairwise (· < ·) ∧ s.head? = some 0

def readings : Ruler → List ℕ
  | [] => []
  | x :: xs => (xs.map fun y => y-x) ++ readings xs

def same (s t : Ruler) : Prop := (readings s).Perm (readings t)

def flip (s : Ruler) := s.reverse.map fun i => s.getLast?.getD 0 - i

def points (g : Ruler) := g.scanl (· + ·) 0

def digits (r : ℕ) := (List.range r).map (· + 1)

def unboundedShuffles : Prop :=
  ∀ k : ℕ, ∃ r ≥ k, ∃ g h : Ruler, g.Perm (digits r) ∧ h.Perm (digits r) ∧
    g ≠ h ∧ g.reverse ≠ h ∧ same (points g) (points h)

-- Supporting lemmas
def x : Ruler := [5,6,2,3,7,1,4,8]
def y : Ruler := [5,7,1,4,6,2,3,8]

theorem distinct : x ≠ y ∧ x.reverse ≠ y := by decide +kernel
theorem both_orders : x.Perm (digits 8) ∧ y.Perm (digits 8) := by decide +kernel
theorem matching : same (points x) (points y) := by unfold same; decide +kernel

theorem adding_one (g : Ruler) : (g.map (· + 1)).sum = g.sum + g.length := by
  induction g with
  | nil => rfl
  | cons a g ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    omega

end Echoes.Shuffle
end
