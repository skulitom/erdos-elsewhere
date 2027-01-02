import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-466 · Does the best discount bend down?. -/

noncomputable section
namespace Bundles.Shape

abbrev Row := ℕ → ℝ
def seg (f : Row) (n : ℕ) : ℝ :=
  ((List.range n).map fun j => f (j+1)).sum
def income (n : ℕ) (p w : Row) := seg (fun j => p j * w j) n

-- Offers are increasing in total and decreasing per unit, both weakly.
def admissible (n : ℕ) (p w : Row) :=
  p 0 = 0 ∧ p 1 = 1 ∧
  (∀ i : ℕ, 1 ≤ i → i < n →
    p i ≤ p (i+1) ∧ (i:ℝ) * p (i+1) ≤ ((i:ℝ)+1) * p i) ∧
  ∀ i : ℕ, 1 ≤ i → i ≤ n → 0 ≤ w i ∧
    p i * seg (fun j => if i ≤ j then w j else 0) n ≤ 1 ∧
    p i * seg (fun j => (j:ℝ) * w j) i ≤ i

def bends (n : ℕ) (p : Row) := ∀ i : ℕ, 1 ≤ i → i < n →
  p (i+1) + p (i-1) ≤ 2*p i
def concaveChoice : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ p w, admissible n p w ∧ bends n p ∧
    ∀ a b, admissible n a b → income n a b ≤ income n p w

-- Supporting lemmas
theorem unitRate (x y : ℝ) (h : y ≤ 2*x) : y/2 ≤ x := by linarith
theorem allowed : 1 ≤ (3:ℝ)/2 ∧ 2*(3/2:ℝ) ≤ 3*1 := by norm_num
theorem rising : ¬ ((3:ℝ)/2 + 1 ≤ 2*1) := by norm_num
theorem thirdRate (x y z : ℝ) (h : y ≤ 2*x) (k : z+x ≤ 2*y) :
    2*z ≤ 3*y := by linarith

end Bundles.Shape
end
