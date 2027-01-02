import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-486 · Stagger the teeth. -/

noncomputable section
namespace Contours.Combs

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

abbrev Tooth := ℕ × ℕ
def comb (x : ℕ) (l : List Tooth) :=
  (List.range l.length).flatMap fun i =>
    let p := l[i]?.getD (0,0)
    (List.range p.2).map fun j => (x+2*i,p.1+j)
def overlap (p q : Tooth) :=
  min (p.1+p.2) (q.1+1+q.2) - max p.1 (q.1+1)
def estimate (l : List Tooth) : ℤ :=
  ((l.map fun p => 2*p.2+2).sum : ℕ) -
  (2:ℤ) * ((l.zip l.tail).map fun e => overlap e.1 e.2 - 1).sum
def overlapRule : Prop :=
  ∀ n x : ℕ, ∀ l : List Tooth, l ≠ [] → (∀ p ∈ l, 0 < p.2) →
    padded n (comb x l) → loss n (comb x l) = estimate l

-- Supporting lemmas
theorem lined : overlap (4,4) (3,4) = 4 := by decide +kernel
theorem shifted : overlap (4,4) (4,4) = 3 := by decide +kernel
theorem level : estimate [(4,4),(4,4)] = 16 := by decide +kernel
theorem staggered : estimate [(4,4),(3,4)] = 14 := by decide +kernel
theorem shape (m h : ℤ) : m*(2*h+2)-2*(m-1)*(h-1) = 2*h+4*m-2 := by ring

end Contours.Combs
end
