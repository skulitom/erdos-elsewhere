import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-084 · Turn them together. -/

noncomputable section
namespace Tiles.Rounds

abbrev Cell (n : ℕ) := Fin n × Fin n
abbrev Cover (n : ℕ) := Cell n → Cell n

def adjacent {n : ℕ} (u v : Cell n) : Prop :=
  (u.1 = v.1 ∧ (u.2.val+1 = v.2.val ∨ v.2.val+1 = u.2.val)) ∨
  (u.2 = v.2 ∧ (u.1.val+1 = v.1.val ∨ v.1.val+1 = u.1.val))

def tiled {n : ℕ} (p : Cover n) : Prop :=
  ∀ u, p (p u) = u ∧ adjacent u (p u)

def horizontal {n : ℕ} (p : Cover n) (u : Cell n) := decide (u.1 = (p u).1)

abbrev Place := ℕ × ℕ

def inside {n : ℕ} (a : Place) (u : Cell n) : Prop :=
  a.1 ≤ u.1.val ∧ u.1.val ≤ a.1+1 ∧ a.2 ≤ u.2.val ∧ u.2.val ≤ a.2+1

def flippable {n : ℕ} (p : Cover n) (a : Place) : Prop :=
  a.1+1 < n ∧ a.2+1 < n ∧ ∀ u, inside a u → inside a (p u)

def roundOK {n : ℕ} (p q : Cover n) : Prop :=
  tiled p ∧ tiled q ∧ ∃ S : Place → Prop,
    (∀ a, S a → flippable p a ∧ flippable q a) ∧
    (∀ a b u, S a → S b → inside a (u : Cell n) → inside b u → a = b) ∧
    (∀ a, S a → ∀ u, inside a u → horizontal q u ≠ horizontal p u) ∧
    (∀ u, (∀ a, S a → ¬ inside a u) → q u = p u)

def reach {n : ℕ} (p : Cover n) : ℕ → Cover n → Prop
  | 0, q => q = p
  | d+1, q => ∃ r, reach p d r ∧ roundOK r q

def diameter : Prop :=
  ∀ n : ℕ, 0 < n →
    (∀ p q : Cover (2*n), tiled p → tiled q → reach p (4*n-3) q) ∧
    ∃ p q : Cover (2*n), tiled p ∧ tiled q ∧ ¬reach p (4*n-4) q

-- Supporting lemmas
theorem repeat_cover {n : ℕ} {p : Cover n} (h : tiled p) : roundOK p p := by
  refine ⟨h,h,fun _ => False,?_,?_,?_,?_⟩
  · intro a ha; contradiction
  · intro a b u ha; contradiction
  · intro a ha; contradiction
  · intro u _; rfl

theorem pad {n k : ℕ} {p q : Cover n} (h : reach p k q) (h' : tiled q) :
    reach p (k+1) q := ⟨q,h,repeat_cover h'⟩

theorem start {n : ℕ} (p : Cover n) : reach p 0 p := rfl

theorem endpoints {n : ℕ} {p q : Cover n} (h : roundOK p q) :
    tiled p ∧ tiled q := ⟨h.1,h.2.1⟩

end Tiles.Rounds
end
