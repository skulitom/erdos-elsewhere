import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-316 · Agreement across directions. -/

noncomputable section
namespace Stacks.Collisions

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
def same (n : ℕ) := ((decks n).map fun v => (pre pass v)^2).sum
def mixed (n : ℕ) := ((decks n).map score).sum

def exponentialGap : Prop :=
  ∃ ρ : ℝ, 0 < ρ ∧ ρ < 1 ∧ ∃ N : ℕ, ∀ n ≥ N, (mixed n : ℝ) ≤ ρ^n * same n

-- Supporting lemmas
theorem difference (a b : ℝ) : a^2 + b^2 - 2*a*b = (a-b)^2 := by ring
theorem weak (a b : ℝ) : 2*a*b ≤ a^2 + b^2 := by nlinarith [sq_nonneg (a-b)]
theorem frequencies : pre pass [0,1,2] = 5 ∧ pre pass [1,0,2] = 1 := by decide +kernel
theorem counts : same 3 = 26 ∧ mixed 3 = 25 := by decide +kernel
theorem gap : mixed 3 < same 3 := by
  rw [counts.1, counts.2]
  decide

end Stacks.Collisions
end
