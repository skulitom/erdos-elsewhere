import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-411 · Where does the next sheet go?. -/

noncomputable section
namespace Polarizers.Pair

def pass (x : ℝ) : ℝ := Real.cos (Real.pi * x / 2) ^ 2

def pair (x y : ℝ) := pass x * pass (y-x) * pass (1-y)
def score : List ℝ → ℝ
  | [] => 0
  | x::xs => (xs.map (pair x)).sum + score xs
def good (m : ℕ) (x : List ℝ) :=
  x.length = m ∧ x.Pairwise (· ≤ ·) ∧ ∀ u ∈ x, 0 ≤ u ∧ u ≤ 1
def best (m : ℕ) (x : List ℝ) := good m x ∧ ∀ y, good m y → score y ≤ score x
def interlace : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ x y, best m x → best (m+1) y →
  ∀ i : ℕ, i < m → y[i]?.getD 0 < x[i]?.getD 0 ∧ x[i]?.getD 0 < y[i+1]?.getD 0

-- Supporting lemmas
theorem reflectPair (x y : ℝ) : pair (1-y) (1-x) = pair x y := by
  unfold pair
  rw [show 1-x-(1-y) = y-x by ring, show 1-(1-x) = x by ring]
  ring
theorem two (x y : ℝ) : score [x,y] = pair x y := by simp [score]
theorem three (x y z : ℝ) : score [x,y,z] = pair x y + pair x z + pair y z := by
  simp [score]
theorem equalAngles (x : ℝ) : pair x x = pass x * pass (1-x) := by
  simp [pair, pass]
theorem middle (x : ℝ) : pair (1-x) (1/2) = pair (1/2) x := by
  simpa only [show (1:ℝ)-1/2=1/2 by norm_num] using reflectPair (1/2) x

end Polarizers.Pair
end
