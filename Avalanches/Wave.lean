import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-275 · Every cell at the first escape?. -/

noncomputable section
namespace Avalanches.Wave

abbrev Pt := ℤ × ℤ
abbrev Field := Pt → ℕ

def inside (n : ℕ) (p : Pt) : Prop := p.1.natAbs ≤ n ∧ p.2.natAbs ≤ n

def incoming (u : Field) (p : Pt) :=
  u (p.1-1,p.2) + u (p.1+1,p.2) + u (p.1,p.2-1) + u (p.1,p.2+1)

-- Least action. Counts vanish outside. Comparison fields may overtopple.
def stabilizes (n b : ℕ) (a u : Field) : Prop :=
  (∀ p, ¬ inside n p → u p = 0) ∧
  ∀ p, inside n p → b + a p + incoming u p ≤ 3 + 4*u p

def odometer (n b : ℕ) (a u : Field) : Prop :=
  stabilizes n b a u ∧ ∀ v, stabilizes n b a v → ∀ p, u p ≤ v p

def center (k : ℕ) : Field := fun p => if p = (0,0) then k else 0

def loss (n : ℕ) (u : Field) : ℕ :=
  let r := (n : ℤ)
  ((List.range (2*n+1)).map fun (i : ℕ) =>
    let x := (i : ℤ)-r
    u (x,r)+u (x,-r)+u (r,x)+u (-r,x)).sum

def event (n b k : ℕ) : Prop :=
  1 ≤ k ∧ ∃ u v, odometer n b (center (k-1)) u ∧ odometer n b (center k) v ∧
    loss n u < loss n v

def index (n b j k : ℕ) : Prop :=
  event n b k ∧ ∃ ts : List ℕ, ts.Nodup ∧ ts.length = j ∧
    ∀ t, t ∈ ts ↔ t ≤ k ∧ event n b t

def edge (n : ℕ) (p : Pt) : Prop :=
  p.1.natAbs = n ∨ p.2.natAbs = n

def wholeSquare : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ k u v, index n 2 1 k ∧ odometer n 2 (center (k-1)) u ∧
      odometer n 2 (center k) v ∧ ∀ p, inside n p →
        u p < v p ∧ (edge n p → v p = u p+1)

-- Supporting lemmas
theorem untouched (n : ℕ) (a u : Field) (p : Pt) (hp : inside n p)
    (h : stabilizes n 2 a u) (hz : u p = 0) : a p + incoming u p ≤ 1 := by
  have hs := h.2 p hp
  omega

theorem firstUnit (n : ℕ) (a u : Field) (p : Pt) (hp : inside n p)
    (h : stabilizes n 2 a u) (hd : 2 ≤ incoming u p) : 1 ≤ u p := by
  have hs := h.2 p hp
  omega

theorem squareSize (n : ℕ) : (2*n+1)^2+8*n+8 = (2*(n+1)+1)^2 := by ring

theorem perimeter (n : ℕ) : 4*(2*n+1) = 8*n+4 := by ring

end Avalanches.Wave
end
