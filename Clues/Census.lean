import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Choose.Basic

/-! EE-582 · Two counts of the hardest lessons. -/

noncomputable section
namespace Clues.Census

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

def census (d : Bool) (h : ℕ) :=
  ((pool d (4*h)).filter fun v => cost d v == 3*h).length

def twoLaws : Prop :=
  ∀ h : ℕ, 1 ≤ h →
    census true h = 4^(h-1) ∧ (2*h+1)*census false h = Nat.choose (3*h) h

-- Supporting lemmas
theorem opening : census true 1 = 1 := by decide +kernel
theorem other : census false 1 = 1 := by decide +kernel
theorem smaller : (2*3+1)*12 = Nat.choose (3*3) 3 := by decide
theorem larger : 4^(3-1) = 16 := by decide
theorem reversal : (2*5+1)*4^(5-1) < Nat.choose (3*5) 5 := by decide
theorem distinct : avoids true [2,1,5,3,6,4,8,7] = true := by decide +kernel

end Clues.Census
end
