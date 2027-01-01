import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-310 · Where does a corner make itself felt?. -/

noncomputable section
namespace Exclusion.Reach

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
def both (n j : ℕ) := total n (fun i r =>
  if (i = 0 → occupied r 0 = true) ∧ (i+1 = n → occupied r j = true) then 1 else 0)
def strength (n j : ℕ) :=
  |count n * both n j - hits n 0 0 * hits n (n-1) j|

def diffusivePeak : Prop :=
  ∃ A B N : ℕ, ∀ n ≥ N, ∀ j < n, (∀ i < n, strength n i ≤ strength n j) →
    n ≤ A*j^2 ∧ j^2 ≤ B*n

-- Supporting lemmas
theorem corner : hits 3 0 0 = 21 := by decide +kernel
theorem far : both 3 0 = 9 ∧ both 3 1 = 3 ∧ both 3 2 = 8 := by decide +kernel
theorem first : strength 3 0 = 126 := by decide +kernel
theorem rest : strength 3 1 = 84 ∧ strength 3 2 = 63 := by decide +kernel
theorem leader : strength 3 2 < strength 3 1 ∧ strength 3 1 < strength 3 0 := by
  rw [first, rest.1, rest.2]
  decide

end Exclusion.Reach
end
