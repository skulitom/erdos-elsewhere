import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-353 · One new sample location. -/

noncomputable section
namespace Nodes.Drift

def legal (n d : ℕ) (v : List ℕ) : Prop :=
  v.length = d+1 ∧ v.Pairwise (· < ·) ∧ ∀ x ∈ v, x ≤ n
def row (v : List ℕ) (x : ℕ) : ℕ :=
  (v.map fun y => if x = y then 1 else x-y+(y-x)).foldl (· * ·) 1
-- Scale by n! which is divisible by each row product on a legal grid.
def mass (n : ℕ) (v : List ℕ) :=
  (v.map fun x => n.factorial / row v x).sum
def optimal (n d : ℕ) (v : List ℕ) : Prop :=
  legal n d v ∧ ∀ w, legal n d w → mass n v ≤ mass n w

def drift : Prop :=
  ∀ n d : ℕ, 1 ≤ d → d ≤ n → ∀ v w, optimal n d v → optimal (n+1) d w →
    ∀ i ≤ d, v.getD i 0 ≤ w.getD i 0 ∧ w.getD i 0 ≤ v.getD i 0 + 1

-- Supporting lemmas
theorem oldGrid : mass 16 [0,2,8,14,16] * 504 = Nat.factorial 16 := by decide +kernel
theorem nextGrid : mass 17 [0,2,8,14,17] * 630 = Nat.factorial 17 := by decide +kernel
theorem tied : mass 17 [0,3,9,15,17] = mass 17 [0,2,8,14,17] := by decide +kernel
theorem lastGrid : mass 18 [0,3,9,15,18] * 810 = Nat.factorial 18 := by decide +kernel

end Nodes.Drift
end
