import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Real.Sqrt

/-! EE-397 · Knots that pass twice through a stack. -/

noncomputable section
namespace Confluence.Stacks

abbrev Deck := List ℕ
def feed : Deck → Deck → Deck
  | [], s => s
  | x::xs, s => s.takeWhile (· < x) ++ feed xs (x :: s.dropWhile (· < x))
def pass (v : Deck) := feed v []

abbrev Heights := List ℕ
-- Four visits in traversal order, including pairs of crossings sharing a strand.
def keep (i j k l : ℕ) : Bool := decide (
  (i < j ∧ j < k ∧ k < l) ∨
  (i = j ∧ j < k ∧ k < l ∧ i%2 = k%2 ∧ k%2 ≠ l%2) ∨
  (i < j ∧ j = k ∧ k < l ∧ i%2 = j%2 ∧ j%2 = l%2) ∨
  (i < j ∧ j < k ∧ k = l ∧ i%2 ≠ j%2 ∧ j%2 = k%2))

def term (v : Heights) (i j k l : ℕ) : ℤ :=
  if keep i j k l && v.getD i 0 < v.getD k 0 && v.getD l 0 < v.getD j 0 then
    if (i+j+k+l)%2 = 0 then -1 else 1
  else 0
def upto (n : ℕ) (f : ℕ → ℤ) := ((List.range n).map f).sum
def casson (v : Heights) := upto v.length fun l =>
  upto (l+1) fun k => upto (k+1) fun j => upto (j+1) fun i => term v i j k l

def decks (n : ℕ) :=
  let v := List.range (2*n+1)
  v.permutations'.filter fun u => pass (pass u) == v
def mean (n : ℕ) : ℝ :=
  (((decks n).map casson).sum : ℤ) / ((decks n).length : ℝ)
def meanScale : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    |mean n / ((n : ℝ) * Real.sqrt n) - c| < ε

-- Supporting lemmas
def pos : Deck := [2,5,1,4,0,3,6]
def neg : Deck := [1,4,2,0,5,3,6]
theorem five : (decks 2).length = 91 := by decide +kernel
theorem both : pass (pass pos) = List.range 7 ∧ pass (pass neg) = List.range 7 := by
  decide +kernel
theorem positive : casson pos = 5 := by decide +kernel
theorem negative : casson neg = -1 := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem signedSum : ((decks 2).map casson).sum = 8 := by decide +kernel

end Confluence.Stacks
end
