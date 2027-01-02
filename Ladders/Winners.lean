import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-408 · When using rungs becomes expensive. -/

noncomputable section
namespace Ladders.Winners

abbrev Gaps := List ℕ
def valid (v : Gaps) := ∀ x ∈ v, x = 1 ∨ x = 2
def add : List ℕ → List ℕ → List ℕ
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => (x+y)::add xs ys
-- Coefficients in increasing order. The second list omits the new rung factor.
def advance (p : List ℕ × List ℕ) (g : ℕ) :=
  let h := add p.2 (p.1.map fun t => 2*g*t)
  (add p.1 (0::h),h)
def counts (v : Gaps) := (v.foldl advance ([0,1],[1])).1
def total (v : Gaps) := (counts v).sum
def copies (x k : ℕ) := List.replicate k x

def allowed (m : ℕ) (p : List ℕ) : Prop :=
  ∃ v : Gaps, valid v ∧ v.count 1 = m ∧ v.count 2 = m ∧ counts v = p
def score (p : List ℕ) (z : ℝ) := p.foldr (fun (a : ℕ) x => (a : ℝ)+z*x) 0
def winner (m : ℕ) (p : List ℕ) : Prop :=
  allowed m p ∧ ∃ z : ℝ, 0 < z ∧ ∀ q, allowed m q → q ≠ p → score q z < score p z
def manyWinners : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ m ≥ N, ∃ W : List (List ℕ),
    W.Nodup ∧ (∀ p ∈ W, winner m p) ∧ c*m ≤ (W.length : ℝ)

-- Supporting lemmas
def a := counts [1,1,2,2,2,1]
def b := counts [1,2,1,2,2,1]
theorem first : a = [0,7,180,1168,3104,3904,2304,512] := by decide +kernel
theorem second : b = [0,7,176,1176,3152,3936,2304,512] := by decide +kernel
theorem cheaper : score b (1/10) < score a (1/10) := by
  rw [first,second]
  norm_num [score]
theorem dearer : score a 1 < score b 1 := by
  rw [first,second]
  norm_num [score]
theorem difference (z : ℝ) :
    score a z - score b z = 4*z^2-8*z^3-48*z^4-32*z^5 := by
  rw [first,second]
  norm_num [score]
  ring

end Ladders.Winners
end
