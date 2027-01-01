import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-396 · A single round costs how many cells?. -/

noncomputable section
namespace Silence.Instant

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

def size (n : ℕ) := sSup {m : ℕ | ∃ B, valid n B ∧ nextBoard n B = [] ∧ B.length = m}
def loss (n : ℕ) : ℝ := (4*(n : ℝ)-1-(size n : ℝ))/Real.sqrt n
def instantLimit : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, |loss n - c| < ε

-- Supporting lemmas
def eight : Board := [0,4,6,7,8,9,11,12]
def twenty : Board := [0,2,3,5,6,9,10,12,13,15,16,33,42,45,60,62,69,71,75,80]
theorem small : nextBoard 4 eight = [] := by decide +kernel
theorem large : nextBoard 9 twenty = [] := by decide +kernel
theorem twentyDistinct : twenty.Nodup ∧ twenty.length = 20 := by decide +kernel
theorem reserved (k : ℕ) (h : 1 ≤ k) : 2*k + (k+1) + (2*k-1) = 5*k := by omega

end Silence.Instant
end
