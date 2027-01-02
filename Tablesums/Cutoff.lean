import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-531 · A threshold at 815. -/

noncomputable section
namespace Tablesums.Cutoff

-- Each branch records the column capacities remaining after a row of total r.
def choices : List ℕ → ℕ → List (List ℕ)
  | [], r => if r = 0 then [[]] else []
  | c::cs, r => (List.range (min c r+1)).flatMap fun j =>
    (choices cs (r-j)).map fun w => (c-j)::w

def paths (r : ℕ) : ℕ → List ℕ → ℕ → ℕ
  | 0, v, t => if t = 0 ∧ v.sum = 0 then 1 else 0
  | i+1, v, t => ((choices v r).map fun w =>
    let x := v[i]?.getD 0 - w[i]?.getD 0
    if x ≤ t then paths r i w (t-x) else 0).sum

def count (n r t : ℕ) := paths r n (List.replicate n r) t

-- The margin k is large enough to support any balanced set of k off-diagonal units.
def B (n k : ℕ) := count n k (n*k-k)
def dip (n k : ℕ) := (B n k)^2 < B n (k-1)*B n (k+1)
def D : ℕ → ℕ
  | 0 => 1
  | 1 => 0
  | k+2 => (k+1)*(D (k+1)+D k)

def changeover : Prop :=
  ∃ N : ℕ → ℕ, (∀ k, 7 ≤ k → k%2 = 1 → k < N k ∧
    ∀ n : ℕ, k ≤ n → (dip n k ↔ N k ≤ n)) ∧
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → k%2 = 1 →
      |((((k:ℝ)+1)*D k/(2*k+4) - N k)/(k:ℝ)^2) - 1/4| < ε

-- Supporting lemmas
theorem degreeBound (k a b : ℕ) (h : a ≤ b) (e : a+b = k) : 2*a ≤ k := by omega
theorem small : D 7 = 1854 ∧ D 9 = 133496 := by decide +kernel
theorem leading : (7+1)*D 7 = (2*7+4)*824 := by decide +kernel
theorem next : (9+1)*D 9 = (2*9+4)*60680 := by decide +kernel
theorem correction : (824-815:ℝ)/7^2 = 9/49 := by norm_num

end Tablesums.Cutoff
end
