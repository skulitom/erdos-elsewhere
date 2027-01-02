import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-556 · Four holes instead of four sites. -/

noncomputable section
namespace Fekete.Holes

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

def fewExceptions : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    ((best n (n-3)).length ≥ 3 ↔ n = 17 ∨ n = 38 ∨ n = 67)

def weighted (n : ℕ) (v : List ℕ) := volume v * (v.map (Nat.choose n)).prod

-- Supporting lemmas
theorem outside : weighted 5 [1,2,3,4] = 30000 := by decide +kernel
theorem first : weighted 17 [5,7,9,12] = weighted 17 [5,7,10,12] := by decide +kernel
theorem mirror : weighted 17 [5,8,10,12] = weighted 17 [5,7,10,12] := by decide +kernel
theorem forecast :
    (List.range 4).map (fun t => 4*(t+2)^2+(t+2)-1) = [17,38,67,104] := by decide

end Fekete.Holes
end
