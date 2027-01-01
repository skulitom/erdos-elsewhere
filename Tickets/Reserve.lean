import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Fintype.Pi

/-! EE-125 · The parity of the float. -/

noncomputable section
namespace Tickets.Reserve

abbrev Bill := Fin 3
abbrev Line := List Bill

def S (w : Line) (j : ℕ) : ℤ :=
  ((w.take j).count 1 : ℤ) - ((w.take j).count 0 : ℤ)

def T (w : Line) (i : ℕ) : ℤ :=
  ((w.take i).count 2 : ℤ) - ((w.take i).count 1 : ℤ)

def safe (r : ℕ) (w : Line) : Prop :=
  ∀ i j : ℕ, i ≤ j → j ≤ w.length → S w j + 2*T w i ≤ (r:ℤ)

def balanced (n : ℕ) (w : Line) : Prop :=
  w.length = 3*n ∧ ∀ x : Bill, w.count x = n

open Filter Topology
open scoped Classical

def evenNeed (w : Line) := ∃ r : ℕ, r % 2 = 0 ∧ safe r w ∧ ∀ s < r, ¬safe s w

def sample (n : ℕ) :=
  (Finset.univ : Finset (Fin (3*n) → Bill)).filter fun f => balanced n (List.ofFn f)

def bias (n : ℕ) : ℝ :=
  2 * (((sample n).filter fun f => evenNeed (List.ofFn f)).card : ℝ) / (sample n).card - 1

def positiveBias : Prop :=
  ∃ c : ℝ, 0 < c ∧ Tendsto (fun n : ℕ => Real.sqrt n * bias n) atTop (𝓝 c)

-- Supporting lemmas
theorem more_change {r s : ℕ} (h : r ≤ s) (w : Line) (ok : safe r w) :
    safe s w := by
  intro i j hij hj
  have := ok i j hij hj
  omega

theorem direct_cost {r : ℕ} {w : Line} (h : safe r w) (j : ℕ) (hj : j ≤ w.length) :
    S w j ≤ (r:ℤ) := by
  simpa [T] using h 0 j (Nat.zero_le j) hj

theorem first_three {r : ℕ} {w : Line} (h : safe r (2::w)) : 2 ≤ r := by
  have hh := h 1 1 le_rfl (by simp)
  change (0:ℤ) + 2*1 ≤ (r:ℤ) at hh
  omega

end Tickets.Reserve
end
