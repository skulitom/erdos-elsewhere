import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-174 · A rest and a failed flash. -/

noncomputable section
namespace Fireflies.Misses

abbrev Board := List ℕ
abbrev Plan := List (List ℕ)

def escape (next : ℕ → Board) : Plan → ℕ → ℕ → ℕ → Bool
  | [], _, _, _ => true
  | f :: tail, x, r, s =>
    let hit := f.contains x
    let left := if hit then s-1 else s
    (!hit || s > 0) &&
    ((next x).any (fun y => escape next tail y r left) ||
      (r > 0 && escape next tail x (r-1) left))

def wins (n : ℕ) (next : ℕ → Board) (p : Plan) (r s : ℕ) : Prop :=
  ∀ i ∈ List.range n, escape next p i r s = false

def path (n x : ℕ) : Board :=
  (List.range n).filter fun y => decide (x+1 = y ∨ y+1 = x)

def finds (n r s : ℕ) (p : List ℕ) :=
  wins n (path n) (p.map (fun x => [x])) r s

def good (n r s : ℕ) (p : List ℕ) : Prop := (∀ i ∈ p, i < n) ∧ finds n r s p

def combinedPrice : Prop :=
  ∀ n r s : ℕ, 3 ≤ n →
    let d := (r+2*s+2)*(n-2)
    (∃ p, good n r s p ∧ p.length = d) ∧
    ∀ p, good n r s p → d ≤ p.length

-- Supporting lemmas
def trial : List ℕ := (List.replicate 5 [1,2,3]).flatten

set_option maxHeartbeats 1200000 in
theorem works : good 5 1 1 trial ∧ trial.length = 15 := by
  unfold good finds wins; decide +kernel

theorem short : ¬finds 5 1 1 (trial.take 14) := by unfold finds wins; decide +kernel

theorem repetition (n r s : ℕ) :
    (s+1)*((r+2)*(n-2)) = (r+2*s+2)*(n-2) + r*s*(n-2) := by ring

theorem center : finds 3 2 1 [1,1,1,1,1,1] := by unfold finds wins; decide +kernel

end Fireflies.Misses
end
