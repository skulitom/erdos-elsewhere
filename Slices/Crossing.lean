import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-319 · Which slice overtakes the other?. -/

noncomputable section
namespace Slices.Crossing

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

def crossingCount : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ a b, legal n a → legal n b → a.sum = b.sum →
    normSq a = normSq b → ¬ ∃ t : ℕ → ℕ, ∀ i < n,
      t i < t (i+1) ∧ gap a b (t i) * gap a b (t (i+1)) < 0

-- Supporting lemmas
def a := [1,5,6,8]
def b := [2,3,7,8]
theorem matching : a.sum = b.sum ∧ normSq a = normSq b := by decide +kernel
theorem early : gap a b 0 < 0 ∧ 0 < gap a b 3 := by decide +kernel
theorem tie : gap a b 8 = 0 := by decide +kernel
theorem late : gap a b 9 < 0 ∧ 0 < gap a b 14 := by decide +kernel
theorem scale : 268800 * gap a b 14 = 263 * den a * den b := by decide +kernel

end Slices.Crossing
end
