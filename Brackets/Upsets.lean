import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Logic.Function.Iterate

/-! EE-150 · Enough upsets for everyone. -/

noncomputable section
namespace Brackets.Upsets

abbrev Rule := ℕ → ℕ → Bool
abbrev Seed := List ℕ

def tournament (n : ℕ) (t : Rule) : Prop :=
  ∀ i < n, ∀ j < n, i ≠ j → t j i = !(t i j)

def draw (d : ℕ) (w : Seed) : Prop := w.Perm (List.range (2^d))

def roundOf (t : Rule) : Seed → Seed
  | a::b::w => (if t a b then a else b) :: roundOf t w
  | w => w

def champion (t : Rule) (d : ℕ) (w : Seed) := ((roundOf t)^[d] w).headD 0

def reversals (n : ℕ) (t : Rule) :=
  ((List.range n).map fun i =>
    ((List.range i).filter fun j => t i j).length).sum

def everyone (d : ℕ) (t : Rule) : Prop :=
  ∀ i < 2^d, ∃ w, draw d w ∧ champion t d w = i

def nearTriangle : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ D : ℕ, ∀ d ≥ D, ∃ t, tournament (2^d) t ∧ everyone d t ∧
    (reversals (2^d) t : ℝ) ≤ (1/2+ε)*d^2

-- Supporting lemmas
def trial : Rule := fun i j =>
  if max i j ≥ 5 + min i j then decide (j < i) else decide (i < j)

def seeds : List Seed :=
  [[0,1,2,3,4,5,6,7], [0,2,5,6,1,3,4,7],
   [0,1,5,6,2,3,4,7], [0,1,2,7,3,4,5,6],
   [0,3,1,6,2,7,4,5], [0,1,3,4,2,7,5,6],
   [0,2,3,4,1,5,6,7], [0,3,1,7,2,4,5,6]]

theorem six : reversals 8 trial = 6 := by decide +kernel
theorem legal : ∀ w ∈ seeds, draw 3 w := by unfold draw; decide +kernel
theorem winners : seeds.map (champion trial 3) = List.range 8 := by decide +kernel

theorem all_eight : everyone 3 trial := by
  intro i hi
  have h : i ∈ seeds.map (champion trial 3) := by
    rw [winners,List.mem_range]
    exact hi
  obtain ⟨w,hw,he⟩ := List.mem_map.mp h
  exact ⟨w,legal w hw,he⟩

end Brackets.Upsets
end
