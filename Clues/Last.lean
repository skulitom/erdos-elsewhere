import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-583 · Any one more clue. -/

noncomputable section
namespace Clues.Last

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

def lastClue (d : Bool) (v : Word) (I : List ℕ) : Bool :=
  decide (1 < remaining d v I) &&
    (List.range v.length).all fun i => I.contains i || remaining d v (i::I) == 1

def justTwo : Prop :=
  ∀ (d : Bool) (n : ℕ), ∀ v ∈ pool d n, ∀ I ∈ masks n,
    lastClue d v I = true → remaining d v I = 2

-- Supporting lemmas
theorem membership : avoids false [1,4,2,3,5] = true := by decide
theorem tiny : lastClue false [1,4,2,3,5] [1,2] = true := by decide +kernel
theorem count : remaining false [1,4,2,3,5] [1,2] = 2 := by decide +kernel
theorem other : lastClue true [1,4,5,2,3] [1,3] = true := by decide +kernel
theorem otherCount : remaining true [1,4,5,2,3] [1,3] = 2 := by decide +kernel

end Clues.Last
end
