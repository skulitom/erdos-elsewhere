import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-574 · Do the two worst coefficients move together? -/

noncomputable section
namespace Bernstein.Directions

-- k! times the degree-k coefficient of (1-z)^i (1+z)^(n-i).
def pair (t : ℤ) (n : ℕ) : ℕ → ℤ × ℤ
  | 0 => (1,t)
  | k+1 =>
    let P := pair t n k
    (P.2,t*P.2-((k:ℤ)+1)*((n:ℤ)-k)*P.1)

def raw (k n i : ℕ) := (pair ((n:ℤ)-2*i) n k).1

def leftmost (k n : ℕ) :=
  (List.range (n/2+1)).foldl (fun j i =>
    if raw k n i < raw k n j then i else j) 0

def offset (k n : ℕ) : ℤ := n - 2*(leftmost k n : ℤ)

def delta (k n : ℕ) := offset k (n+1) - offset k n

def score (N : ℕ) : ℤ :=
  ((List.range (N-5)).map fun i =>
    if 0 < delta 4 (i+6) * delta 6 (i+6) then (1:ℤ) else -1).sum

def synchrony : Prop := ∀ N : ℕ, 6 ≤ N → score N ^ 2 ≤ 9*(N:ℤ)

-- Supporting lemmas
theorem sixth : delta 6 6 = 1 := by decide +kernel
theorem fourth : delta 4 6 = 1 := by decide +kernel
theorem split : delta 4 7 * delta 6 7 = -1 := by decide +kernel
theorem narrow : score 10 = 1 := by decide +kernel
theorem barrier : 4*60^2 > 25*473 ∧ 60^2 ≤ 9*473 := by decide
theorem sextic (x : ℤ) (n : ℕ) :
    (pair x n 6).1 = x^6 - (15*(n:ℤ)-40)*x^4 +
      (45*(n:ℤ)^2-210*n+184)*x^2 - 15*n*((n:ℤ)-2)*((n:ℤ)-4) := by
  simp [pair]
  ring

end Bernstein.Directions
end
