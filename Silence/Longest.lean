import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-393 · Eleven rounds of uncertainty. -/

noncomputable section
namespace Silence.Longest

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

def longest : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    (∀ B, valid n B → clears n B → after n (4*n-9) B = []) ∧
    (∃ B, valid n B ∧ after n (4*n-10) B ≠ [] ∧ after n (4*n-9) B = [])

-- Supporting lemmas
def slow : Board := [0,1,2,3,6,8,9,12,14,15,18,19,21,22,23,24]
theorem first : nextBoard 5 slow = [2,3,6,8,9,12,14,15,18,19,21,22,23] := by
  decide +kernel
theorem second : after 5 2 slow = [2,3,6,8,9,12,14,18,19,21,22,23] := by
  decide +kernel
set_option maxHeartbeats 2400000 in
theorem stillThree : after 5 10 slow = [18,19,23] := by decide +kernel
set_option maxHeartbeats 2400000 in
theorem empty : after 5 11 slow = [] := by decide +kernel

end Silence.Longest
end
