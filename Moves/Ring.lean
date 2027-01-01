import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-047 · How many good first moves?. -/

noncomputable section
namespace Moves.Ring

def line : ℕ → List ℕ → ℕ
  | 0, _ => 0
  | k+1, w =>
    w.sum - min (line k (w.drop 1)) (line k (w.take (w.length-1)))

def scores (w : List ℕ) : List ℕ :=
  (List.range w.length).map fun i =>
    w.sum - line (w.length-1) (w.drop (i+1) ++ w.take i)

def good (w : List ℕ) (m : ℕ) : ℕ :=
  ((scores w).filter fun x => decide (4*m ≤ 9*x)).length

def manyStarts : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ w : List ℕ,
    w.Perm (List.replicate m 1 ++ List.replicate (m+1) 0) →
      2*m+3 ≤ good w m + 4*((4*m+8)/9)

-- Supporting lemmas
def seven := [1,0,1,0,1,0,0]

theorem line_bound (k : ℕ) (w : List ℕ) : line k w ≤ w.sum := by
  cases k with
  | zero => simp [line]
  | succ k => exact Nat.sub_le _ _

theorem number_of_scores (w : List ℕ) : (scores w).length = w.length := by
  simp [scores]

theorem seven_scores : scores seven = [1,1,2,1,1,0,0] := by decide +kernel

theorem one_opening : good seven 3 = 1 := by decide +kernel

end Moves.Ring
end
