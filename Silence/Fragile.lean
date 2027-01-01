import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-395 · One exclusion breaks the silence. -/

noncomputable section
namespace Silence.Fragile

abbrev Board := List ℕ
-- Code (i,j) by i*n+j. A world survives if each observer has an alternative.
def valid (n : ℕ) (B : Board) : Prop :=
  B.Nodup ∧ ∀ w ∈ B, w < n^2
def alt (B : Board) (w : ℕ) (f : ℕ → ℕ) :=
  B.any fun u => u != w && f u == f w
def nextBoard (n : ℕ) (B : Board) :=
  B.filter fun w => alt B w (· / n) && alt B w (· % n) &&
    alt B w (fun i => i/n + i%n)
def after (n : ℕ) : ℕ → Board → Board
  | 0, B => B
  | k+1, B => after n k (nextBoard n B)
def clears (n : ℕ) (B : Board) := after n B.length B = []

def fragile (n : ℕ) (B : Board) : Prop :=
  B ≠ [] ∧ nextBoard n B = B ∧ ∀ w ∈ B, clears n (B.erase w)
def fragileSize : Prop :=
  (∀ n : ℕ, 3 ≤ n → ∀ B, valid n B → fragile n B → B.length ≤ 4*n-6) ∧
  (∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ 3 ≤ n ∧
    ∃ B, valid n B ∧ fragile n B ∧ B.length = 4*n-6)

-- Supporting lemmas
def six : Board := [1,2,3,5,6,7]
def ten : Board := [1,3,4,5,8,10,11,12,13,14]
theorem untouched : nextBoard 3 six = six ∧ nextBoard 4 ten = ten := by decide +kernel
theorem excludeOne : nextBoard 3 (six.erase 1) = [5,6] := by decide +kernel
theorem small : fragile 3 six := by
  unfold fragile clears
  decide +kernel
set_option maxHeartbeats 3200000 in
theorem larger : fragile 4 ten := by
  unfold fragile clears
  decide +kernel

end Silence.Fragile
end
