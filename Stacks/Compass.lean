import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-314 · Either end of the stack. -/

noncomputable section
namespace Stacks.Compass

abbrev Deck := List ℕ
def feed : Deck → Deck → Deck
  | [], s => s
  | x::xs, s => s.takeWhile (· < x) ++ feed xs (x :: s.dropWhile (· < x))
def pass (v : Deck) := feed v []
def mirror (v : Deck) := v.reverse.map fun x => v.length - 1 - x
def other (v : Deck) := mirror (pass (mirror v))

def reaches (target : Deck) : ℕ → Deck → Bool
  | 0, v => v == target
  | k+1, v => reaches target k (pass v) || reaches target k (other v)

def twoThirds : Prop :=
  ∀ n : ℕ, ∀ v : Deck, v.Perm (List.range n) → reaches (List.range n) (2*n/3) v = true

-- Supporting lemmas
def hard := [4,5,0,3,6,1,2]
def quick := [8,1,6,5,4,3,2,7,0]
theorem stuck : reaches (List.range 7) 3 hard = false := by decide +kernel
theorem finish : pass (pass (pass (pass hard))) = List.range 7 := by decide +kernel
theorem change : other (pass quick) = List.range 9 := by decide +kernel
theorem onlyLeft : pass (pass (pass (pass (pass (pass quick))))) ≠ List.range 9 := by decide +kernel
theorem onlyRight : other (other (other (other (other (other quick))))) ≠ List.range 9 := by decide +kernel

end Stacks.Compass
end
