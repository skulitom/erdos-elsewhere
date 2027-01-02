import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-534 · Add one more available height. -/

noncomputable section
namespace Skyline.Levels

def prodN (xs : List ℕ) := xs.foldr (· * ·) 1
def space (n k : ℕ) := prodN ((List.range k).map fun i => n-i)
def forEnds (k a b : ℕ) :=
  prodN ((List.range (k-2)).map fun i =>
    a+((b-a)*(i+1)-1)/(k-1)-(i+1))

def favorable (n k : ℕ) :=
  2*((List.range n).map fun b =>
    ((List.range b).map fun a => forEnds k (a+1) (b+1)).sum).sum

def moreLevels : Prop :=
  ∀ n k : ℕ, 3 ≤ k → k ≤ n →
    favorable n k * space (n+1) k ≤ favorable (n+1) k * space n k

-- Supporting lemmas
theorem three : favorable 3 3 = 2 ∧ space 3 3 = 6 := by decide +kernel
theorem gain : favorable 4 3 = 10 ∧ space 4 3 = 24 := by decide +kernel
theorem four : 4*favorable 4 4 = space 4 4 ∧ 4*favorable 5 4 = space 5 4 := by
  decide +kernel
theorem equalSix : 360*favorable 6 6 = 41*space 6 6 ∧
    360*favorable 8 6 = 41*space 8 6 := by decide +kernel

end Skyline.Levels
end
