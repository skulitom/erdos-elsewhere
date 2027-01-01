import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-384 · Random bars and a shrinking deficit. -/

noncomputable section
namespace Linkages.Random

abbrev Bars := List ℕ
-- M is the distinguished maximum. The list contains all remaining lengths.
def allowed (M : ℕ) (v : Bars) : Prop :=
  0 < M ∧ (∀ x ∈ v, 0 < x ∧ x ≤ M) ∧ M < v.sum ∧ (M+v.sum)%2 = 1
-- Multiplicities record choices of labeled bars.
def table : Bars → List (ℕ × ℕ)
  | [] => [(0,0)]
  | x::v =>
    let tailTable := table v
    tailTable ++ tailTable.map (fun p => (p.1+1,p.2+x))
def profile (M : ℕ) (v : Bars) : List ℕ :=
  (List.range (v.length-1)).map fun j =>
    ((table v).filter fun p => p.1 == j && 2*(p.2+M) < M+v.sum).length
def betti (M : ℕ) (v : Bars) :=
  let a := profile M v
  List.zipWith (·+·) a a.reverse

def samples : ℕ → List Bars
  | 0 => [[]]
  | n+1 => ((samples n).map (1 :: ·)) ++ ((samples n).map (3 :: ·))
def deficit (v : Bars) := 1 - ((betti 3 v).sum : ℝ)/2^v.length
def mean (xs : List ℝ) := xs.sum / xs.length
def scaled (n : ℕ) :=
  let xs := (samples n).map deficit
  (n : ℝ)^2 * mean (xs.map fun x => (x-mean xs)^2)
def limitVariance : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m : ℕ, 2 ≤ m → M ≤ m →
    |scaled (2*m) - 72/(125*Real.pi)| < ε

-- Supporting lemmas
theorem shortBars : (betti 3 [1,1,1,1]).sum = 2 := by decide +kernel
theorem mixed : (betti 3 [1,1,3,3]).sum = 8 := by decide +kernel
theorem longBars : (betti 3 [3,3,3,3]).sum = 10 := by decide +kernel
theorem first : deficit [1,1,1,1] = 7/8 := by unfold deficit; rw [shortBars]; norm_num
theorem coefficient : (24 : ℝ)^2 / (2*5^3*4) = 72/125 := by norm_num

end Linkages.Random
end
