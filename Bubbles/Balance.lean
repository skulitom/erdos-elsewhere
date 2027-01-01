import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-183 · Every gap equally busy. -/

noncomputable section
namespace Bubbles.Balance

abbrev Plan := List ℕ

def trade (a : List ℕ) (j : ℕ) :=
  (a.set j (a[j+1]?.getD 0)).set (j+1) (a[j]?.getD 0)

def network (n : ℕ) (w : Plan) : Prop :=
  (∀ j ∈ w, j+1 < n) ∧ 2*w.length = n*(n-1) ∧
    w.foldl trade (List.range n) = (List.range n).reverse

def words (n : ℕ) : ℕ → List Plan
  | 0 => [[]]
  | k+1 => (words n k).flatMap fun w => (List.range (n-1)).map fun j => j :: w

def reversals (n : ℕ) := (words n (n*(n-1)/2)).filter fun w =>
  w.foldl trade (List.range n) == (List.range n).reverse

def balanced (n : ℕ) (w : Plan) :=
  (List.range (n-1)).all fun j => w.count j == n/2

def chance (n : ℕ) : ℝ :=
  ((reversals n).filter (balanced n)).length / ((reversals n).length : ℝ)

def squareRate : Prop :=
  ∃ c : ℝ, 0 < c ∧ c < 1 ∧ ∀ a b : ℝ, 0 < a → a < c → c < b →
    ∃ M : ℕ, ∀ m ≥ M, a^((2*m)^2) < chance (2*m) ∧ chance (2*m) < b^((2*m)^2)

-- Supporting lemmas
theorem evenSix : network 6 [0,2,4,1,3,0,2,4,1,3,0,2,4,1,3] ∧
    balanced 6 [0,2,4,1,3,0,2,4,1,3,0,2,4,1,3] = true := by
  unfold network; decide +kernel

set_option maxHeartbeats 1400000 in
theorem four : (reversals 4).length = 16 ∧
    ((reversals 4).filter (balanced 4)).length = 8 := by decide +kernel

theorem probability : chance 4 = 1/2 := by
  unfold chance
  rw [four.1,four.2]
  norm_num

end Bubbles.Balance
end
