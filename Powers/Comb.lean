import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-430 · A comb with unit teeth. -/

noncomputable section
namespace Powers.Comb

abbrev Parents := ℕ → ℕ
def up (p : Parents) : ℕ → ℕ → List ℕ
  | 0, i => [i]
  | fuel+1, i => if i = 0 then [0] else i :: up p fuel (p i)
def diff (s t : List ℕ) := (s.filter fun i => !t.contains i).length
def dist (n : ℕ) (p : Parents) (i j : ℕ) :=
  diff (up p n i) (up p n j) + diff (up p n j) (up p n i)
def admissible (n : ℕ) (p : Parents) (q : ℝ) : Prop :=
  ∀ x : ℕ → ℝ, ((List.range n).map x).sum = 0 →
  ((List.range n).map fun i => ((List.range n).map fun j =>
    x i * x j * (dist n p i j : ℝ)^q).sum).sum ≤ 0
def power (n : ℕ) (p : Parents) :=
  sSup {q : ℝ | 1 ≤ q ∧ q ≤ 2 ∧ admissible n p q}

def parent (m i : ℕ) := if i < m then i-1 else i-m
def combRate : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ m : ℕ, N ≤ m →
    |(power (2*m) (parent m) - 1)*Real.log m - Real.log 2| < ε

-- Supporting lemmas
theorem rootToEnd : dist 10 (parent 5) 0 4 = 4 := by decide +kernel
theorem teeth : dist 10 (parent 5) 5 9 = 6 := by decide +kernel
theorem offset : dist 10 (parent 5) 1 8 = 3 := by decide +kernel
theorem secondDifference (x y z : ℝ) : -(x-y-y+z)/2 = -(z-2*y+x)/2 := by ring
theorem linearCancel (r : ℝ) : (r+2)-2*(r+1)+r = 0 := by ring

end Powers.Comb
end
