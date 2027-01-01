import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! EE-080 · Write a word with turning points. -/

noncomputable section
namespace Turning.Script

abbrev RootsAt := ℕ → ℝ

def ordered (n : ℕ) (x : RootsAt) : Prop :=
  ∀ i j : ℕ, i < j → j < n → x i < x j

def force (n : ℕ) (x : RootsAt) (t : ℝ) : ℝ :=
  ((List.range n).map fun i => 1/(t-x i)).sum

def mid (x : RootsAt) (i : ℕ) := (x i + x (i+1))/2

def bias (n : ℕ) (x : RootsAt) (i : ℕ) := force n x (mid x i)

def writeWord : Prop :=
  ∀ m : ℕ, 2 ≤ m → let n := 2*m+1
    ∀ w : ℕ → Bool, w 0 = false → w (n-2) = true →
      ∃ a : ℕ → ℕ, let x : RootsAt := fun j => a j
        ordered n x ∧ a (n-1) ≤ n^3 ∧
        ∀ i < n-1, if w i then 0 < bias n x i else bias n x i < 0

-- Supporting lemmas
theorem cancellation (a b : ℝ) :
    1 / ((a+b)/2-a) + 1 / ((a+b)/2-b) = 0 := by
  rw [show (a+b)/2-b = -((a+b)/2-a) by ring, div_neg]
  ring

def five : RootsAt
  | 0 => 0
  | 1 => 1
  | 2 => 5
  | 3 => 9
  | _ => 10

theorem turn_right : bias 5 five 1 = 1/42 := by
  norm_num [bias, force, mid, five, show List.range 5 = [0,1,2,3,4] by decide]

theorem turn_left : bias 5 five 2 = -(1/42) := by
  norm_num [bias, force, mid, five, show List.range 5 = [0,1,2,3,4] by decide]

end Turning.Script
end
