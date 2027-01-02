import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-487 · How cheaply can a picture be changed?. -/

noncomputable section
namespace Contours.Bound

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

def areaLaw : Prop :=
  ∀ n : ℕ, ∀ S : List Site, S ≠ [] → padded n S →
    0 ≤ loss n S ∧ 32*(S.length:ℤ) ≤ (loss n S + 2)^2

-- Supporting lemmas
theorem sharp (m : ℤ) : (8*m-2+2)^2 = 32*(2*m^2) := by ring
theorem excess (h m : ℤ) :
    (2*h+4*m-2+2)^2 - 32*(m*h) = 4*(h-2*m)^2 := by ring
theorem withinFamily (h m : ℤ) : 32*(m*h) ≤ (2*h+4*m-2+2)^2 := by
  have := excess h m
  nlinarith [sq_nonneg (h-2*m)]
theorem sample : (14+2:ℤ)^2 = 32*8 := by decide
theorem colors : (board 2).map color = [0,1,2,3] := by decide +kernel

end Contours.Bound
end
