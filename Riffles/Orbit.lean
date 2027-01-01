import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-235 · A single tour through the deck. -/

noncomputable section
namespace Riffles.Orbit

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

def tours (n : ℕ) := ((decks n).filter fun p => (lengths p).length == 1).length

def tourLimit : Prop :=
  ∀ m : ℕ, 0 < m → ∃ N : ℕ, ∀ n ≥ N,
    m*n*tours n < (2*m+1)*(decks n).length ∧
    2*m*(decks n).length < m*n*tours n + (decks n).length

-- Supporting lemmas
theorem one : tours 1 = 1 := by decide +kernel
theorem two : tours 2 = 1 := by decide +kernel
theorem three : tours 3 = 2 := by decide +kernel
theorem four : tours 4 = 5 ∧ (decks 4).length = 14 := by decide +kernel

end Riffles.Orbit
end
