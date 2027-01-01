import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-285 · One beat ahead. -/

noncomputable section
namespace Races.Reply

abbrev Word := List Bool
def balanced (m : ℕ) (x : Word) : Prop := x.length = 2*m ∧ x.count true = m
def overlap (x y : Word) : ℕ :=
  ((List.range x.length).map fun i =>
    let k := i+1
    if x.drop (x.length-k) = y.take k then 2^k else 0).sum

-- For distinct words of equal length, the probability of y beating x
-- is points x y divided by (points x y + points y x).
def points (x y : Word) := overlap x x - overlap x y
def rotate (x : Word) := x.drop (x.length-1) ++ x.take (x.length-1)
def alternating (x : Word) : Bool := (x.zip (x.drop 1)).all fun p => p.1 != p.2

def bestRotation : Prop :=
  ∀ (m : ℕ) (x : Word), 2 ≤ m → balanced m x → alternating x = false →
    let r := rotate x
    balanced m r ∧ r ≠ x ∧
    ∀ y : Word, balanced m y → y ≠ x → y ≠ r →
      points x y * points r x < points x r * points y x

-- Supporting lemmas
def opener : Word := [false,false,true,true,false,true]
def reply : Word := [true,false,false,true,true,false]
def alt : Word := [false,true,false,true,false,true]
def other : Word := [true,false,false,true,false,true]
theorem rightShift : rotate opener = reply := by decide +kernel
theorem split : points opener reply = 62 ∧ points reply opener = 34 := by decide +kernel
theorem tie : points alt (rotate alt) = points (rotate alt) alt := by decide +kernel
theorem offOrbit : points alt other = 82 ∧ points other alt = 46 := by decide +kernel

end Races.Reply
end
