import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-554 · One more sample point. -/

noncomputable section
namespace Fekete.Weave

-- k sites from 0 to m-1, listed in increasing order.
def choices : ℕ → ℕ → List (List ℕ)
  | 0, _ => [[]]
  | k+1, m => (List.range m).flatMap fun x => (choices k x).map fun v => v ++ [x]

def volume : List ℕ → ℕ
  | [] => 1
  | x::v => (v.map fun y => y-x).prod * volume v

def best (n k : ℕ) :=
  let W := choices k (n+1)
  W.filter fun v => W.all fun w => decide (volume w ≤ volume v)

def weaves (v w : List ℕ) : Prop :=
  ∀ i : ℕ, i < v.length → w[i]?.getD 0 ≤ v[i]?.getD 0 ∧
    v[i]?.getD 0 ≤ w[i+1]?.getD 0

def interlace : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k ≤ n →
    ∀ v ∈ best n k, ∀ w ∈ best n (k+1), weaves v w

-- Supporting lemmas
theorem left {v w : List ℕ} (h : weaves v w) (i : ℕ) (a : i < v.length) :
    w[i]?.getD 0 ≤ v[i]?.getD 0 := (h i a).1
theorem gap {v w : List ℕ} (h : weaves v w) (i : ℕ) (a : i+1 < v.length) :
    v[i]?.getD 0 ≤ w[i+1]?.getD 0 ∧ w[i+1]?.getD 0 ≤ v[i+1]?.getD 0 :=
  ⟨(h i (by omega)).2, (h (i+1) a).1⟩
theorem touch : weaves [0,1,3] [0,1,2,3] := by
  intro i hi
  have : i = 0 ∨ i = 1 ∨ i = 2 := by simp at hi; omega
  rcases this with rfl|rfl|rfl <;> decide
theorem small : best 3 3 = [[0,1,3],[0,2,3]] := by decide +kernel
theorem allFour : best 3 4 = [[0,1,2,3]] := by decide +kernel

end Fekete.Weave
end
