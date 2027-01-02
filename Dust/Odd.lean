import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-! EE-413 · Why skip every second bin count?. -/

noncomputable section
namespace Dust.Odd

-- f i is n times the integral of the quantile on [0,i/n].
def primitive (n : ℕ) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = (n:ℝ)/2 ∧ ∀ i : ℕ, i < n →
    f i = if 2*i < n then f (2*i) / 6 else
      (n:ℝ)/12 + ((2*i-n:ℕ):ℝ)/3 + f (2*i-n) / 6
def center (f : ℕ → ℝ) (i : ℕ) := f (i+1) - f i
def cost (n : ℕ) (f : ℕ → ℝ) : ℝ :=
  3*(n:ℝ)/8 - ((List.range n).map fun i => (center f i)^2).sum

def oddDescent : Prop :=
  ∀ k : ℕ, ∀ f g, primitive (2*k+1) f → primitive (2*k+3) g →
    cost (2*k+3) g < cost (2*k+1) f

-- Supporting lemmas
theorem one (f : ℕ → ℝ) (h : primitive 1 f) : cost 1 f = 1/8 := by
  norm_num [cost, List.range_succ, center, h.1, h.2.1]
theorem values (f : ℕ → ℝ) (h : primitive 3 f) : f 1 = 1/10 ∧ f 2 = 3/5 := by
  have a := h.2.2 1 (by decide)
  have b := h.2.2 2 (by decide)
  norm_num at a b
  constructor <;> linarith
theorem three (f : ℕ → ℝ) (h : primitive 3 f) : cost 3 f = 11/200 := by
  obtain ⟨u,v⟩ := values f h
  norm_num [cost, List.range_succ, center, h.1, h.2.1, u, v]
theorem firstStep (f g : ℕ → ℝ) (h : primitive 1 f) (j : primitive 3 g) :
    cost 3 g < cost 1 f := by rw [one _ h, three _ j]; norm_num

end Dust.Odd
end
