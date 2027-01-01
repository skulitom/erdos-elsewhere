import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum

/-! EE-056 · How close can two fair dice stay?. -/

noncomputable section
namespace Couplings.Radius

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

def close (n d : ℕ) (w : Joint) : Prop :=
  ∀ i < n, ∀ j < n, 0 < w i j → i ≤ j+d ∧ j ≤ i+d

def bandPossible : Prop :=
  ∀ n d : ℕ, 2 ≤ n → 1 ≤ d → n ≤ 2*d*(d-1)+2 →
    ∃ w : Joint, flat n w ∧ close n d w

-- Supporting lemmas
theorem middle_cut (u v : ℝ) : |u| + |v| = max |u+v| |u-v| := by
  simp only [abs_eq_max_neg, max_def]
  split_ifs <;> linarith

def two : Joint := fun i j => if i = j then 2 else 1

theorem two_flat : flat 2 two := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i _ j _
    unfold two
    split <;> norm_num
  · intro i hi
    interval_cases i <;> norm_num [two, List.range_succ]
  · intro i hi
    interval_cases i <;> norm_num [two, List.range_succ]
  · intro s hs
    interval_cases s <;> norm_num [mass, cells, two, List.range_succ]

theorem two_close : close 2 1 two := by
  intro i hi j hj _
  omega

end Couplings.Radius
end
