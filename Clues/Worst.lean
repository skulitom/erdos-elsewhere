import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-581 · Can the teacher always hide a quarter? -/

noncomputable section
namespace Clues.Worst

abbrev Word := List ℕ

-- true forbids 321 and false forbids 231.
def clear (d : Bool) (a : ℕ) : Word → Bool
  | [] => true
  | b::bs =>
    (bs.all fun c =>
      if d then decide (¬ (c < b ∧ b < a)) else decide (¬ (c < a ∧ a < b))) &&
    clear d a bs

def avoids (d : Bool) : Word → Bool
  | [] => true
  | a::as => clear d a as && avoids d as

def pool (d : Bool) (n : ℕ) :=
  (((List.range n).map Nat.succ).permutations').filter (avoids d)

def masks : ℕ → List (List ℕ)
  | 0 => [[]]
  | n+1 =>
    let U := masks n
    U ++ U.map (n :: ·)

def remaining (d : Bool) (v : Word) (I : List ℕ) :=
  ((pool d v.length).filter fun w => I.all fun i => v[i]? == w[i]?).length

def cost (d : Bool) (v : Word) :=
  (masks v.length).foldl (fun m I =>
    if remaining d v I = 1 then min m I.length else m) v.length

def threeQuarters : Prop :=
  ∀ (d : Bool) (n : ℕ), 1 ≤ n →
    (∀ v ∈ pool d n, cost d v ≤ 3*n/4) ∧
    ∃ v ∈ pool d n, cost d v = 3*n/4

-- Supporting lemmas
theorem swapBlock : cost true [2,1,4,3] = 3 := by decide +kernel
theorem otherBlock : cost false [4,1,2,3] = 3 := by decide +kernel
theorem smallBlock : cost true [2,1,3] = 2 ∧ cost false [3,1,2] = 2 := by decide +kernel
theorem easy : cost true [2,3,4,1] = 1 := by decide +kernel
theorem arithmetic (n : ℕ) : 3*n/4 = 3*(n/4) + 3*(n%4)/4 := by omega

end Clues.Worst
end
