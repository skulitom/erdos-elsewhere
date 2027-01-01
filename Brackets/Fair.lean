import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Logic.Function.Iterate

/-! EE-149 · Nearly level players. -/

noncomputable section
namespace Brackets.Fair

abbrev Rule := ℕ → ℕ → Bool
abbrev Seed := List ℕ

def tournament (n : ℕ) (t : Rule) : Prop :=
  ∀ i < n, ∀ j < n, i ≠ j → t j i = !(t i j)

def draw (d : ℕ) (w : Seed) : Prop := w.Perm (List.range (2^d))

def roundOf (t : Rule) : Seed → Seed
  | a::b::w => (if t a b then a else b) :: roundOf t w
  | w => w

def champion (t : Rule) (d : ℕ) (w : Seed) := ((roundOf t)^[d] w).headD 0

def wins (n : ℕ) (t : Rule) (i : ℕ) :=
  ((List.range n).filter fun j => i != j && t i j).length

def evenField (n : ℕ) (t : Rule) : Prop :=
  tournament n t ∧ ∀ i < n, wins n t i = n/2 ∨ wins n t i + 1 = n/2

def orders (d : ℕ) := (List.range (2^d)).permutations'

def victories (d : ℕ) (t : Rule) (i : ℕ) :=
  ((orders d).filter fun w => champion t d w == i).length

def relativeFairness : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ D : ℕ, ∀ d ≥ D, ∀ t : Rule, evenField (2^d) t →
    ∀ i < 2^d, |(2:ℝ)^d * victories d t i - (orders d).length| ≤ ε * (orders d).length

-- Supporting lemmas
theorem opposite (n : ℕ) (t : Rule) (h : tournament n t) (i j : ℕ)
    (hi : i < n) (hj : j < n) (hne : i ≠ j) :
    roundOf t [i,j] = roundOf t [j,i] := by
  have := h i hi j hj hne
  cases e : t i j <;> simp [roundOf,this,e]

theorem four_draws : (orders 2).length = 24 := by decide +kernel

def sample : Rule := fun i j => if i = 3 ∧ j = 0 then true else
  if i = 0 ∧ j = 3 then false else decide (i < j)

theorem degrees : (List.range 4).map (wins 4 sample) = [2,2,1,1] := by decide +kernel

theorem titles : (List.range 4).map (victories 2 sample) = [16,8,0,0] := by decide +kernel

end Brackets.Fair
end
