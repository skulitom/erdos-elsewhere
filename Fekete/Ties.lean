import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-553 · Can five designs tie? -/

noncomputable section
namespace Fekete.Ties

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

def fourCap : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k ≤ n+1 → (best n k).length ≤ 4

-- Supporting lemmas
theorem small : choices 2 3 = [[0,1],[0,2],[1,2]] := by decide +kernel
theorem pair (a b : ℕ) : volume [a,b] = b-a := by simp [volume]
theorem smooth (a b : ℕ) (h : a+2 ≤ b) : a*b < (a+1)*(b-1) := by
  have e : b = (b-1)+1 := by omega
  conv_lhs => rw [e]
  nlinarith
theorem count : (best 4 3).length = 1 := by decide +kernel
theorem tied : volume [0,1,3,5] = volume [0,1,4,5] ∧
    volume [0,1,4,5] = volume [0,2,4,5] := by decide

end Fekete.Ties
end
