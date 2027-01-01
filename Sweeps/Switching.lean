import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-146 · Change direction every round. -/

noncomputable section
namespace Sweeps.Switching

abbrev State := ℕ → ℝ

def avg (i : ℕ) (x : State) : State :=
  fun j => if j = i ∨ j = i+1 then (x i + x (i+1))/2 else x j

def run (x : State) (w : List ℕ) : State := w.foldl (fun y i => avg i y) x

def energy (n : ℕ) (x : State) := ∑ i ∈ Finset.range n, (x i)^2

def centered (n : ℕ) (x : State) := ∑ i ∈ Finset.range n, x i = 0

def sweep (n : ℕ) (w : List ℕ) := w.Perm (List.range (n-1))

def switchingBound : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ rounds : List (List ℕ), (∀ w ∈ rounds, sweep n w) →
    ∃ x, centered n x ∧ 0 < energy n x ∧
      Real.cos (Real.pi / n) ^ (4*rounds.length) * energy n x ≤
        energy n (run x rounds.flatten)

-- Supporting lemmas
theorem join (x : State) (u v : List ℕ) : run x (u ++ v) = run (run x u) v := by
  simp [run,List.foldl_append]

def mode : State := fun i => if i = 0 then 1 else if i = 1 then 0 else -1/2

theorem zero_sum : centered 4 mode := by
  norm_num [centered,mode,Finset.sum_range_succ]

theorem half (i : ℕ) (hi : i < 4) : run mode [0,1,2] i = mode i/2 := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> norm_num [run,List.foldl,avg,mode]

end Sweeps.Switching
end
