import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-529 · One below the average. -/

noncomputable section
namespace Tablesums.Mode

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

def commonSum : Prop :=
  ∀ n r : ℕ, 5 ≤ n → 2 ≤ r → r ≤ n → ∀ t : ℕ, t ≤ n*r → t ≠ r-1 →
    count n r t < count n r (r-1)

-- Supporting lemmas
theorem row : choices [2,1] 2 = [[1,0],[0,1]] := by decide +kernel
theorem first : (List.range 4).map (count 3 1) = [2,3,0,1] := by decide +kernel
set_option maxHeartbeats 2500000 in
theorem tie : count 3 2 1 = 6 ∧ count 3 2 2 = 6 := by decide +kernel
theorem last (r t : ℕ) : paths r 0 [] t = if t = 0 then 1 else 0 := by
  simp [paths]

end Tablesums.Mode
end
