import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-297 · When must the two halves meet?. -/

noncomputable section
namespace Crossroads.Hierarchy

def gap (v : List ℕ) :=
  let s := v.length / 2
  (v.take s).sum - (v.drop s).sum

-- Parent supplies its difference. Zero at the root simply asks for closing motion.
def fits : ℕ → ℕ → List ℕ → Bool
  | 0, _, v => v.length == 1
  | r+1, parent, v =>
    let s := v.length / 2
    let d := gap v
    parent < 4*d && fits r d (v.take s) && fits r d (v.drop s)

def balancedDeadline : Prop :=
  ∃ C : ℕ, ∀ r : ℕ, 1 ≤ r →
    let n := 2^r
    ∃ v : List ℕ, v.Perm (List.range n) ∧ fits r 0 v = true ∧
      n*(n/2)^2 ≤ (n+C)*gap v

-- Supporting lemmas
def sixteen := [15,13,14,9,12,8,11,5,10,4,7,3,6,1,2,0]
theorem speeds : sixteen.Perm (List.range 16) := by decide +kernel
theorem hierarchy : fits 4 0 sixteen = true := by decide +kernel
theorem finalTime : gap sixteen = 54 ∧ 27*8^2 = 32*gap sixteen := by decide +kernel
theorem strict (s d e : ℕ) (hs : 0 < s) :
    s^2*d < (2*s)^2*e ↔ d < 4*e := by
  rw [show (2*s)^2*e = s^2*(4*e) by ring]
  exact mul_lt_mul_left (pow_pos hs 2)

end Crossroads.Hierarchy
end
