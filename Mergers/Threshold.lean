import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-480 · An observer who hears only a number. -/

noncomputable section
namespace Mergers.Threshold

def words (d : ℕ) : ℕ → List (List ℕ)
  | 0 => [[]]
  | n+1 => (words d n).flatMap fun w => (List.range d).map fun x => x::w
def outcomes (m a b : ℕ) :=
  (words a m).flatMap fun f => (words b a).map fun g =>
    f.map fun i => g[i]?.getD 0
def total (m a b : ℕ) := a^m*b^a
def groups (w : List ℕ) := w.eraseDups.length
def hits (m a b : ℕ) (test : List ℕ → Bool) := ((outcomes m a b).filter test).length
def prob (m a b : ℕ) (test : List ℕ → Bool) : ℝ :=
  (hits m a b test : ℝ) / total m a b
def gap (m n : ℕ) (test : List ℕ → Bool) :=
  |prob m n (2*n) test - prob m (2*n) n test|

def testGap (m n : ℕ) (f : ℕ → Bool) := gap m n fun w => f (groups w)
def countThreshold : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K N : ℕ, 0 < K ∧ ∀ n ≥ N, ∀ m : ℕ, 1 ≤ m →
    (K*m^6 ≤ n^5 → ∀ f, testGap m n f ≤ ε) ∧
    (K*n^5 ≤ m^6 → ∃ f, 1 ≤ testGap m n f + ε)

-- Supporting lemmas
theorem triples : groups [0,0,0,0,1,2] = groups [0,0,1,1,2,2] := by decide +kernel
theorem critical (r : ℕ) : (r^5)^6 = (r^6)^5 := by rw [← pow_mul, ← pow_mul]
theorem compare (m n : ℝ) :
    (m^4)^2*n*n^5 = m^6*m^2*(n^3)^2 := by ring
theorem fraction : 3*15 = (45:ℕ) := by decide

end Mergers.Threshold
end
