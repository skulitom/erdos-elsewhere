import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-317 · The thickest integer cut. -/

noncomputable section
namespace Slices.Wide

abbrev Normal := List ℕ
def legal (n : ℕ) (a : Normal) : Prop :=
  a.length = n ∧ a.Pairwise (· < ·) ∧ ∀ x ∈ a, 1 ≤ x ∧ x ≤ 2*n
def normSq (a : Normal) := (a.map fun x => x^2).sum
-- Apply the inclusion-exclusion differences to a truncated power.
def delta (r : ℕ) : Normal → ℕ → ℤ
  | [], s => (s : ℤ)^r
  | x::xs, s => delta r xs s - delta r xs (s - 2*x)
def num (a : Normal) (t : ℕ) :=
  (normSq a : ℤ) * delta (a.length-1) a (a.sum - t)^2
def den (a : Normal) : ℤ :=
  let r := a.length-1
  ((2:ℤ)^r * Nat.factorial r * (a.foldl Nat.mul 1 : ℕ))^2
def gap (a b : Normal) (t : ℕ) := num a t * den b - num b t * den a

def top (n : ℕ) := (List.range n).map fun i => n+1+i

def topBlock : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∀ a, legal n a → gap (top n) a 0 ≥ 0

-- Supporting lemmas
theorem three : 0 < gap [1,5,6] (top 3) 0 := by decide +kernel
theorem four : 0 < gap [1,2,7,8] (top 4) 0 := by decide +kernel
theorem five : 0 < gap (top 5) [1,2,3,9,10] 0 := by decide +kernel
theorem high : 22394880 * num (top 5) 0 = 39835499 * den (top 5) := by decide +kernel

end Slices.Wide
end
