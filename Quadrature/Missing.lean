import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-179 · Which sites hurt most?. -/

noncomputable section
namespace Quadrature.Missing

abbrev Rule := List (ℝ × ℝ)

def moment (r : Rule) (k : ℕ) := (r.map fun z => z.2*z.1^k).sum

def exactTo (d : ℕ) (r : Rule) : Prop :=
  ∀ k ≤ d, (k+1 : ℝ)*moment r k = if k%2 = 0 then 1 else 0

def site (n i : ℕ) : ℝ := 2*(i : ℝ)/n-1

def works (n d : ℕ) (removed : List ℕ) : Prop :=
  ∃ r : Rule, exactTo d r ∧ ∀ z ∈ r, 0 ≤ z.2 ∧
    ∃ i ≤ n, i ∉ removed ∧ z.1 = site n i

def edgeWorst : Prop :=
  ∀ n d t : ℕ, 1 ≤ n → t ≤ n → works n d (List.range t) →
    ∀ bad : List ℕ, bad.Nodup → bad.length = t → (∀ i ∈ bad, i ≤ n) → works n d bad

-- Supporting lemmas
theorem barrier (x u : ℝ) (h : u ≤ x) (h' : x ≤ 1) :
    0 ≤ -x^2+(1+u)*x-u := by nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr h')]

theorem limit (n t : ℕ) (hn : 0 < n) (h : site n t ≤ -1/3) : 3*t ≤ n := by
  have hp : 0 < (n : ℝ) := by exact_mod_cast hn
  unfold site at h
  have z : 2*(t : ℝ)/n ≤ 2/3 := by linarith
  have e := (div_le_iff₀ hp).mp z
  have : 3*(t : ℝ) ≤ n := by linarith
  exact_mod_cast this

theorem edgePair : exactTo 2 [(-1/3,3/4),(1,1/4)] := by
  intro k hk
  have : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases this with h|h|h <;> subst k <;> norm_num [moment]

theorem cubic : exactTo 3 [(-3/5,11/24),(-1/5,1/24),(1/5,1/24),(3/5,11/24)] := by
  intro k hk
  have : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases this with h|h|h|h <;> subst k <;> norm_num [moment]

end Quadrature.Missing
end
