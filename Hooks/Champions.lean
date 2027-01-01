import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-160 · A champion changes shape. -/

noncomputable section
namespace Hooks.Champions

abbrev Shape := List ℕ

def shape (s : Shape) : Prop := s.Pairwise (· ≥ ·) ∧ ∀ a ∈ s, 0 < a

def height (s : Shape) (j : ℕ) := (s.filter (· > j)).length

def transpose (s : Shape) := (List.range (s.headD 0)).map (height s)

def cells (s : Shape) :=
  (List.range s.length).flatMap fun i =>
    (List.range (s[i]?.getD 0)).map (fun j => (i,j))

def hook (s : Shape) (p : ℕ × ℕ) :=
  (s[p.1]?.getD 0) + height s p.2 - (p.1 + p.2 + 1)

def hooks (s : Shape) := (cells s).map (hook s)

def weight (s : Shape) := (hooks s).foldr (· * ·) 1

def champion (s : Shape) (n : ℕ) : Prop :=
  shape s ∧ s.sum = n ∧ ∀ t : Shape, shape t → t.sum = n → weight s ≤ weight t

def loss (s t : Shape) := ((cells s).filter (fun p => !(cells t).contains p)).length

def bigJump : Prop :=
  ∀ k : ℕ, ∃ n : ℕ, (∃ s, champion s n) ∧ (∃ t, champion t (n+1)) ∧
    ∀ s t, champion s n → champion t (n+1) → k ≤ loss s t

-- Supporting lemmas
def a : Shape := [6,4,2,1,1]
def b : Shape := [5,4,3,2,1]
def extensions : List Shape :=
  [[7,4,2,1,1],[6,5,2,1,1],[6,4,3,1,1],[6,4,2,2,1],[6,4,2,1,1,1]]

theorem step : a.sum = 14 ∧ b.sum = 15 ∧ loss a b = 1 ∧ loss (transpose a) b = 1 := by
  decide +kernel

theorem products : weight b = 4465125 ∧ weight [6,4,2,2,1] = 5376000 := by decide +kernel

theorem beaten : ∀ s ∈ extensions, weight b < weight s := by decide +kernel

theorem ruledOut (s : Shape) (hs : s ∈ extensions) : ¬ champion s 15 := by
  intro h
  exact not_le_of_gt (beaten s hs) (h.2.2 b (by unfold shape; decide +kernel) (by decide +kernel))

end Hooks.Champions
end
