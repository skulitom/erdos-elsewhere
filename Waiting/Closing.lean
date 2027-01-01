import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-322 · What is the value of seeing one delay?. -/

noncomputable section
namespace Waiting.Closing

inductive Plan
  | done
  | use (x : ℕ) (up down : Plan)

def valid : Plan → List ℕ → Prop
  | .done, a => a = []
  | .use x u d, a => x ∈ a ∧ valid u (a.erase x) ∧ valid d (a.erase x)

def fixedOrder : List ℕ → Plan
  | [] => .done
  | x::xs => .use x (fixedOrder xs) (fixedOrder xs)

def closing : Plan → ℕ → ℕ
  | .done, w => w
  | .use x u d, w => closing u (w+x) + closing d (w-x)
def jobs (n : ℕ) := (List.range n).map (· + 1)

def linearSaving : Prop :=
  ∃ C N : ℕ, 0 < C ∧ ∀ n ≥ N, ∃ p : Plan, valid p (jobs n) ∧
    ∀ a : List ℕ, a.Perm (jobs n) →
      C * closing p 0 + n*2^n ≤ C * closing (fixedOrder a) 0

-- Supporting lemmas
def policy := Plan.use 5 (fixedOrder [1,2,3,4,6]) (fixedOrder [4,1,2,3,6])
theorem validFixed (a : List ℕ) : valid (fixedOrder a) a := by
  induction a with
  | nil => rfl
  | cons x xs ih => simp [fixedOrder, valid, ih]
theorem usedOnce : valid policy (jobs 6) := by
  simp [valid, policy, jobs, fixedOrder, List.range_succ]
theorem adaptive : closing policy 0 = 368 := by decide +kernel
theorem fixed : closing (fixedOrder [5,3,1,2,4,6]) 0 = 369 := by decide +kernel
theorem saving : closing policy 0 + 1 = closing (fixedOrder [5,3,1,2,4,6]) 0 := by
  rw [adaptive, fixed]

end Waiting.Closing
end
