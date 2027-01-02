import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-573 · Is the largest discrepancy always at zero? -/

noncomputable section
namespace Bernstein.Quartic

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

def low (k n : ℕ) := raw k n (leftmost k n)

def liftBy (k n : ℕ) : ℝ := -(low k n : ℝ) / raw k n 0

def scaled (n : ℕ) : ℝ := (6*n + 18 - (n:ℝ)^3 * liftBy 4 n) / 12

def hits (N : ℕ) (z : ℝ) :=
  ((List.range (N-3)).filter fun i => decide (scaled (i+4) ≤ z^2)).length

def edgeDiscrepancy : Prop :=
  ∀ N : ℕ, 4 ≤ N → ∀ z : ℝ, 0 ≤ z → z ≤ 1 →
    |(hits N z : ℝ) - ((N:ℝ)-3)*z| ≤ hits N 0

-- Supporting lemmas
theorem quartic (x : ℤ) (n : ℕ) :
    (pair x n 4).1 = (x^2-3*n+4)^2 - 6*(n:ℤ)^2 + 18*n - 16 := by
  simp [pair]
  ring
theorem first : low 4 4 = -24 := by decide +kernel
theorem next : low 4 7 = -120 := by decide +kernel
theorem eighth : low 4 8 = -240 := by decide +kernel
theorem right : raw 4 8 0 = 1680 := by decide +kernel

end Bernstein.Quartic
end
