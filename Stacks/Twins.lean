import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-315 · Two mistakes at the thirds. -/

noncomputable section
namespace Stacks.Twins

abbrev Deck := List ℕ
def feed : Deck → Deck → Deck
  | [], s => s
  | x::xs, s => s.takeWhile (· < x) ++ feed xs (x :: s.dropWhile (· < x))
def pass (v : Deck) := feed v []
def mirror (v : Deck) := v.reverse.map fun x => v.length - 1 - x
def other (v : Deck) := mirror (pass (mirror v))
def decks (n : ℕ) := (List.range n).permutations'
def pre (f : Deck → Deck) (v : Deck) :=
  ((decks v.length).filter fun w => f w == v).length
def score (v : Deck) := pre pass v * pre other v
def desc (v : Deck) :=
  ((List.zipWith (fun x y => decide (y < x)) v v.tail).filter id).length
def proposed (n : ℕ) :=
  let a := n/3 - 1
  let b := n - (n+1)/3 - 1
  (List.range n).map fun i =>
    if i = a ∨ i = b then i+1 else if i = a+1 ∨ i = b+1 then i-1 else i

def thirds : Prop :=
  ∀ n : ℕ, 6 ≤ n → ∀ v : Deck, v.Perm (List.range n) → desc v = 2 →
    score v ≤ score (proposed n)

-- Supporting lemmas
theorem six : proposed 6 = [0,2,1,4,3,5] := by decide +kernel
theorem eight : proposed 8 = [0,2,1,3,5,4,6,7] := by decide +kernel
theorem legal : desc (proposed 8) = 2 ∧ (proposed 8).Perm (List.range 8) := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem product : score (proposed 6) = 4 := by decide +kernel

end Stacks.Twins
end
