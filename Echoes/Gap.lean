import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-107 · How large a gap can hide?. -/

noncomputable section
namespace Echoes.Gap

abbrev Ruler := List ℕ

def valid (s : Ruler) : Prop :=
  s.Pairwise (· < ·) ∧ s.head? = some 0

def readings : Ruler → List ℕ
  | [] => []
  | x :: xs => (xs.map fun y => y-x) ++ readings xs

def same (s t : Ruler) : Prop := (readings s).Perm (readings t)

def flip (s : Ruler) := s.reverse.map fun i => s.getLast?.getD 0 - i

def gap : Ruler → ℕ
  | a :: b :: xs => max (b-a) (gap (b :: xs))
  | _ => 0

def rootLoss : Prop :=
  ∃ C : ℕ, ∀ s t : Ruler, valid s → valid t → 2 ≤ s.length →
    s.length = t.length → same s t → gap s ^ 2 ≤ C * s.length * gap t ^ 2

-- Supporting lemmas
theorem swap_indices (a b c d p q : ℤ) :
    (p*a+q*b)-(p*c+q*d) = (p*a-q*d)-(p*c-q*b) := by ring

theorem band (a b k : ℤ) :
    (2*k+1)*a-(2*k+2)*b = (2*k+1)*(a-b)-b := by ring

theorem between (x y j k : ℤ)
    (hx : (2*k+1)*j-2*k ≤ x) (hy : y ≤ (2*k+1)*(j+1)) :
    y-x ≤ 4*k+1 := by nlinarith

theorem ratio (k : ℕ) (h : 0 < k) :
    k*(4*k+1) < 2*(k*(2*k+1)) := by nlinarith

end Echoes.Gap
end
