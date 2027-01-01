import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-355 · The penalty for integer nodes. -/

noncomputable section
namespace Nodes.Loss

def legal (n d : ℕ) (v : List ℕ) : Prop :=
  v.length = d+1 ∧ v.Pairwise (· < ·) ∧ ∀ x ∈ v, x ≤ n
def row (v : List ℕ) (x : ℕ) : ℕ :=
  (v.map fun y => if x = y then 1 else x-y+(y-x)).foldl (· * ·) 1
-- Scale by n! which is divisible by each row product on a legal grid.
def mass (n : ℕ) (v : List ℕ) :=
  (v.map fun x => n.factorial / row v x).sum
def optimal (n d : ℕ) (v : List ℕ) : Prop :=
  legal n d v ∧ ∀ w, legal n d w → mass n v ≤ mass n w

def roundingBound : Prop :=
  ∀ n d : ℕ, 1 ≤ d → d^2 ≤ n → ∃ v, legal n d v ∧
    6*n^2 * n^d * mass n v ≤ (6*n^2 + d^3) * 2^(2*d-1) * n.factorial

-- Supporting lemmas
theorem quadratic : mass 8 [0,4,8] * 8^2 = 2^3 * Nat.factorial 8 := by decide +kernel
theorem cubic : mass 12 [0,3,9,12] * 12^3 = 2^5 * Nat.factorial 12 := by decide +kernel
theorem exampleCost : mass 17 [0,2,8,14,17] * 630 = Nat.factorial 17 := by decide +kernel
theorem exampleBound : 6*17^2 * 17^4 * mass 17 [0,2,8,14,17] ≤
    (6*17^2 + 4^3) * 2^7 * Nat.factorial 17 := by decide +kernel

end Nodes.Loss
end
