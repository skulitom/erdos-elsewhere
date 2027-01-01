import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-233 · A ceiling for every cycle type. -/

noncomputable section
namespace Riffles.Types

abbrev Deck := List ℕ

-- The top line is indexed from zero. A plays n, ..., 2n-1. B plays 0, ..., n-1.
def deal (n : ℕ) : ℕ → ℕ → ℕ → List Deck
  | 0, _, _ => [[]]
  | k+1, a, b =>
    (if a < n then (deal n k (a+1) b).map ((n+a) :: ·) else []) ++
    (if b < a then (deal n k a (b+1)).map (b :: ·) else [])

def decks (n : ℕ) := deal n (2*n) 0 0

-- Return a cycle length only at its smallest label.
def visit (p : Deck) (i : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 0
  | k+1, j, t =>
    let u := p[j]?.getD 0
    if u < i then 0 else if u = i then t+1 else visit p i k u (t+1)

def lengths (p : Deck) : List ℕ :=
  ((List.range p.length).map fun i => visit p i p.length i 0).filter (· != 0)

def peak (n : ℕ) : Deck → ℕ → ℕ
  | [], h => h
  | x::xs, h => max h (peak n xs (if x < n then h-1 else h+1))

def lowCeiling : Prop :=
  ∀ (n : ℕ) (parts : List ℕ), parts.sum = 2*n → (∀ i ∈ parts, 2 ≤ i) →
    ∃ p ∈ decks n, (lengths p).Perm parts ∧ peak n p 0 ≤ parts.length+1

-- Supporting lemmas
def sample : Deck := [4,5,0,6,1,2,7,3]
theorem legal : sample ∈ decks 4 := by decide +kernel
theorem split : lengths sample = [5,3] := by decide +kernel
theorem height : peak 4 sample 0 = 2 := by decide +kernel
theorem obstruction :
    ((decks 3).filter fun p => peak 3 p 0 == 1).map lengths = [[3,3]] := by decide +kernel
theorem escape : lengths [3,4,0,1,5,2] = [6] := by decide +kernel

end Riffles.Types
end
