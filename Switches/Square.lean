import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-442 · A quarter, a half, a quarter. -/

noncomputable section
namespace Switches.Square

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

def candidate (m : ℕ) := run m ++ reverseSign (run (2*m)) ++ run m
def quadraticBlock : Prop :=
  ∀ m : ℕ, 1 ≤ m → balanced (8*m) 2 (candidate m) ∧
    ∀ q : ℝ, 0 < q → q < 1 → ∀ v, balanced (8*m) 2 v →
      loss (candidate m) q ≤ loss v q

-- Supporting lemmas
theorem linearPair (i u : ℤ) : 2*i*u+(2*i+1)*(-u) = -u := by ring
theorem squarePair (i u : ℤ) : (2*i)^2*u+(2*i+1)^2*(-u) = -(4*i+1)*u := by ring
theorem moments : [0,1,2].map (moment (candidate 2)) = [0,0,0] := by decide +kernel
theorem switches : lag (candidate 2) 1 = -11 := by decide +kernel
theorem small : candidate 1 = [1,-1,-1,1,-1,1,1,-1] := by decide +kernel

end Switches.Square
end
