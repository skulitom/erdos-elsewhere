import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-274 · When is the next spill?. -/

noncomputable section
namespace Avalanches.Clock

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

def commonClock : Prop :=
  ∃ (T : ℕ → ℕ) (c : ℝ), 0 < c ∧
    (∀ n j : ℕ, 1 ≤ j → 2*j ≤ n → index n 3 j (T j)) ∧
    ∀ ε : ℝ, 0 < ε → ∃ J : ℕ, ∀ j ≥ J,
      |(T j : ℝ) / (j : ℝ)^2 - c| < ε

-- Supporting lemmas
theorem gap (j c : ℝ) : c*(j+1)^2-c*j^2 = c*(2*j+1) := by ring
theorem double (j c : ℝ) : c*(2*j)^2 = 4*(c*j^2) := by ring

theorem positiveIndex (n b j k : ℕ) (h : index n b j k) : 1 ≤ k := h.1.1

theorem nonempty (n b j k : ℕ) (h : index n b j k) : 0 < j := by
  obtain ⟨he, ts, _, e, ht⟩ := h
  have mem := (ht k).mpr ⟨le_rfl, he⟩
  rw [← e]
  exact List.length_pos_of_mem mem

end Avalanches.Clock
end
