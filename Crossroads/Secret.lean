import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Rat.Defs

/-! EE-298 · A hidden choice of patterns. -/

noncomputable section
namespace Crossroads.Secret

abbrev Word := List Bool
def balanced (m : ℕ) (x : Word) : Prop := x.length = 2*m ∧ x.count true = m
def overlap (x y : Word) : ℕ :=
  ((List.range x.length).map fun i =>
    let k := i+1
    if x.drop (x.length-k) = y.take k then 2^k else 0).sum

-- For distinct words of equal length, the probability of y beating x
-- is points x y divided by (points x y + points y x).
def points (x y : Word) := overlap x x - overlap x y

def words : ℕ → List Word
  | 0 => [[]]
  | k+1 => (words k).flatMap fun w => [false::w,true::w]

def reps (m : ℕ) := ((words (2*m)).filter fun x =>
  x.head? == some false && x.count true == m)

def payoff (x y : Word) : ℚ :=
  if x = y then 0 else
    ((points y x : ℚ)-(points x y : ℚ))/((points y x : ℚ)+(points x y : ℚ))

def entry (x y : Word) : ℚ := (payoff x y + payoff x (y.map Bool.not))/2

def manyPairs : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ p : Word → ℝ,
    let s := reps m
    (∀ x ∈ s, 0 ≤ p x) → (s.map p).sum = 1 →
    (∀ x ∈ s, (s.map fun y => (entry x y : ℝ)*p y).sum ≤ 0) →
    s.length ≤ 3*(s.filter fun y => decide (0 < p y)).length

-- Supporting lemmas
def first : Word := [false,false,true,true]
def second : Word := [false,true,false,true]
def third : Word := [false,true,true,false]
theorem size : (reps 2).length = 3 := by decide +kernel
theorem self : entry first first = 0 := by decide +kernel
theorem challenger : entry second first = -17/144 := by decide +kernel
theorem other : entry third first = -1/12 := by decide +kernel
theorem swap (x y : Word) : payoff x y = -payoff y x := by
  by_cases h : x = y
  · simp [payoff, h]
  · rw [payoff, payoff, if_neg h, if_neg (Ne.symm h), ← neg_div, neg_sub, add_comm (points x y : ℚ)]

end Crossroads.Secret
end
