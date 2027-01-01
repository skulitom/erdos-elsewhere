import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-287 · The weakest edge of a cycle. -/

noncomputable section
namespace Races.Triangle

abbrev Word := List Bool
def balanced (m : ℕ) (x : Word) : Prop := x.length = 2*m ∧ x.count true = m
def overlap (x y : Word) : ℕ :=
  ((List.range x.length).map fun i =>
    let k := i+1
    if x.drop (x.length-k) = y.take k then 2^k else 0).sum

-- For distinct words of equal length, the probability of y beating x
-- is points x y divided by (points x y + points y x).
def points (x y : Word) := overlap x x - overlap x y

def link (x y : Word) : Prop := 5*points y x ≤ 4*points x y
def exactLink (x y : Word) : Prop := 5*points y x = 4*points x y

def good (m : ℕ) (x y z : Word) : Prop :=
  balanced m x ∧ balanced m y ∧ balanced m z ∧ x ≠ y ∧ y ≠ z ∧ z ≠ x ∧
  link x y ∧ link y z ∧ link z x

def thirdPeriods : Prop :=
  ∀ m : ℕ, 3 ≤ m →
    (∀ x y z, good m x y z → exactLink x y ∨ exactLink y z ∨ exactLink z x) ∧
    ((∃ x y z, good m x y z) ↔ 3 ∣ m)

-- Supporting lemmas
def a : Word := [false,false,true,true,false,true]
def b : Word := [false,true,false,false,true,true]
def c : Word := [true,true,false,true,false,false]
theorem first : points a b = 60 ∧ points b a = 48 := by decide +kernel
theorem second : points b c = 58 ∧ points c b = 46 := by decide +kernel
theorem third : points c a = 58 ∧ points a c = 46 := by decide +kernel
theorem cutoff (u v : ℕ) : 5*(u+v) ≤ 9*u ↔ 5*v ≤ 4*u := by omega

end Races.Triangle
end
