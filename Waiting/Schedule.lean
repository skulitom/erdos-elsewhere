import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-321 · Can observation beat the quietest first?. -/

noncomputable section
namespace Waiting.Schedule

inductive Plan
  | done
  | use (x : ℕ) (up down : Plan)

def valid : Plan → List ℕ → Prop
  | .done, a => a = []
  | .use x u d, a => x ∈ a ∧ valid u (a.erase x) ∧ valid d (a.erase x)

def fixedOrder : List ℕ → Plan
  | [] => .done
  | x::xs => .use x (fixedOrder xs) (fixedOrder xs)

def charge : Plan → ℕ → ℕ → ℕ
  | .done, _, acc => acc
  | .use x u d, w, acc =>
    charge u (w+x) (acc+(w+x)) + charge d (w-x) (acc+(w-x))

def quietFirst : Prop :=
  ∀ a : List ℕ, a.Pairwise (· ≤ ·) → (∀ x ∈ a, 0 < x) →
    ∀ p : Plan, valid p a → charge (fixedOrder a) 0 0 ≤ charge p 0 0

-- Supporting lemmas
theorem validFixed (a : List ℕ) : valid (fixedOrder a) a := by
  induction a with
  | nil => rfl
  | cons x xs ih => simp [fixedOrder, valid, ih]
theorem rising : charge (fixedOrder [1,2,3,4]) 0 0 = 114 := by decide +kernel
theorem swap : charge (fixedOrder [2,1,3,4]) 0 0 = 121 := by decide +kernel
theorem falling : charge (fixedOrder [4,3,2,1]) 0 0 = 178 := by decide +kernel

end Waiting.Schedule
end
