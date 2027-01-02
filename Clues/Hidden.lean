import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-584 · How many blanks can one clue settle? -/

noncomputable section
namespace Clues.Hidden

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

def amount (n h : ℕ) :=
  ((pool false n).map fun v =>
    ((masks n).filter fun I => (I.length+h == n) && lastClue false v I).length).sum

def longest : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    amount (2*k-1) k = 2^(k-1) ∧ ∀ h : ℕ, k < h → amount (2*k-1) h = 0

-- Supporting lemmas
theorem exception : amount 3 2 = 12 := by decide +kernel
theorem pattern : avoids false [7,6,4,2,1,3,5] = true := by decide +kernel
theorem patternTwo : avoids false [1,6,4,2,3,5,7] = true := by decide +kernel
theorem different : lastClue false [1,4,2,3,5] [1,3] = true := by decide +kernel
theorem masksSize (n : ℕ) : (masks n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [masks,ih,pow_succ,Nat.mul_two]

end Clues.Hidden
end
