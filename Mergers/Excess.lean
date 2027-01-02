import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-478 · Discard the first few arrivals. -/

noncomputable section
namespace Mergers.Excess

def words (d : ℕ) : ℕ → List (List ℕ)
  | 0 => [[]]
  | n+1 => (words d n).flatMap fun w => (List.range d).map fun x => x::w
def outcomes (m a b : ℕ) :=
  (words a m).flatMap fun f => (words b a).map fun g =>
    f.map fun i => g[i]?.getD 0
def total (m a b : ℕ) := a^m*b^a
def groups (w : List ℕ) := w.eraseDups.length
def hits (m a b : ℕ) (test : List ℕ → Bool) := ((outcomes m a b).filter test).length

def score (r : ℕ) (w : List ℕ) :=
  (w.eraseDups.map fun i => (w.count i - r).choose 3).sum
def amount (m a b r : ℕ) := ((outcomes m a b).map (score r)).sum
def excessOrder : Prop :=
  ∀ m a b r : ℕ, 1 ≤ m → 2 ≤ a → a < b →
    amount m b a r * total m a b ≤ amount m a b r * total m b a

-- Supporting lemmas
theorem raw : score 0 [0,1,0,0,1,0,1] = 5 := by decide +kernel
theorem trim : score 1 [0,1,0,0,1,0,1] = 1 := by decide +kernel
theorem empty : score 2 [0,1,0,0,1,0,1] = 0 := by decide +kernel
theorem full : score 1 [1,1,1,1] = 1 := by decide +kernel
theorem gap : 60*648-264*144 = (144*648:ℕ)/108 := by decide

end Mergers.Excess
end
