import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-306 · How many sign words fit in a line?. -/

noncomputable section
namespace Cumulants.Signs

def poly (j : ℕ) (p : ℝ) :=
  ((List.range j).map fun i =>
    (-p)^i * Nat.choose (2*j+i-1) (i+1) * Nat.choose (j-1) i).sum
def strict (n : ℕ) (p : ℝ) :=
  0 < p ∧ p < 1 ∧ ∀ j : ℕ, 2 ≤ j → j ≤ n → poly j p ≠ 0
def differs (n : ℕ) (p q : ℝ) :=
  ∃ j : ℕ, 2 ≤ j ∧ j ≤ n ∧ poly j p * poly j q < 0

def allCells : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    let count := 1 + n*(n-1)/2
    ∃ a : ℕ → ℝ, (∀ i < count, strict n (a i)) ∧
      (∀ i < count, ∀ k < i, differs n (a i) (a k)) ∧
      ∀ p : ℝ, strict n p → ∃ i < count, ¬ differs n p (a i)

-- Supporting lemmas
theorem two (p : ℝ) : poly 2 p = 3*(1-2*p) := by
  norm_num [poly, List.range_succ, Nat.choose]
  ring
theorem three (p : ℝ) : poly 3 p = 5*(1-6*p+7*p^2) := by
  norm_num [poly, List.range_succ, Nat.choose]
  ring
theorem four (p : ℝ) : poly 4 p = 7*(1-12*p+36*p^2-30*p^3) := by
  norm_num [poly, List.range_succ, Nat.choose]
  ring
theorem sample : 0 < poly 2 (25/64) ∧ poly 3 (25/64) < 0 ∧ 0 < poly 4 (25/64) := by
  rw [two, three, four]
  norm_num

end Cumulants.Signs
end
