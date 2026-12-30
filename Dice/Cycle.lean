import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! EE-021 · High or low? -/

noncomputable section

namespace Dice.Cycle

inductive Color where
  | A | B | C
  deriving DecidableEq

open Color

/-- All labels in descending order. Each entry names a die and a
probability. Zero probabilities may be deleted. -/
abbrev Deck := List (Color × ℝ)

def mass (a : Color) : Deck → ℝ
  | [] => 0
  | (c,p) :: w => mass a w + if c = a then p else 0

def legal (w : Deck) : Prop :=
  (∀ e ∈ w, 0 ≤ e.2) ∧ mass A w = 1 ∧ mass B w = 1 ∧ mass C w = 1

/-- Probability the kept score falls in a bottom fraction x of the die. -/
def kept (high : Bool) (x : ℝ) := if high then x^2 else 1 - (1-x)^2

def win (high : Bool) (a b : Color) : Deck → ℝ
  | [] => 0
  | (c,p) :: w => win high a b w +
    if c = a then (kept high (mass a w + p) - kept high (mass a w)) *
      kept high (mass b w) else 0

def roundScore (h : Bool) (w : Deck) :=
  min (win h A B w) (min (win h B C w) (win h C A w))

def score (w : Deck) := min (roundScore true w) (roundScore false w)

def model (x y : ℝ) : Deck :=
  [(C,y),(A,x),(B,1-x),(C,1-2*y),(A,1-x),(B,x),(C,y)]

def inRange (x y : ℝ) : Prop := 0 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 1/2

def seven : Prop :=
  ∀ w : Deck, legal w → ∃ x y, inRange x y ∧ score w ≤ score (model x y)

def reaches : Prop := ∃ w : Deck, legal w ∧ 61/100 ≤ score w

-- Supporting lemmas

def f (x : ℝ) := 1 - (1-x)^2 * (1-x^2)
def g (x y : ℝ) := (1-y)^2 - x^2*(1-2*y)
def h (x y : ℝ) := 1 - (1-y)^2 + (1-x)^2*(1-2*y)

theorem valid {x y : ℝ} (hr : inRange x y) : legal (model x y) := by
  rcases hr with ⟨hx, hx', hy, hy'⟩
  simp [legal, mass, model]
  refine ⟨?_, ?_⟩ <;> (repeat' apply And.intro) <;> linarith

theorem high (x y : ℝ) :
    win true A B (model x y) = f x ∧
    win true B C (model x y) = g x y ∧
    win true C A (model x y) = h x y := by
  simp [model, win, mass, kept, f, g, h]
  (repeat' apply And.intro) <;> ring

theorem low (x y : ℝ) :
    win false A B (model x y) = f x ∧
    win false B C (model x y) = h x y ∧
    win false C A (model x y) = g x y := by
  simp [model, win, mass, kept, f, g, h]
  (repeat' apply And.intro) <;> ring

theorem formula (x y : ℝ) : score (model x y) = min (f x) (min (g x y) (h x y)) := by
  obtain ⟨a,b,c⟩ := high x y
  obtain ⟨d,e,i⟩ := low x y
  simp only [score, roundScore, a,b,c,d,e,i, min_comm (h x y) (g x y), min_self]

/-- The six-sided example, with all six win probabilities certified. -/
theorem six :
    legal (model (1/3) (1/6)) ∧ score (model (1/3) (1/6)) = 65/108 := by
  refine ⟨valid (by norm_num [inRange]), ?_⟩
  rw [formula]
  norm_num [f,g,h,min_def]

theorem swap_gain (a a' b b' : ℝ) (ha : a ≤ a') (hb : b ≤ b') :
    0 ≤ a'*b' - a*b' - a'*b + a*b := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]

/-- A rational point bracketing the best score in the proposed family. -/
def u : ℝ := 334870888 / 1000000000
def v : ℝ := 175366218 / 1000000000

theorem example_bound : legal (model u v) ∧ 607212975/1000000000 < score (model u v) := by
  refine ⟨valid (by norm_num [inRange,u,v]), ?_⟩
  rw [formula]
  norm_num [f,g,h,u,v,lt_min_iff]

theorem family_cap {x y : ℝ} (hr : inRange x y) :
    score (model x y) < 607212977/1000000000 := by
  obtain ⟨hx,hx',hy,hy'⟩ := hr
  have u0 : 0 ≤ u := by norm_num [u]
  have u1 : u ≤ 1 := by norm_num [u]
  have v0 : 0 ≤ v := by norm_num [v]
  have v1 : v ≤ 1/2 := by norm_num [v]
  have hf : f u < 607212977/1000000000 := by norm_num [f,u]
  have hg : g u v < 607212977/1000000000 := by norm_num [g,u,v]
  have hh : h u v < 607212977/1000000000 := by norm_num [h,u,v]
  rw [formula]
  rcases le_total x u with hxu | hux
  · have p := pow_le_pow_left₀ (show 0 ≤ 1-u by linarith)
      (show 1-u ≤ 1-x by linarith) 2
    have q := pow_le_pow_left₀ hx hxu 2
    have i := mul_le_mul p (show 1-u^2 ≤ 1-x^2 by linarith)
      (show 0 ≤ 1-u^2 by nlinarith) (sq_nonneg _)
    exact lt_of_le_of_lt (min_le_left _ _) (lt_of_le_of_lt (by unfold f; linarith) hf)
  have p := pow_le_pow_left₀ (show 0 ≤ 1-x by linarith)
    (show 1-x ≤ 1-u by linarith) 2
  have q := pow_le_pow_left₀ u0 hux 2
  refine lt_of_le_of_lt (min_le_right _ _) ?_
  rcases le_total v y with hyv | hyv
  · refine lt_of_le_of_lt (min_le_left _ _) (lt_of_le_of_lt ?_ hg)
    have i := mul_le_mul_of_nonneg_right q (show 0 ≤ 1-2*y by linarith)
    have j := mul_nonneg (sub_nonneg.mpr hyv) (show 0 ≤ 2-y-v-2*u^2 by
      have : u^2 ≤ 1/2 := by norm_num [u]
      linarith)
    unfold g
    linarith
  · refine lt_of_le_of_lt (min_le_right _ _) (lt_of_le_of_lt ?_ hh)
    have i := mul_le_mul_of_nonneg_right p (show 0 ≤ 1-2*y by linarith)
    have j := mul_nonneg (sub_nonneg.mpr hyv) (show 0 ≤ 2-y-v-2*(1-u)^2 by
      have : (1-u)^2 ≤ 1/2 := by norm_num [u]
      linarith)
    unfold h
    linarith

theorem consequence (yes : seven) : ¬ reaches := by
  rintro ⟨w, hw, h⟩
  obtain ⟨x,y,hr,hxy⟩ := yes w hw
  linarith [family_cap hr]

end Dice.Cycle

end
