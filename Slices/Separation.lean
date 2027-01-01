import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-320 · Can one volume reveal the normal?. -/

noncomputable section
namespace Slices.Separation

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

def primitive (a : Normal) := a.foldl Nat.gcd 0 = 1

def separation : Prop :=
  ∃ C : ℤ, 1 < C ∧ ∀ n : ℕ, 3 ≤ n → ∀ a b, legal n a → legal n b →
    primitive a → primitive b → a ≠ b →
    den a * den b ≤ C^n * |gap a b 0|

-- Supporting lemmas
def a := [1,4,5,6]
def b := [1,5,6,7]
theorem reduced : primitive a ∧ primitive b := by
  unfold primitive
  decide +kernel
theorem first : 21600 * num a 0 = 36517 * den a := by decide +kernel
theorem second : 2116800 * num b 0 = 3578677 * den b := by decide +kernel
theorem close : 2116800 * gap b a 0 = 11 * den a * den b := by decide +kernel
theorem rescale : gap [1,2,3,4] [2,4,6,8] 0 = 0 := by decide +kernel

end Slices.Separation
end
