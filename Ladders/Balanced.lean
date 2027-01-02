import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-406 · A pair of long gaps in the middle. -/

noncomputable section
namespace Ladders.Balanced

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

def balanced (m : ℕ) (v : Gaps) : Prop :=
  valid v ∧ v.count 1 = m ∧ v.count 2 = m
def seam (m : ℕ) :=
  (List.replicate ((m+1)/2) [1,2]).flatten ++ (List.replicate (m/2) [2,1]).flatten
def bestSeam : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ v, balanced m v →
    (total (seam m) ≤ total v ↔ v = seam m ∨ v = (seam m).reverse)

-- Supporting lemmas
theorem alternating : total [1,2,1,2] = 505 := by decide +kernel
theorem paired : total (seam 2) = 513 := by decide +kernel
theorem odd : total (seam 3) = 11263 := by decide +kernel
theorem eight : total (seam 4) = 247281 := by decide +kernel

end Ladders.Balanced
end
