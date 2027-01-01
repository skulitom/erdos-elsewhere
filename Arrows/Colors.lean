import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-091 · Red, blue, red, blue. -/

noncomputable section
namespace Arrows.Colors

abbrev Arrow := ℝ × ℝ
abbrev Walk := List Arrow

def sq (v : Arrow) := v.1^2 + v.2^2

def closed (v : Walk) : Prop := v.sum = (0,0) ∧ ∀ a ∈ v, sq a ≤ 1

def atStep (v : Walk) (i : ℕ) := (v.take i).sum

def weave : Walk → Walk → Walk
  | r :: rs, b :: bs => r :: b :: weave rs bs
  | _, _ => []

def alternatingWalk : Prop :=
  ∀ r b : Walk, r.length = b.length → closed (r ++ b) →
    ∃ u v : Walk, u.Perm r ∧ v.Perm b ∧
      ∀ i ≤ (weave u v).length, sq (atStep (weave u v) i) ≤ 2

-- Supporting lemmas
theorem first_pair (r b : Arrow) (rs bs : Walk) :
    atStep (weave (r :: rs) (b :: bs)) 2 = r+b := by simp [atStep, weave]

theorem orthogonal (a b : ℝ) (ha : a^2 = 1) (hb : b^2 = 1) :
    sq (((a,0) : Arrow) + (0,b)) = 2 := by
  norm_num [sq,ha,hb]

theorem weave_length (r b : Walk) (h : r.length = b.length) :
    (weave r b).length = 2*r.length := by
  induction r generalizing b with
  | nil => cases b <;> simp [weave]
  | cons a r ih =>
    cases b with
    | nil => simp at h
    | cons x b =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [weave, List.length_cons, ih b h]
      omega

theorem total (r b : Walk) (h : r.length = b.length) :
    (weave r b).sum = r.sum + b.sum := by
  induction r generalizing b with
  | nil => cases b <;> simp_all [weave]
  | cons a r ih =>
    cases b with
    | nil => simp at h
    | cons x b =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [weave, List.sum_cons, ih b h]
      ac_rfl

end Arrows.Colors
end
