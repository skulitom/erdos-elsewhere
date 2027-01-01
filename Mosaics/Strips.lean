import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-140 · The most expensive tile. -/

noncomputable section
namespace Mosaics.Strips

inductive Tree where
  | tile
  | stacked (a b : Tree)
  | beside (a b : Tree)

open Tree

def count : Tree → ℕ
  | tile => 1
  | stacked a b | beside a b => count a + count b

def part (x : ℝ) (a b : Tree) : ℝ := x * count a / (count a + (count b : ℝ))

def bill : Tree → ℝ → ℝ → ℝ
  | tile, _, _ => 0
  | stacked a b, x, y => x + max (bill a x (part y a b)) (bill b x (part y b a))
  | beside a b, x, y => y + max (bill a (part x a b) y) (bill b (part x b a) y)

def uniformSaving : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 1 ≤ n → ∃ a, count a = n ∧
    bill a 1 1 ≤ 3 - c / Real.sqrt n

-- Supporting lemmas
theorem positive (a : Tree) : 0 < count a := by
  induction a <;> simp only [count] <;> omega

theorem share (x : ℝ) (a : Tree) : part x a a = x/2 := by
  have h : (0:ℝ) < count a := by exact_mod_cast positive a
  have hh : (count a : ℝ) + count a ≠ 0 := by linarith
  unfold part
  apply (div_eq_iff hh).mpr
  ring

theorem scale (a : Tree) (x y r : ℝ) (hr : 0 ≤ r) :
    bill a (r*x) (r*y) = r * bill a x y := by
  have hp (u : ℝ) (b c : Tree) : part (r*u) b c = r * part u b c := by
    unfold part
    ring
  induction a generalizing x y with
  | tile => simp [bill]
  | stacked a b ha hb | beside a b ha hb =>
    simp only [bill,hp,ha,hb,mul_add,mul_max_of_nonneg _ _ hr]

def quarters (a : Tree) := stacked (beside a a) (beside a a)

theorem repeat_cost (a : Tree) : bill (quarters a) 1 1 = 3/2 + bill a 1 1 / 2 := by
  have h := scale a 1 1 (1/2) (by norm_num)
  simp only [mul_one] at h
  simp only [quarters,bill,share,max_self,h]
  ring

end Mosaics.Strips
end
