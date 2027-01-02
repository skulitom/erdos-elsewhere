import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-479 · Can four tell the whole story?. -/

noncomputable section
namespace Mergers.Quartets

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

def relation (w : List ℕ) := w.map fun i => w.map fun j => i == j
def quartets (w : List ℕ) := (w.eraseDups.filter fun j => w.count j == 4).length
def quartetSufficiency : Prop :=
  ∀ C : ℕ, 0 < C → ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    ∀ m : ℕ, 1 ≤ m → m^4 ≤ C*n^3 → ∀ f : List (List Bool) → Bool, ∃ g : ℕ → Bool,
      gap m n (fun w => f (relation w)) ≤ gap m n (fun w => g (quartets w)) + ε

-- Supporting lemmas
theorem relabel : relation [0,2,2,0] = relation [3,1,1,3] := by decide +kernel
theorem oneGroup : quartets [0,2,0,0,0] = 1 := by decide +kernel
theorem five : quartets [0,0,0,0,0] = 0 := by decide +kernel
theorem twoGroups : quartets [0,1,0,1,0,1,0,1] = 2 := by decide +kernel
theorem coefficients : 8 + 7*4 + 6*2 + 1 = 49 ∧ 1 + 7*2 + 6*4 + 8 = 47 := by decide

end Mergers.Quartets
end
