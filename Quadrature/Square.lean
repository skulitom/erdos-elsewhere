import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-180 · One sample per row and column. -/

noncomputable section
namespace Quadrature.Square

abbrev Samples := List (ℝ × ℝ)

def uniform (k : ℕ) : ℝ := if k%2 = 0 then 1/((k : ℝ)+1) else 0

def mixed (s : Samples) (i j : ℕ) := (s.map fun p => p.1^i * p.2^j).sum

def exactTo (d : ℕ) (s : Samples) : Prop :=
  ∀ i j : ℕ, i+j ≤ d → mixed s i j = (s.length : ℝ)*uniform i*uniform j

def permutationRules : Prop :=
  ∃ C : ℕ, ∀ d : ℕ, 1 ≤ d → ∃ s : Samples, 0 < s.length ∧ s.length ≤ C*d^4 ∧
    (s.map Prod.fst).Nodup ∧ (s.map Prod.fst).Perm (s.map Prod.snd) ∧
    (∀ p ∈ s, -1 ≤ p.1 ∧ p.1 ≤ 1) ∧ exactTo d s

-- Supporting lemmas
def trial (t : ℝ) : Samples := [(-3*t,-t),(-t,3*t),(t,-3*t),(3*t,t)]

theorem cross (t : ℝ) : mixed (trial t) 1 1 = 0 := by simp [mixed,trial]; ring

theorem variance (t : ℝ) : mixed (trial t) 2 0 = 20*t^2 := by
  simp [mixed,trial]; ring

theorem cubic (t : ℝ) (h : 15*t^2 = 1) : exactTo 3 (trial t) := by
  intro i j h₁
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with a|a|a|a <;> rcases hj with b|b|b|b <;>
    subst i <;> subst j <;> first | omega | (norm_num [mixed,trial,uniform] <;> linarith)

theorem inside (t : ℝ) (h : 15*t^2 = 1) : -1 ≤ 3*t ∧ 3*t ≤ 1 := by
  constructor <;> nlinarith [sq_nonneg (3*t-1),sq_nonneg (3*t+1)]

end Quadrature.Square
end
