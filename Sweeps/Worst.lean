import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-145 · Mix from one end. -/

noncomputable section
namespace Sweeps.Worst

abbrev State := ℕ → ℝ

def avg (i : ℕ) (x : State) : State :=
  fun j => if j = i ∨ j = i+1 then (x i + x (i+1))/2 else x j

def run (x : State) (w : List ℕ) : State := w.foldl (fun y i => avg i y) x

def energy (n : ℕ) (x : State) := ∑ i ∈ Finset.range n, (x i)^2

def centered (n : ℕ) (x : State) := ∑ i ∈ Finset.range n, x i = 0

def sweep (n : ℕ) (w : List ℕ) := w.Perm (List.range (n-1))

def straightBest : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ w, sweep n w →
    ∀ x, centered n x → energy n x = 1 →
      ∃ y, centered n y ∧ energy n y = 1 ∧
        energy n (run x (List.range (n-1))) ≤ energy n (run y w)

-- Supporting lemmas
theorem mass (x : State) (i : ℕ) : avg i x i + avg i x (i+1) = x i + x (i+1) := by
  simp only [avg,or_true,true_or,if_true]
  ring

theorem loss (x : State) (i : ℕ) :
    x i ^ 2 + x (i+1)^2 - (avg i x i ^ 2 + avg i x (i+1)^2) =
      (x i - x (i+1))^2/2 := by
  simp only [avg, or_true, true_or, if_true]
  ring

theorem disjoint (x : State) (i j : ℕ) (h : i+1 < j) :
    avg i (avg j x) = avg j (avg i x) := by
  funext k
  unfold avg
  split_ifs <;> first | rfl | omega

end Sweeps.Worst
end
