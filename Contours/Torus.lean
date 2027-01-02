import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Sublists
import Mathlib.Tactic.NormNum

/-! EE-488 · Random erasures on a torus. -/

noncomputable section
namespace Contours.Torus

open scoped Classical
abbrev Site := ℕ × ℕ
def board (n : ℕ) := (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)
def color (p : Site) := 2*(p.1%2)+p.2%2
def mark (c : ℕ) (S : List Site) (p : Site) : Bool := (color p == c) != S.contains p
def nextTo (wrap : Bool) (n i j : ℕ) :=
  j = i+1 ∨ (wrap = true ∧ i+1 = n ∧ j = 0)
def arrow (w : Bool) (n : ℕ) (u v : Site) :=
  (nextTo w n u.1 v.1 ∧ (u.2 = v.2 ∨ nextTo w n v.2 u.2)) ∨
  (u.1 = v.1 ∧ nextTo w n u.2 v.2)
inductive Connected (w : Bool) (n : ℕ) (f : Site → Bool) (p : Site) : Site → Prop where
  | self : Connected w n f p p
  | hop {u v} : Connected w n f p u → v ∈ board n → f u = f v →
      (arrow w n u v ∨ arrow w n v u) → Connected w n f p v

def leader (w : Bool) (n : ℕ) (f : Site → Bool) (p : Site) :=
  ((board n).filter fun q => decide (Connected w n f p q)).headD p
def regions (w : Bool) (n : ℕ) (f : Site → Bool) :=
  ((board n).map (leader w n f)).eraseDups.length

def term (p : ℝ) (a b : ℕ) := p^a * (1-p)^b
def average (n : ℕ) (p : ℝ) :=
  ((board n).sublists.map fun S =>
    (regions true n (mark 0 S) : ℝ) * term p S.length (n*n-S.length)).sum
def independentNoise : Prop :=
  ∀ n : ℕ, 4 ≤ n → n%2 = 0 → ∀ p q : ℝ, 0 ≤ p → p < q → q ≤ 1/2 →
    average n q < average n p

-- Supporting lemmas
theorem symmetry (p : ℝ) (a b : ℕ) : term (1-p) b a = term p a b := by
  unfold term
  rw [show 1-(1-p) = p by ring, mul_comm]
theorem fixed : (26096:ℝ)/11440 < 29442/12870 := by norm_num
theorem seam : arrow true 4 (3,1) (0,1) :=
  Or.inl ⟨Or.inr ⟨rfl,rfl,rfl⟩,Or.inl rfl⟩
theorem midpoint (p : ℝ) : 1/4-p*(1-p) = (p-1/2)^2 := by ring

end Contours.Torus
end
