import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-141 · Too much length in the long gaps. -/

noncomputable section
namespace Drops.Excess

abbrev Gaps := List ℝ

def partition (w : Gaps) (n : ℕ) : Prop :=
  w.length = n ∧ w.sum = 1 ∧ ∀ x ∈ w, 0 < x

def cut (u v : Gaps) : Prop :=
  ∃ l r : Gaps, ∃ x y : ℝ, 0 < x ∧ 0 < y ∧
    u = l ++ (x+y) :: r ∧ v = l ++ x :: y :: r

def nested (w : ℕ → Gaps) : Prop :=
  ∀ n : ℕ, 1 ≤ n → partition (w n) n ∧ cut (w n) (w (n+1))

def excess (w : Gaps) (t : ℝ) := (w.map fun x => max (x-t) 0).sum

def deficit (w : Gaps) (t : ℝ) := (w.map fun x => max (t-x) 0).sum

def thresholdExcess : Prop :=
  ∀ w, nested w → ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, 1 ≤ n ∧
    1 - (1 + Real.log (Real.log 2)) / Real.log 2 - ε ≤ excess (w n) (1 / n)

-- Supporting lemmas
theorem survives (x a b : ℝ) : a-b ≤ max (a-x) 0 + max (x-b) 0 := by
  linarith [le_max_left (a-x) (0:ℝ),le_max_left (x-b) (0:ℝ)]

theorem balance (w : Gaps) (t : ℝ) :
    excess w t - deficit w t = w.sum - w.length * t := by
  induction w with
  | nil => simp [excess,deficit]
  | cons x w ih =>
    simp only [excess,deficit,List.map_cons,List.sum_cons,List.length_cons,
      Nat.cast_add,Nat.cast_one] at *
    rcases le_total x t with h | h
    · rw [max_eq_right (by linarith : x-t ≤ 0),max_eq_left (by linarith : 0 ≤ t-x)]
      linarith
    · rw [max_eq_left (by linarith : 0 ≤ x-t),max_eq_right (by linarith : t-x ≤ 0)]
      linarith

theorem at_mean (w : Gaps) (t : ℝ) (h : w.sum = w.length * t) :
    excess w t = deficit w t := by linarith [balance w t]

end Drops.Excess
end
