import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-530 · Every other deficit. -/

noncomputable section
namespace Tablesums.Dips

-- Each branch records the column capacities remaining after a row of total r.
def choices : List ℕ → ℕ → List (List ℕ)
  | [], r => if r = 0 then [[]] else []
  | c::cs, r => (List.range (min c r+1)).flatMap fun j =>
    (choices cs (r-j)).map fun w => (c-j)::w

def paths (r : ℕ) : ℕ → List ℕ → ℕ → ℕ
  | 0, v, t => if t = 0 ∧ v.sum = 0 then 1 else 0
  | i+1, v, t => ((choices v r).map fun w =>
    let x := v[i]?.getD 0 - w[i]?.getD 0
    if x ≤ t then paths r i w (t-x) else 0).sum

def count (n r t : ℕ) := paths r n (List.replicate n r) t

def deficit (n r k : ℕ) := count n r (n*r-k)
def dip (n r k : ℕ) :=
  (deficit n r k)^2 < deficit n r (k-1)*deficit n r (k+1)
def initialOdds : Prop :=
  ∀ n r : ℕ, 3 ≤ n → 1 ≤ r → ∃ b : ℕ,
    ∀ k : ℕ, 1 ≤ k → k < n*r → (dip n r k ↔ k%2 = 1 ∧ k ≤ b)

-- Supporting lemmas
theorem boundary : (List.range 4).map (deficit 3 1) = [1,0,3,2] := by decide +kernel
theorem one : dip 3 1 1 := by unfold dip; decide +kernel
theorem two : ¬ dip 3 1 2 := by unfold dip; decide +kernel
set_option maxHeartbeats 2500000 in
theorem three : dip 3 2 3 := by unfold dip; decide +kernel
theorem noDip (x y z : ℕ) (hx : x ≤ y) (hz : z ≤ y) : x*z ≤ y^2 := by
  rw [sq]
  exact Nat.mul_le_mul hx hz

end Tablesums.Dips
end
