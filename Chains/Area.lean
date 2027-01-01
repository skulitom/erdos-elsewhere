import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-073 · How much area can change?. -/

noncomputable section
namespace Chains.Area

abbrev Vec := ℕ × ℕ
abbrev Path := List Vec

def det (u v : Vec) : ℤ := (u.1 : ℤ)*v.2 - (u.2 : ℤ)*v.1

def valid (n : ℕ) (p : Path) : Prop :=
  (p.map Prod.fst).sum = n ∧ (p.map Prod.snd).sum = n ∧
  (∀ u ∈ p, 0 < u.1 ∧ 0 < u.2) ∧ p.Pairwise (fun u v => 0 < det u v)

def longest (n : ℕ) (p : Path) : Prop :=
  valid n p ∧ ∀ q : Path, valid n q → q.length ≤ p.length

def twice : Path → ℤ
  | [] => 0
  | u :: us => (us.map (det u)).sum + twice us

def areaWindow : Prop :=
  ∀ n : ℕ, 0 < n → ∀ p q : Path, longest n p → longest n q →
    (twice p - twice q).natAbs ^ 3 ≤ 8 * n^5

-- Supporting lemmas
theorem swap_det (u v : Vec) : det v u = -det u v := by simp [det]; ring

theorem area_two (u v : Vec) : twice [u,v] = det u v := by simp [twice]

theorem narrow : twice [(2,1),(3,2),(1,1),(2,3),(1,2)] = 22 := by decide +kernel

theorem wide : twice [(4,1),(2,1),(1,1),(1,2),(1,4)] = 44 := by decide +kernel

theorem reflected_cost (a p : ℕ) (h : a ≤ p) : a+(p-a) = p ∧ (p-a)+a = p := by omega

end Chains.Area
end
