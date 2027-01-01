import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-273 · The shrinking spill. -/

noncomputable section
namespace Avalanches.Escapes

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

def spillSize : Prop :=
  ∀ n j : ℕ, 1 ≤ j → 2*j ≤ n →
    ∃ k u v, index n 3 j k ∧ odometer n 3 (center (k-1)) u ∧
      odometer n 3 (center k) v ∧ loss n v = loss n u + 4*(2*n+3-2*j)

-- Supporting lemmas
theorem unique (n b : ℕ) (a u v : Field)
    (hu : odometer n b a u) (hv : odometer n b a v) : u = v := by
  funext p
  exact Nat.le_antisymm (hu.2 v hv.1 p) (hv.2 u hu.1 p)

theorem first (n : ℕ) (u : Field) (h : odometer n 3 (center 1) u) :
    1 ≤ u (0,0) := by
  have a := h.1.2 (0,0) (by simp [inside])
  simp [center] at a ⊢
  omega

theorem increment (n j : ℤ) :
    4*j*(2*n+2-j) - 4*(j-1)*(2*n+2-(j-1)) = 4*(2*n+3-2*j) := by ring

theorem gapEight (n j : ℤ) :
    4*(2*n+3-2*j)-4*(2*n+3-2*(j+1)) = 8 := by ring

end Avalanches.Escapes
end
