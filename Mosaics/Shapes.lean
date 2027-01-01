import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card

/-! EE-137 · How many shapes fit?. -/

noncomputable section
namespace Mosaics.Shapes

inductive Tree where
  | tile
  | stacked (a b : Tree)
  | beside (a b : Tree)

open Tree

def count : Tree → ℕ
  | tile => 1
  | stacked a b | beside a b => count a + count b

def part (x : ℝ) (a b : Tree) : ℝ := x * count a / (count a + (count b : ℝ))

def shapes : Tree → ℝ → ℝ → List (ℝ × ℝ)
  | tile, x, y => [(x,y)]
  | stacked a b, x, y => shapes a x (part y a b) ++ shapes b x (part y b a)
  | beside a b, x, y => shapes a (part x a b) y ++ shapes b (part x b a) y

def acceptable (a : Tree) : Prop :=
  ∀ p ∈ shapes a 1 1, max p.1 p.2 ≤ 2 * min p.1 p.2

def distinct (a : Tree) : ℕ :=
  ((shapes a 1 1).map (fun p => max p.1 p.2)).toFinset.card

def twoFifths : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ a : Tree, N ≤ count a ∧ acceptable a ∧
    (2/5-ε) * count a ≤ (distinct a : ℝ)

-- Supporting lemmas
theorem positive (a : Tree) : 0 < count a := by
  induction a <;> simp only [count] <;> omega

theorem share (x : ℝ) (a : Tree) : part x a a = x/2 := by
  have h : (0:ℝ) < count a := by exact_mod_cast positive a
  have hh : (count a : ℝ) + count a ≠ 0 := by linarith
  unfold part
  apply (div_eq_iff hh).mpr
  ring

theorem number (a : Tree) (x y : ℝ) : (shapes a x y).length = count a := by
  induction a generalizing x y <;> simp_all [shapes,count]

theorem twins (x y : ℝ) :
    shapes (stacked tile tile) x y = [(x,y/2),(x,y/2)] := by
  simp [shapes,share]

end Mosaics.Shapes
end
