import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-173 · A chance to rest. -/

noncomputable section
namespace Fireflies.Rests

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

def sweep (n : ℕ) := (List.range (n-2)).map (· + 1)

def regular (n r : ℕ) (p : List ℕ) : Prop :=
  ∃ ds : List Bool, ds.length = r+2 ∧
    (n%2 = 0 → ∀ i : ℕ, i+1 < ds.length → ds[i]? ≠ ds[i+1]?) ∧
    p = ds.flatMap fun d => if d then sweep n else (sweep n).reverse

def onlySweeps : Prop :=
  ∀ n r : ℕ, 4 ≤ n → ∀ p : List ℕ, (∀ x ∈ p, x < n) →
    p.length ≤ (r+2)*(n-2) → (finds n r 0 p ↔ regular n r p)

-- Supporting lemmas
def trial := [1,2,3,1,2,3,1,2,3]

theorem follows : regular 5 1 trial := by
  refine ⟨[true,true,true], rfl, ?_, by decide⟩
  intro h; omega

theorem caught : finds 5 1 0 trial := by unfold finds wins; decide +kernel

theorem oneMore : ¬finds 5 2 0 trial := by unfold finds wins; decide +kernel

theorem evenFails : ¬finds 4 1 0 [1,2,1,2,1,2] := by unfold finds wins; decide +kernel

end Fireflies.Rests
end
