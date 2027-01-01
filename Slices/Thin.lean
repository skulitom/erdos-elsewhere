import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-318 · A single gap for the thinnest cut. -/

noncomputable section
namespace Slices.Thin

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

def ends (n k : ℕ) : Normal :=
  ((List.range (n-k)).map fun i => i+1) ++
    ((List.range k).map fun i => 2*n-k+1+i)

def twoEnds : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ k : ℕ, 1 ≤ k ∧ k ≤ n ∧
    ∀ a, legal n a → gap a (ends n k) 0 ≥ 0

-- Supporting lemmas
theorem split : ends 5 1 = [1,2,3,4,10] := by decide +kernel
theorem squared : normSq (ends 5 1) = 130 := by decide +kernel
theorem graphVolume : 10*num (ends 5 1) 0 = 13*den (ends 5 1) := by decide +kernel
theorem comparison : 0 < gap (ends 5 2) (ends 5 1) 0 := by decide +kernel

end Slices.Thin
end
