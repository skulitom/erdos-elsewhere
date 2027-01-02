import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-485 · Three widths of a patch. -/

noncomputable section
namespace Contours.Strips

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

def sumRegions (n : ℕ) (S : List Site) :=
  ((List.range 4).map fun c => regions false n (mark c S)).sum
def loss (n : ℕ) (S : List Site) : ℤ :=
  (sumRegions n [] : ℤ) - sumRegions n S
def padded (n : ℕ) (S : List Site) :=
  S.Nodup ∧ ∀ p ∈ S, 3 ≤ p.1 ∧ p.1+3 < n ∧ 3 ≤ p.2 ∧ p.2+3 < n

def patch (a b u v i j : ℕ) :=
  ((List.range (a+1)).flatMap fun x => ((List.range (b+1)).filter fun y =>
    decide (u ≤ x+y ∧ x+y+v ≤ a+b)).map fun y => (i+x,j+y))
def prediction (a b u v : ℕ) : ℤ := 2*(2*(a:ℤ)+2*b-u-v)+2
def stripLaw : Prop :=
  ∀ n a b u v i j : ℕ, 1 ≤ a → 1 ≤ b → u ≤ min a b → v ≤ min a b →
    u+v < a+b → padded n (patch a b u v i j) →
    loss n (patch a b u v i j) = prediction a b u v

-- Supporting lemmas
theorem diagonal : arrow false 7 (2,3) (3,2) :=
  Or.inl ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩
theorem seven : (patch 2 2 1 1 3 3).length = 7 := by decide +kernel
theorem hexagon (r : ℕ) : prediction (2*r) (2*r) r r = 12*(r:ℤ)+2 := by
  unfold prediction
  push_cast
  ring
theorem triangle (a : ℕ) : prediction a a 0 a = 6*(a:ℤ)+2 := by
  unfold prediction
  push_cast
  ring

end Contours.Strips
end
