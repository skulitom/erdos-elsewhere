import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-144 · One mark can move. -/

noncomputable section
namespace Drops.Rolling

abbrev Gaps := List ℝ

def partition (w : Gaps) (n : ℕ) : Prop :=
  w.length = n ∧ w.sum = 1 ∧ ∀ x ∈ w, 0 < x

def energy (w : Gaps) := (w.map (fun x => x^2)).sum

def rotate (u v : Gaps) : Prop := ∃ a b : Gaps, u = a ++ b ∧ v = b ++ a

def rebuild (u v : Gaps) : Prop :=
  ∃ x y a b c : ℝ, ∃ t : Gaps, rotate u (x::y::t) ∧
    rotate v (a::b::c::t) ∧ x+y = a+b+c

def twoForThree : Prop :=
  ∀ w : ℕ → Gaps, (∀ n ≥ 2, partition (w n) n ∧ rebuild (w n) (w (n+1))) →
    ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, 2 ≤ n ∧
      1 / (6 * (Real.log (3/2))^2) - ε ≤ (n:ℝ) * energy (w n)

-- Supporting lemmas
theorem cyclic_sum {u v : Gaps} (h : rotate u v) : u.sum = v.sum := by
  obtain ⟨a,b,rfl,rfl⟩ := h
  simp [add_comm]

theorem same_total {u v : Gaps} (h : rebuild u v) : u.sum = v.sum := by
  obtain ⟨x,y,a,b,c,t,hu,hv,e⟩ := h
  rw [cyclic_sum hu,cyclic_sum hv]
  simp only [List.sum_cons]
  linarith

theorem old_pair (x y : ℝ) : x^2+y^2 = (x+y)^2/2+(x-y)^2/2 := by ring

theorem new_triple (a b c : ℝ) : (a+b+c)^2/3 ≤ a^2+b^2+c^2 := by
  nlinarith [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (b-c)]

end Drops.Rolling
end
