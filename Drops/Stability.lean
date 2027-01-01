import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-142 · Does the cost force the gaps?. -/

noncomputable section
namespace Drops.Stability

abbrev Gaps := List ℝ

def partition (w : Gaps) (n : ℕ) : Prop :=
  w.length = n ∧ w.sum = 1 ∧ ∀ x ∈ w, 0 < x

def cut (u v : Gaps) : Prop :=
  ∃ l r : Gaps, ∃ x y : ℝ, 0 < x ∧ 0 < y ∧
    u = l ++ (x+y) :: r ∧ v = l ++ x :: y :: r

def nested (w : ℕ → Gaps) : Prop :=
  ∀ n : ℕ, 1 ≤ n → partition (w n) n ∧ cut (w n) (w (n+1))

def energy (w : Gaps) := (w.map (fun x => x^2)).sum

open Filter Topology

def model (n : ℕ) :=
  (List.range n).map fun i => Real.log (1 + 1 / ((n:ℝ)+i)) / Real.log 2

def error (u v : Gaps) := (List.zipWith (fun x y => |x-y|) u v).sum

def logarithmicShape : Prop :=
  ∀ w, nested w →
    Tendsto (fun n : ℕ => (n:ℝ) * energy (w n)) atTop (𝓝 (1/(2*(Real.log 2)^2))) →
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∃ u : Gaps,
      u.Perm (w n) ∧ error u (model n) ≤ ε

-- Supporting lemmas
theorem mass {u v : Gaps} (h : cut u v) : u.sum = v.sum := by
  obtain ⟨l,r,x,y,_,_,rfl,rfl⟩ := h
  simp only [List.sum_append,List.sum_cons]
  ring

theorem decrease {u v : Gaps} (h : cut u v) : energy v < energy u := by
  obtain ⟨l,r,x,y,hx,hy,rfl,rfl⟩ := h
  simp only [energy,List.map_append,List.map_cons,List.sum_append,List.sum_cons]
  nlinarith [mul_pos hx hy]

theorem midpoint (x y : ℝ) : 2*x*y ≤ (x+y)^2/2 := by nlinarith [sq_nonneg (x-y)]

theorem dyadic_peak (t : ℝ) : (1+t)*(1-t/2) ≤ 9/8 := by
  nlinarith [sq_nonneg (t-1/2)]

end Drops.Stability
end
