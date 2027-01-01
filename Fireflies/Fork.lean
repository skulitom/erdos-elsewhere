import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-176 · Search a star. -/

noncomputable section
namespace Fireflies.Fork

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

def parent (x : ℕ) : ℕ := if x%4 = 1 then 0 else x-1

def tree (a x : ℕ) : Board :=
  (List.range (4*a+1)).filter fun y =>
    decide ((0 < x ∧ parent x = y) ∨ (0 < y ∧ parent y = x))

def valid (a : ℕ) (p : Plan) : Prop :=
  (∀ f ∈ p, f.length = 2 ∧ f.Nodup ∧ ∀ x ∈ f, x ≤ 4*a) ∧
  wins (4*a+1) (tree a) p 0 0

def starTime : Prop :=
  ∀ a : ℕ, 2 ≤ a →
    let d := 2*a+2*((a+1)/3)
    (∃ p, valid a p ∧ p.length = d) ∧ ∀ p, valid a p → d ≤ p.length

-- Supporting lemmas
def trial : Plan := [[0,2],[3,7],[0,6],[9,11],[1,3],[0,6],[7,9],[10,12]]

theorem junction : tree 3 0 = [1,5,9] ∧ tree 3 9 = [0,10] := by decide +kernel

set_option maxHeartbeats 1400000 in
theorem eight : valid 3 trial ∧ trial.length = 8 := by unfold valid wins; decide +kernel

theorem notSeven : ¬valid 3 (trial.take 7) := by unfold valid wins; decide +kernel

theorem between (a : ℕ) (h : 2 ≤ a) :
    2*a ≤ 2*a+2*((a+1)/3) ∧ 2*a+2*((a+1)/3) ≤ 4*a := by omega

end Fireflies.Fork
end
