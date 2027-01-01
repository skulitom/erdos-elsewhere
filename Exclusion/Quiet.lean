import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-309 · The least visited square. -/

noncomputable section
namespace Exclusion.Quiet

abbrev Row := List Bool
def rows : ℕ → List Row
  | 0 => [[]]
  | n+1 => (rows n).flatMap fun r =>
    if r.headD false then [false::r] else [false::r,true::r]
def clear (a b : Row) := !(List.zipWith (· && ·) a b).any id
def occupied (r : Row) (j : ℕ) := r.getD j false
-- The row weight may impose extra restrictions or supply a sign.
def fill (n : ℕ) (w : ℕ → Row → ℤ) : ℕ → ℕ → Row → ℤ
  | 0, _, _ => 1
  | k+1, i, a => ((rows n).map fun b =>
    if clear a b then w i b * fill n w k (i+1) b else 0).sum
def total (n : ℕ) (w : ℕ → Row → ℤ) := fill n w n 0 []
def count (n : ℕ) := total n (fun _ _ => 1)
def hits (n i j : ℕ) := total n (fun k r => if k = i then
  (if occupied r j then 1 else 0) else 1)

def near (n i d : ℕ) := i = d ∨ i+d+1 = n
def orbit (n i j : ℕ) :=
  (near n i 1 ∧ near n j 2) ∨ (near n i 2 ∧ near n j 1)

def quietest : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∀ i < n, ∀ j < n,
    (∀ a < n, ∀ b < n, hits n i j ≤ hits n a b) ↔ orbit n i j

-- Supporting lemmas
theorem patterns : (rows 4).length = 8 := by decide +kernel
theorem boards : count 3 = 63 := by decide +kernel
theorem side : hits 3 0 1 = 13 := by decide +kernel
theorem center : hits 3 1 1 = 16 := by decide +kernel
theorem comparison : hits 3 0 1 < hits 3 1 1 := by
  rw [side, center]
  decide

end Exclusion.Quiet
end
