import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-138 · Charge the square of the cut. -/

noncomputable section
namespace Mosaics.Aspect

inductive Tree where
  | tile
  | stacked (a b : Tree)
  | beside (a b : Tree)

open Tree

def count : Tree → ℕ
  | tile => 1
  | stacked a b | beside a b => count a + count b

def part (x : ℝ) (a b : Tree) : ℝ := x * count a / (count a + (count b : ℝ))

def cost : Tree → ℝ → ℝ → ℝ
  | tile, _, _ => 0
  | stacked a b, x, y => x^2 + cost a x (part y a b) + cost b x (part y b a)
  | beside a b, x, y => y^2 + cost a (part x a b) y + cost b (part x b a) y

def squaredLaw : Prop :=
  ∃ C : ℝ, ∀ d : ℕ,
    (∀ a, count a = 2^d → (d:ℝ)/Real.sqrt 2 - C ≤ cost a 1 1) ∧
    ∃ a, count a = 2^d ∧ cost a 1 1 ≤ (d:ℝ)/Real.sqrt 2 + C

-- Supporting lemmas
theorem nonnegative (a : Tree) (x y : ℝ) : 0 ≤ cost a x y := by
  induction a generalizing x y with
  | tile => exact le_rfl
  | stacked a b ha hb | beside a b ha hb =>
    simp only [cost]
    exact add_nonneg (add_nonneg (sq_nonneg _) (ha _ _)) (hb _ _)

def four := stacked (beside tile tile) (beside tile tile)

theorem quarters : count four = 4 := by decide
theorem two_levels : cost four 1 1 = 3/2 := by
  norm_num [four,cost,part,count]

end Mosaics.Aspect
end
