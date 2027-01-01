import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-148 · Take the smaller drop. -/

noncomputable section
namespace Sweeps.Greedy

abbrev State := ℕ → ℝ

def avg (i : ℕ) (x : State) : State :=
  fun j => if j = i ∨ j = i+1 then (x i + x (i+1))/2 else x j

def run (x : State) (w : List ℕ) : State := w.foldl (fun y i => avg i y) x

def start : State := fun j => if j = 0 then 1 else 0

def center (w : List ℕ) := ∑ j ∈ Finset.range (w.length+1), (j:ℝ) * run start w j

def gap (x : State) (i : ℕ) := x i - x (i+1)

def greedy : State → List ℕ → Prop
  | _, [] => True
  | x, i::w => (∀ j, gap x j ≤ gap x i) ∧ greedy (avg i x) w

def persistentLoss : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧ ∀ N : ℕ, ∃ w : List ℕ, N ≤ w.length ∧ 0 < center w ∧
    ∀ v : List ℕ, v.length = w.length → greedy start v →
      center v ≤ (1-ε) * center w

-- Supporting lemmas
def early := run start [0,1,2]

theorem near_gain : gap early 0 / 2 = 1/8 := by
  norm_num [gap,early,run,List.foldl,avg,start]

theorem far_gain : gap early 3 / 2 = 1/16 := by
  norm_num [gap,early,run,List.foldl,avg,start]

theorem fourth_choice (w : List ℕ) : ¬ greedy start (0::1::2::3::w) := by
  intro h
  have hs : gap early 0 ≤ gap early 3 := h.2.2.2.1 0
  linarith [near_gain,far_gain]

end Sweeps.Greedy
end
