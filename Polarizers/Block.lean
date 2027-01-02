import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-409 · A strip falls out. -/

noncomputable section
namespace Polarizers.Block

def pass (x : ℝ) : ℝ := Real.cos (Real.pi * x / 2) ^ 2
def legal (n : ℕ) (g : List ℝ) : Prop :=
  g.length = n ∧ (∀ x ∈ g, 0 ≤ x) ∧ g.sum = 1

def light (g : List ℝ) := (g.map pass).prod
def attack (g : List ℝ) (i k : ℕ) :=
  light (g.take i) * pass (((g.drop i).take k).sum) * light (g.drop (i+k))
def design (n k : ℕ) (a b : ℝ) :=
  (List.range n).map fun i => if i % k < n % k then a else b

def periodicDesign : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k < n → ∃ a b : ℝ, 0 ≤ b ∧ b ≤ a ∧
    legal n (design n k a b) ∧ ∀ g, legal n g → ∃ i : ℕ, i+k ≤ n ∧
      ∀ j : ℕ, j+k ≤ n → attack g i k ≤ attack (design n k a b) j k

-- Supporting lemmas
theorem straight : pass 0 = 1 := by simp [pass]
theorem crossed : pass 1 = 0 := by simp [pass]
theorem nonnegative (x : ℝ) : 0 ≤ pass x := sq_nonneg _
theorem pattern (a b : ℝ) : design 7 3 a b = [a,b,b,a,b,b,a] := by rfl
theorem firstShift (a b : ℝ) :
    attack [a,b,b,a,b,b,a] 0 3 = attack [a,b,b,a,b,b,a] 1 3 := by
  norm_num [attack, light, List.take, List.drop, List.prod_cons, List.sum_cons]
  simp only [add_comm, add_left_comm, add_assoc]
  ring

end Polarizers.Block
end
