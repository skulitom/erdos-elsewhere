import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-555 · Four sites and a square test. -/

noncomputable section
namespace Fekete.Four

-- k sites from 0 to m-1, listed in increasing order.
def choices : ℕ → ℕ → List (List ℕ)
  | 0, _ => [[]]
  | k+1, m => (List.range m).flatMap fun x => (choices k x).map fun v => v ++ [x]

def volume : List ℕ → ℕ
  | [] => 1
  | x::v => (v.map fun y => y-x).prod * volume v

def best (n k : ℕ) :=
  let W := choices k (n+1)
  W.filter fun v => W.all fun w => decide (volume w ≤ volume v)

def tripleAtFour : Prop :=
  ∀ n : ℕ, 3 ≤ n → ((best n 4).length = 3 ↔ ∃ z : ℕ, z^2 + 4 = 5*n^2)

-- Supporting lemmas
theorem exchange (a n : ℤ) :
    (a+1)*(n-a-1)*(n-2*a-1) - a*(n-a)*(n-2*a) =
    5*a^2-5*a*n+4*a+n^2-2*n+1 := by ring
theorem discriminant (a n : ℤ) :
    (10*a-5*n+4)^2 + 4 - 5*n^2 = 20*(5*a^2-5*a*n+4*a+n^2-2*n+1) := by ring
theorem transform (n z : ℤ) :
    (5*n+3*z)^2 - 5*(3*n+z)^2 = 4*(z^2-5*n^2) := by ring
theorem seed : 11^2+4 = 5*(5:ℕ)^2 ∧ 29^2+4 = 5*(13:ℕ)^2 := by decide
set_option maxHeartbeats 5000000 in
theorem first : (best 5 4).length = 3 := by decide +kernel

end Fekete.Four
end
