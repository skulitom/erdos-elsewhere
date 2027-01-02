import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-468 · Two copies of the same lottery. -/

noncomputable section
namespace Bundles.Twins

def payment (p q x y : ℕ) :=
  if q ≤ min x y ∧ p+q ≤ x+y then p+q else if p ≤ max x y then p else 0
def revenue (v : List ℕ) (f : ℕ → ℕ → ℕ) :=
  (v.map fun x => (v.map (f x)).sum).sum
def separate (t x y : ℕ) := (if t ≤ x then t else 0) + (if t ≤ y then t else 0)
def both (t x y : ℕ) := if t ≤ x+y then t else 0
def twinBound : Prop :=
  ∀ v : List ℕ, v ≠ [] → ∀ p q : ℕ, q ≤ p → ∃ t : ℕ,
    (revenue v (payment p q) : ℝ) ≤ (2-3/(3+Real.log 2)) *
      (max (revenue v (separate t)) (revenue v (both t)) : ℕ)
def sample : List ℕ := [0,2,2,3,4,4,4]

-- Supporting lemmas
theorem walkAway : payment 4 2 2 3 = 0 := by decide
theorem takeBoth : payment 4 2 2 4 = 6 := by decide
theorem takeOne : payment 4 2 0 4 = 4 := by decide
theorem menu : revenue sample (payment 4 2) = 192 := by decide +kernel
theorem units : revenue sample (separate 2) = 168 := by decide +kernel
theorem pair : revenue sample (both 6) = 168 := by decide +kernel

end Bundles.Twins
end
