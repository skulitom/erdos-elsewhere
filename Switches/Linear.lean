import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-441 · One reversal at the midpoint. -/

noncomputable section
namespace Switches.Linear

abbrev Design := List ℤ
def moment (v : Design) (d : ℕ) : ℤ :=
  ((List.range v.length).map fun i : ℕ => v[i]?.getD 0 * (i:ℤ)^d).sum
def balanced (n d : ℕ) (v : Design) : Prop :=
  v.length = n ∧ (∀ x ∈ v, x = 1 ∨ x = -1) ∧ ∀ j : ℕ, j ≤ d → moment v j = 0
def lag (v : Design) (d : ℕ) := (List.zipWith (· * ·) v (v.drop d)).sum
def curve (v : Design) := (List.range v.length).map (lag v)
-- The loss is (V+n)/2 since lag zero contributes n.
def loss (v : Design) (q : ℝ) :=
  ((List.range v.length).map fun d => (lag v d : ℝ)*q^d).sum
def run (k : ℕ) := (List.replicate k ([1,-1] : Design)).flatten
def reverseSign (v : Design) := v.map Neg.neg

def candidate (m : ℕ) := run m ++ reverseSign (run m)
def singleReverse : Prop :=
  ∀ m : ℕ, 1 ≤ m → balanced (4*m) 1 (candidate m) ∧
    ∀ q : ℝ, 0 < q → q < 1 → ∀ v, balanced (4*m) 1 v →
      v ≠ candidate m → v ≠ reverseSign (candidate m) →
      loss (candidate m) q < loss v q

-- Supporting lemmas
theorem exampleWord : candidate 2 = [1,-1,1,-1,-1,1,-1,1] := by decide +kernel
theorem offset : moment (candidate 2) 0 = 0 := by decide +kernel
theorem slope : moment (candidate 2) 1 = 0 := by decide +kernel
theorem firstCost : lag (candidate 2) 1 = -5 := by decide +kernel
theorem twoPairs (q : ℝ) : 2*q^2-q-q^3 = -q*(1-q)^2 := by ring

end Switches.Linear
end
