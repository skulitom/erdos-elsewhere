import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-234 · When the last columns stop changing. -/

noncomputable section
namespace Riffles.Tail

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

def T (n j : ℕ) := ((decks n).filter fun p => (lengths p).length+j == n).length

def stableTail : Prop :=
  ∀ j : ℕ, 1 ≤ j → T (3*j-1) j < T (3*j) j ∧ ∀ n ≥ 3*j, T (n+1) j = T n j

-- Supporting lemmas
theorem before : T 2 1 = 1 := by decide +kernel
theorem hit : T 3 1 = 2 := by decide +kernel
theorem flat : T 4 1 = T 3 1 := by decide +kernel

theorem forcedPairs (n j t u : ℕ) (hc : t+u+j = n) (hs : 2*t+3*u ≤ 2*n) :
    n ≤ t+3*j := by omega

end Riffles.Tail
end
