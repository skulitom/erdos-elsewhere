import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-276 · The intersection discount. -/

noncomputable section
namespace Avalanches.Cross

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


def row : Field := fun p => if p.2 = 0 then 1 else 0
def crossSource : Field := fun p => if p.1 = 0 ∨ p.2 = 0 then 1 else 0

def crossCount : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ u v,
    odometer n 3 row u ∧ odometer n 3 crossSource v ∧
    u (0,0) = n+1 ∧ v (0,0) = 2*n+1

-- Supporting lemmas
theorem equalInput : row (0,0) = 1 ∧ crossSource (0,0) = 1 := by decide +kernel

theorem containsRow (p : Pt) : row p ≤ crossSource p := by
  unfold row crossSource
  split <;> split <;> simp_all

theorem monotone (n b : ℕ) (a c u v : Field)
    (hu : odometer n b a u) (hv : odometer n b c v) (hac : ∀ p, a p ≤ c p) :
    ∀ p, u p ≤ v p := by
  apply hu.2 v
  refine ⟨hv.1.1, ?_⟩
  intro p hp
  have h := hv.1.2 p hp
  have h' := hac p
  omega

theorem difference (n : ℕ) : 2*(n+1) = (2*n+1)+1 := by ring

end Avalanches.Cross
end
