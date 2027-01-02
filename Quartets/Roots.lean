import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-516 · Do the team counts have only real zeros? -/

noncomputable section
namespace Quartets.Roots

inductive Tree where
  | tip
  | fork (l r : Tree)
open Tree

def n : Tree → ℕ
  | tip => 1
  | fork l r => n l + n r

def grow : ℕ → ℕ → Tree
  | 0, _ => tip
  | k+1, m => if m ≤ 1 then tip else fork (grow k (m/2)) (grow k (m-m/2))

def evenTree (m : ℕ) := grow m m
def pairs (m : ℕ) := m*(m-1)/2

def cross (a b : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => cross a b k * pairs (a-2*k) * pairs (b-2*k) / (k+1)

def pack : Tree → ℕ → ℕ
  | tip, k => if k = 0 then 1 else 0
  | fork l r, k =>
    ((List.range (k+1)).map fun i =>
      ((List.range (k-i+1)).map fun j =>
        pack l i * pack r j * cross (n l-4*i) (n r-4*j) (k-i-j)).sum).sum

def value (t : Tree) (x : ℝ) :=
  ((List.range (n t / 4 + 1)).map fun k => (pack t k : ℝ)*x^k).sum
def negativeZeros : Prop :=
  ∀ t : Tree, ∃ ws : List ℝ, (∀ w ∈ ws, 0 < w) ∧
    ∀ x : ℝ, value t x = (ws.map fun w => 1+w*x).foldr (· * ·) 1

-- Supporting lemmas
theorem atLeaf (x : ℝ) : value tip x = 1 := by
  simp [value, n, show List.range 1 = [0] from rfl, pack]
theorem factor (a b x : ℝ) :
    (1+a*x)*(1+b*x) = 1+(a+b)*x+a*b*x^2 := by ring
theorem necessary (a b : ℝ) : 0 ≤ (a+b)^2 - 4*(a*b) := by
  nlinarith [sq_nonneg (a-b)]
theorem coefficients :
    pack (evenTree 8) 0 = 1 ∧ pack (evenTree 8) 1 = 38 ∧ pack (evenTree 8) 2 = 19 := by
  decide +kernel
theorem simple : 4*19 < (38:ℕ)^2 := by decide

end Quartets.Roots
end
