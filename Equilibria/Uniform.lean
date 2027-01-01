import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-293 · How many upsets preserve uniform play?. -/

noncomputable section
namespace Equilibria.Uniform

abbrev Game := ℕ → ℕ → ℤ
def game (n : ℕ) (a : Game) : Prop :=
  (∀ i < n, a i i = 0) ∧
    ∀ i < n, ∀ j < n, i ≠ j → a i j = -(a j i) ∧ (a i j = 1 ∨ a i j = -1)
def flip (a : Game) (i j : ℕ) : Game := fun r s =>
  if (r = i ∧ s = j) ∨ (r = j ∧ s = i) then -(a r s) else a r s

def score (a : Game) (s : List ℕ) (i : ℕ) := (s.map (a i)).sum
def good (n : ℕ) (a : Game) (e : ℕ × ℕ) : Prop :=
  e.1 < e.2 ∧ e.2 < n ∧ ∃ s : List ℕ,
    s ≠ [] ∧ s.Nodup ∧ (∀ i ∈ s, i < n) ∧
    ∀ i < n, score (flip a e.1 e.2) s i ≤ 0

def uniformGap : Prop :=
  ∀ m : ℕ, 3 ≤ m →
    let n := 2*m+1
    ∀ a, game n a → (∀ i < n, score a (List.range n) i = 0) →
    ∀ es : List (ℕ × ℕ), es.Nodup → (∀ e ∈ es, good n a e) →
    m*(n-4) < es.length → ∀ i j : ℕ, i < j → j < n → good n a (i,j)

-- Supporting lemmas
def seven : Game := fun i j =>
  if i = j then 0 else if (j+7-i)%7 ≤ 3 then 1 else -1

theorem regular : (List.range 7).map (score seven (List.range 7)) =
    [0,0,0,0,0,0,0] := by decide +kernel
theorem after : (List.range 7).map (score (flip seven 0 2) [1,2,3,5,6]) =
    [-1,0,0,0,-1,0,0] := by decide +kernel
theorem columnChange (x y : ℤ) : (-y+x) - (y-x) = 2*(x-y) := by ring
theorem deficit (d : ℤ) (h : d < 0) (l : -2 ≤ d) (u : 2 ∣ d) : d = -2 := by omega

end Equilibria.Uniform
end
