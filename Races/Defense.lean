import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-286 · Opening with pairs. -/

noncomputable section
namespace Races.Defense

abbrev Word := List Bool
def balanced (m : ℕ) (x : Word) : Prop := x.length = 2*m ∧ x.count true = m
def overlap (x y : Word) : ℕ :=
  ((List.range x.length).map fun i =>
    let k := i+1
    if x.drop (x.length-k) = y.take k then 2^k else 0).sum

-- For distinct words of equal length, the probability of y beating x
-- is points x y divided by (points x y + points y x).
def points (x y : Word) := overlap x x - overlap x y

def pattern (m : ℕ) : Word :=
  (List.replicate (m/2) [false,false,true,true]).flatten ++
    (if m % 2 = 1 then [false,true] else [])

def reply (m : ℕ) (x y : Word) := balanced m y ∧ y ≠ x
def optimal (m : ℕ) (x : Word) : Prop :=
  balanced m x ∧ ∀ u, balanced m u → ∀ y, reply m x y →
    ∃ v, reply m u v ∧ points x y * points v u ≤ points u v * points y x

def safest : Prop :=
  ∀ m : ℕ, 4 ≤ m → ∀ x, optimal m x ↔ x = pattern m ∨ x = (pattern m).map Bool.not

-- Supporting lemmas
theorem evenCase : pattern 4 = [false,false,true,true,false,false,true,true] := by decide +kernel
theorem oddCase : pattern 5 = pattern 4 ++ [false,true] := by decide +kernel
def r : Word := [true,false,false,true,true,false,false,true]
theorem scores : points (pattern 4) r = 238 ∧ points r (pattern 4) = 138 := by decide +kernel
theorem ratio : 188 * points (pattern 4) r =
    119 * (points (pattern 4) r + points r (pattern 4)) := by
  rw [scores.1, scores.2]

end Races.Defense
end
