import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-394 · How fast can a full board clear?. -/

noncomputable section
namespace Silence.Fastest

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

-- Comparing powers of two avoids a convention about rounding real logarithms.
def fastest : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ k : ℕ,
    ((∃ B, valid n B ∧ B.length = 4*n-4 ∧ after n k B = []) ↔
      2 ≤ k ∧ n-1 ≤ 2^(k-2))

-- Supporting lemmas
def quick : Board := [0,1,2,3,4,8,12,13,14,16,17,18,19,20,22,24]
theorem first : after 5 1 quick = [4,12,13,14,16,17,18,20,22] := by decide +kernel
theorem second : after 5 2 quick = [12,13,14,17,18,22] := by decide +kernel
theorem third : after 5 3 quick = [13,17,18] := by decide +kernel
theorem fourth : after 5 4 quick = [] := by decide +kernel

end Silence.Fastest
end
