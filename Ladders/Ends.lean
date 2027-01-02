import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-405 · Put the long gaps at the ends. -/

noncomputable section
namespace Ladders.Ends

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

def ends (p q : ℕ) := copies 2 (p/2) ++ copies 1 q ++ copies 2 (p-p/2)
def endMinimum : Prop :=
  ∀ v : Gaps, valid v → ∀ j : ℕ,
    (counts (ends (v.count 2) (v.count 1))).getD j 0 ≤ (counts v).getD j 0

-- Supporting lemmas
theorem outside : counts (ends 2 2) = [0,5,56,176,192,64] := by decide +kernel
theorem middle : counts [1,2,2,1] = [0,5,64,188,192,64] := by decide +kernel
theorem left : counts [1,1,2,2] = [0,5,60,180,192,64] := by decide +kernel
theorem alternating : counts [1,2,1,2] = [0,5,60,184,192,64] := by decide +kernel

end Ladders.Ends
end
