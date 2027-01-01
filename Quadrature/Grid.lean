import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-178 · One more subinterval. -/

noncomputable section
namespace Quadrature.Grid

abbrev Rule := List (ℝ × ℝ)

def moment (r : Rule) (k : ℕ) := (r.map fun z => z.2*z.1^k).sum

def exactTo (d : ℕ) (r : Rule) : Prop :=
  ∀ k ≤ d, (k+1 : ℝ)*moment r k = if k%2 = 0 then 1 else 0

def site (n i : ℕ) : ℝ := 2*(i : ℝ)/n-1

def works (n d : ℕ) (removed : List ℕ) : Prop :=
  ∃ r : Rule, exactTo d r ∧ ∀ z ∈ r, 0 ≤ z.2 ∧
    ∃ i ≤ n, i ∉ removed ∧ z.1 = site n i

def oneMore : Prop :=
  ∀ n d : ℕ, 1 ≤ n → works n d [] → works (n+1) d []

-- Supporting lemmas
theorem sameSite (n i a : ℕ) (h : 0 < a) : site (a*n) (a*i) = site n i := by
  have ha : (a : ℝ) ≠ 0 := by exact_mod_cast h.ne'
  unfold site
  push_cast
  rw [← mul_assoc,mul_comm (2:ℝ) (a:ℝ),mul_assoc,mul_div_mul_left _ _ ha]

theorem refinement (n d a : ℕ) (h : 0 < a) (g : works n d []) : works (a*n) d [] := by
  rcases g with ⟨r,e,p⟩
  refine ⟨r,e,?_⟩
  intro z hz
  obtain ⟨pos,i,b,_,u⟩ := p z hz
  exact ⟨pos,a*i,Nat.mul_le_mul_left a b,by simp,u.trans (sameSite n i a h).symm⟩

theorem simpson : exactTo 3 [(-1,1/6),(0,2/3),(1,1/6)] := by
  intro k hk
  have : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases this with h|h|h|h <;> subst k <;> norm_num [moment]

end Quadrature.Grid
end
