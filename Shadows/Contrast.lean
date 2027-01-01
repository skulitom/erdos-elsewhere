import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! EE-030 · Hidden edges. -/

noncomputable section
namespace Shadows.Contrast

abbrev Image (n : ℕ) := Fin n → Fin n → Bool

def light {n : ℕ} (X : Image n) (i j : Fin n) : ℕ := if X i j then 1 else 0

def beam {n : ℕ} (X : Image n) (f : Fin n → Fin n → ℕ) (t : ℕ) :=
  ∑ i : Fin n, ∑ j : Fin n, if f i j = t then light X i j else 0

abbrev agree {n : ℕ} (X Y : Image n) : Prop :=
  (∀ i : Fin n, (∑ j, light X i j) = ∑ j, light Y i j) ∧
  (∀ j : Fin n, (∑ i, light X i j) = ∑ i, light Y i j) ∧
  (∀ t : Fin (2*n), beam X (fun i j => i.val+j.val) t.val =
    beam Y (fun i j => i.val+j.val) t.val) ∧
  (∀ t : Fin (2*n), beam X (fun i j => i.val+n-j.val) t.val =
    beam Y (fun i j => i.val+n-j.val) t.val)

def edge (a b : Bool) : ℕ := if a = b then 0 else 1

def texture {k : ℕ} (X : Image (k+1)) : ℕ :=
  ∑ i, ∑ j : Fin k, (edge (X i j.castSucc) (X i j.succ) +
    edge (X j.castSucc i) (X j.succ i))

/-- A saving of n/d for some fixed positive integer d. -/
def beat : Prop :=
  ∃ d : ℕ, 0 < d ∧ ∀ R : ℕ, ∃ r ≥ R, ∃ X Y : Image (2*r+1), agree X Y ∧
    d*(2*(2*r+1)*(2*r)+texture Y)+(2*r+1) ≤ d*(texture X+14*(2*r+1))

-- Supporting lemmas

theorem ceiling {k : ℕ} (X : Image (k+1)) : texture X ≤ 2*(k+1)*k := by
  unfold texture
  calc
    _ ≤ ∑ _i : Fin (k+1), ∑ _j : Fin k, (2 : ℕ) := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      unfold edge
      split <;> split <;> decide
    _ = _ := by simp; ring

def pol (x y : ℤ) := x*y*(x^2-y^2)

theorem reflections (x y : ℤ) :
    pol (-x) y = -pol x y ∧ pol x (-y) = -pol x y ∧
    pol y x = -pol x y ∧ pol (-y) (-x) = -pol x y := by
  unfold pol
  constructor <;> [ring; constructor <;> [ring; constructor <;> ring]]

theorem local_edge (a b c : Bool) :
    (edge c a : ℤ) - edge c b =
      (if c then -1 else 1) * ((if a then 1 else 0) - (if b then 1 else 0)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem expansion (r : ℤ) :
    8*(r-1)*(r-2) = 2*(2*r+1)*(2*r)-14*(2*r+1)+30 := by ring

end Shadows.Contrast
end
