import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-057 · The fewest possible outcomes. -/

noncomputable section
namespace Couplings.Sparse

abbrev Joint := ℕ → ℕ → ℝ

def cells (n : ℕ) : List (ℕ × ℕ) :=
  (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)

def mass (n : ℕ) (w : Joint) (test : ℕ → ℕ → Bool) : ℝ :=
  ((cells n).map fun z => if test z.1 z.2 then w z.1 z.2 else 0).sum

/-- Weights are in units of 1/(n(2n-1)). Only indices below n are used. -/
def flat (n : ℕ) (w : Joint) : Prop :=
  (∀ i < n, ∀ j < n, 0 ≤ w i j) ∧
  (∀ i < n, ((List.range n).map (w i)).sum = 2*(n:ℝ)-1) ∧
  (∀ j < n, ((List.range n).map fun i => w i j).sum = 2*(n:ℝ)-1) ∧
  (∀ s < 2*n-1, mass n w (fun i j => i+j == s) = n)

def support (n : ℕ) (w : Joint) : ℕ :=
  ((cells n).filter fun z => decide (0 < w z.1 z.2)).length

def dyadicSupport : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ((∃ w : Joint, flat n w ∧ support n w = 3*n-2) ↔ ∃ r : ℕ, n = 2^r)

-- Supporting lemmas
theorem cannot_double (n : ℕ) (x y : ℝ) (hx : ↑n ≤ x) (hy : ↑n ≤ y) :
    2*(n:ℝ)-1 < x+y := by linarith

theorem count_lower (n u z : ℕ) (hu : u ≤ n) (hz : u + 2*(2*n-1-u) ≤ z) :
    3*n-2 ≤ z := by omega

theorem equality_count (n u : ℕ) (hn : 2 ≤ n) (hu : u ≤ n)
    (hz : u + 2*(2*n-1-u) ≤ 3*n-2) : u = n := by omega

theorem support_two : support 2 (fun i j => if i = j then 2 else 1) = 4 := by
  norm_num [support, cells, List.range_succ]

end Couplings.Sparse
end
