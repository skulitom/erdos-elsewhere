import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-175 · A rigid ring of lamps. -/

noncomputable section
namespace Fireflies.Lamps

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

def circle (n x : ℕ) : Board := [(x+1)%n,(x+n-1)%n]

def shines (m : ℕ) (lamps turns : List ℕ) : Plan :=
  turns.map fun t => lamps.map fun i => (i+t)%(2*m)

def catches (m : ℕ) (lamps turns : List ℕ) : Prop :=
  wins (2*m) (circle (2*m)) (shines m lamps turns) 0 0

def twoLayouts : Prop :=
  ∀ m k : ℕ, 2 ≤ k → k ≤ m →
    ∃ a b : List ℕ, (a = List.range k ∨ a = (List.range k).map (2*·)) ∧
    catches m a b ∧ ∀ s t : List ℕ, s.Nodup → s.length = k → (∀ x ∈ s, x < 2*m) →
      catches m s t → b.length ≤ t.length

-- Supporting lemmas
theorem free : wins 10 (circle 10) [[0,2,4,6],[0,2,7,9],[3,5,7,9]] 0 0 := by
  unfold wins; decide +kernel

theorem rigid : catches 5 (List.range 4) [0,3,6,9] := by
  unfold catches wins; decide +kernel

theorem notYet : ¬catches 5 (List.range 4) [0,3,6] := by
  unfold catches wins; decide +kernel

theorem rotate (s t : List ℕ) (m : ℕ) : (shines m s t).length = t.length := by
  simp [shines]

end Fireflies.Lamps
end
