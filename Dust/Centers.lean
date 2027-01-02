import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-! EE-415 · Paying to stay on the dust. -/

noncomputable section
namespace Dust.Centers

-- f i is n times the integral of the quantile on [0,i/n].
def primitive (n : ℕ) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = (n:ℝ)/2 ∧ ∀ i : ℕ, i < n →
    f i = if 2*i < n then f (2*i) / 6 else
      (n:ℝ)/12 + ((2*i-n:ℕ):ℝ)/3 + f (2*i-n) / 6
def center (f : ℕ → ℝ) (i : ℕ) := f (i+1) - f i
def cost (n : ℕ) (f : ℕ → ℝ) : ℝ :=
  3*(n:ℝ)/8 - ((List.range n).map fun i => (center f i)^2).sum

def level : ℕ → ℝ → Prop
  | 0, x => 0 ≤ x ∧ x ≤ 1
  | d+1, x => level d (3*x) ∨ level d (3*x-2)
def inside (x : ℝ) := ∀ d, level d x
def possible (n : ℕ) (f : ℕ → ℝ) (c : ℝ) :=
  ∃ y : ℕ → ℝ, (∀ i, i < n → inside (y i)) ∧
    cost n f + ((List.range n).map fun i => (y i - center f i)^2).sum ≤ c * cost n f
def bound (c : ℝ) := ∀ n : ℕ, 0 < n → ∀ f, primitive n f → possible n f c
def sharpPenalty : Prop := bound (17/9) ∧ ∀ c, bound c → (17:ℝ)/9 ≤ c

-- Supporting lemmas
theorem firstGap (x : ℝ) (h : inside x) : x ≤ 1/3 ∨ 2/3 ≤ x := by
  have a := h 1
  simp only [level] at a
  rcases a with a|a
  · left; linarith
  · right; linarith
theorem midpoint (x : ℝ) (h : inside x) : 1/36 ≤ (x-1/2)^2 := by
  rcases firstGap x h with h|h
  · nlinarith [sq_nonneg (x-1/3)]
  · nlinarith [sq_nonneg (x-2/3)]
theorem endpoint (d : ℕ) : level d 1 := by
  induction d with
  | zero => norm_num [level]
  | succ d ih =>
    right
    convert ih using 1
    norm_num
theorem third : inside (1/3) := by
  intro d
  cases d with
  | zero => norm_num [level]
  | succ d =>
    left
    rw [show (3:ℝ)*(1/3) = 1 by norm_num]
    exact endpoint d
theorem price : (1:ℝ)/8 + (1/3-1/2)^2 = 11/9 * (1/8) := by norm_num

end Dust.Centers
end
