import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-432 · Which tree fails first?. -/

noncomputable section
namespace Powers.Level

abbrev Parents := ℕ → ℕ
def up (p : Parents) : ℕ → ℕ → List ℕ
  | 0, i => [i]
  | fuel+1, i => if i = 0 then [0] else i :: up p fuel (p i)
def diff (s t : List ℕ) := (s.filter fun i => !t.contains i).length
def dist (n : ℕ) (p : Parents) (i j : ℕ) :=
  diff (up p n i) (up p n j) + diff (up p n j) (up p n i)
def admissible (n : ℕ) (p : Parents) (q : ℝ) : Prop :=
  ∀ x : ℕ → ℝ, ((List.range n).map x).sum = 0 →
  ((List.range n).map fun i => ((List.range n).map fun j =>
    x i * x j * (dist n p i j : ℝ)^q).sum).sum ≤ 0
def power (n : ℕ) (p : Parents) :=
  sSup {q : ℝ | 1 ≤ q ∧ q ≤ 2 ∧ admissible n p q}

def candidate (i : ℕ) := (i-2)/2
def bounded (n : ℕ) (p : Parents) : Prop :=
  (∀ i, 0 < i → i < n → p i < i) ∧
  ∀ i, i < n →
    ((List.range n).filter (fun j => 0 < j ∧ p j = i)).length +
      (if i = 0 then 0 else 1) ≤ 3
def breadthFirst : Prop :=
  ∀ n : ℕ, 4 ≤ n → bounded n candidate ∧
    ∀ p, bounded n p → power n candidate ≤ power n p

-- Supporting lemmas
theorem earlier (i : ℕ) (h : 0 < i) : candidate i < i := by unfold candidate; omega
theorem first (i : ℕ) : candidate i = 0 ↔ i ≤ 3 := by unfold candidate; omega
theorem later (i j : ℕ) (h : 0 < i) :
    candidate j = i ↔ j = 2*i+2 ∨ j = 2*i+3 := by unfold candidate; omega
theorem nearby : dist 10 candidate 4 5 = 2 := by decide +kernel
theorem far : dist 10 candidate 4 9 = 4 := by decide +kernel

end Powers.Level
end
