import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-477 · One change of sign. -/

noncomputable section
namespace Mergers.Crossing

def words (d : ℕ) : ℕ → List (List ℕ)
  | 0 => [[]]
  | n+1 => (words d n).flatMap fun w => (List.range d).map fun x => x::w
def outcomes (m a b : ℕ) :=
  (words a m).flatMap fun f => (words b a).map fun g =>
    f.map fun i => g[i]?.getD 0
def total (m a b : ℕ) := a^m*b^a
def groups (w : List ℕ) := w.eraseDups.length
def hits (m a b : ℕ) (test : List ℕ → Bool) := ((outcomes m a b).filter test).length

def mass (m a b j : ℕ) := hits m a b fun w => groups w == j
def diff (m a b j : ℕ) : ℤ :=
  (mass m a b j : ℤ) * total m b a - (mass m b a j : ℤ) * total m a b
def oneChange : Prop :=
  ∀ m a b : ℕ, 4 ≤ m → 2 ≤ a → a < b → ∃ h : ℕ,
    (∀ j ≤ h, 0 ≤ diff m a b j) ∧ ∀ j > h, diff m a b j ≤ 0

-- Supporting lemmas
theorem one : mass 3 2 3 1 = 36 := by decide +kernel
set_option maxHeartbeats 1600000 in
theorem reverseOne : mass 3 3 2 1 = 108 := by decide +kernel
theorem smallEquality : diff 3 2 3 1 = 0 := by
  unfold diff
  rw [one, reverseOne]
  decide
theorem four : mass 4 2 3 1 = 60 := by decide +kernel
theorem positive (a b : ℕ) (ha : 2 ≤ a) (hab : a < b) :
    0 < (a-1)*(b-1)*(b-a) := by
  exact Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)

end Mergers.Crossing
end
