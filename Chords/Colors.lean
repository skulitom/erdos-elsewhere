import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-038 · The indispensable chord. -/

noncomputable section
namespace Chords.Colors

def count : ℕ → List Bool → ℕ
  | _, [] => 1
  | 0, _ :: _ => 0
  | k+1, x :: xs =>
    ((List.range xs.length).map fun j =>
      if xs[j]? = some (!x) then
        count k (xs.take j) * count k (xs.drop (j+1))
      else 0).sum

def ways (w : List Bool) : ℕ := count w.length w

def through (w : List Bool) (i j : ℕ) : ℕ :=
  if w[i]? = w[j]? then 0
  else ways ((w.take j).drop (i+1)) * ways (w.drop (j+1) ++ w.take i)

def eligible (n : ℕ) (w : List Bool) : Prop :=
  w.length = 2*n ∧ w.count true = n ∧ ∃ i : ℕ, i+1 < w.length ∧ w[i]? = w[i+1]?

def popularEdge : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ w : List Bool, eligible n w →
    ∃ i j : ℕ, i < j ∧ j < w.length ∧
      (n/2 + 1) * ways w ≤ (4*(n/2)-2) * through w i j

-- Supporting lemmas
def blocks := [true,false,true,false,false,true,false,true]
def alternating := [true,false,true,false,true,false,true,false]

theorem blocks_allowed : eligible 4 blocks := by
  exact ⟨rfl, by decide, 3, by decide, rfl⟩

theorem two_blocks : ways blocks = 4 ∧ through blocks 0 1 = 2 := by decide +kernel

theorem single_block : ways alternating = 14 ∧ through alternating 0 1 = 5 := by decide +kernel

theorem like_colors (w : List Bool) (i j : ℕ) (h : w[i]? = w[j]?) :
    through w i j = 0 := by simp [through, h]

end Chords.Colors
end
