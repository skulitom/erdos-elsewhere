import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-467 · A gap of one coin. -/

noncomputable section
namespace Bundles.Excess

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

def base (n : ℕ) := seg (fun i => 1-Real.sqrt ((i:ℝ)/(i+1:ℝ))) n
def maximumAt (n : ℕ) (r : ℝ) :=
  (∃ p w, admissible n p w ∧ r = income n p w) ∧
  ∀ p w, admissible n p w → income n p w ≤ r
def limitExcess : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    ∃ r, maximumAt n r ∧ |r-base n-c| ≤ ε

-- Supporting lemmas
theorem split (p q x y : ℝ) : p*x+q*y = p*(x+y)+(q-p)*y := by ring
theorem neighboring (a b s : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : s^2 = a*b) :
    (1-a)+(1-b) ≤ 2*(1-s) := by
  apply le_of_not_gt
  intro h'
  nlinarith [sq_nonneg (a-b), mul_pos (show 0 < 2*s-(a+b) by linarith)
    (show 0 < 2*s+(a+b) by linarith)]
theorem telescopes (a b c : ℝ) : a-b+(b-c) = a-c := by ring
theorem edge (a b : ℝ) : a*(b-a) ≤ b*(b-a) := by nlinarith [sq_nonneg (b-a)]

end Bundles.Excess
end
