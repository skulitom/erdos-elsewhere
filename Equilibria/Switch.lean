import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-296 · Reversing one move against the field. -/

noncomputable section
namespace Equilibria.Switch

abbrev Game := ℕ → ℕ → ℤ
def game (n : ℕ) (a : Game) : Prop :=
  (∀ i < n, a i i = 0) ∧
    ∀ i < n, ∀ j < n, i ≠ j → a i j = -(a j i) ∧ (a i j = 1 ∨ a i j = -1)
def secure (n : ℕ) (a : Game) (p : ℕ → ℝ) : Prop :=
  (∀ i < n, 0 ≤ p i) ∧ ((List.range n).map p).sum = 1 ∧
  ∀ i < n, ((List.range n).map fun j => (a i j : ℝ)*p j).sum ≤ 0
-- Each entry in pairs contributes an independent sign above the diagonal.
def pairs (n : ℕ) := (List.range n).flatMap fun i =>
  ((List.range i).map fun j => (j,i))
def gamesOn : List (ℕ × ℕ) → List Game
  | [] => [fun _ _ => 0]
  | (i,j)::ps => (gamesOn ps).flatMap fun a =>
    [fun r s => if r = i ∧ s = j then 1 else if r = j ∧ s = i then -1 else a r s,
     fun r s => if r = i ∧ s = j then -1 else if r = j ∧ s = i then 1 else a r s]
def average (n : ℕ) (f : Game → ℝ) : ℝ :=
  let xs := gamesOn (pairs n)
  (xs.map f).sum / xs.length

def turn (a : Game) : Game := fun i j =>
  if i = 0 ∨ j = 0 then -(a i j) else a i j

def changed (n : ℕ) (p q : ℕ → ℝ) :=
  ((List.range n).filter fun i =>
    decide ((0 < p i ∧ q i = 0) ∨ (0 < q i ∧ p i = 0))).length

def switchScale : Prop :=
  ∀ P : ℕ → Game → ℕ → ℝ, (∀ n, 0 < n → ∀ a, game n a → secure n a (P n a)) →
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ N : ℕ, ∀ n ≥ N,
      let d := average n (fun a => (changed n (P n a) (P n (turn a)) : ℝ))
      c*Real.sqrt n ≤ d ∧ d ≤ C*Real.sqrt n

-- Supporting lemmas
theorem involution (a : Game) : turn (turn a) = a := by
  funext i j
  unfold turn
  split <;> simp

def score (a : Game) (p : ℕ → ℝ) (s : List ℕ) (i : ℕ) :=
  (s.map fun j => (a i j : ℝ)*p j).sum

theorem pivot (a : Game) (p : ℕ → ℝ) (s : List ℕ) :
    score (turn a) p s 0 = -score a p s 0 := by
  induction s with
  | nil => simp [score]
  | cons x xs ih =>
    unfold score at *
    rw [List.map_cons, List.sum_cons, ih]
    simp [turn, add_comm]

theorem unchanged (a : Game) (p : ℕ → ℝ) (s : List ℕ) (i : ℕ)
    (hi : i ≠ 0) (hp : p 0 = 0) : score (turn a) p s i = score a p s i := by
  unfold score
  congr 1
  apply List.map_congr_left
  intro x _
  by_cases hx : x = 0
  · simp [hx, hp]
  · simp [turn, hi, hx]

theorem entrance (n : ℕ) (hn : 0 < n) (a : Game) (p : ℕ → ℝ)
    (h : score a p (List.range n) 0 < 0) : ¬secure n (turn a) p := by
  intro hs
  have f : score (turn a) p (List.range n) 0 ≤ 0 := hs.2.2 0 hn
  rw [pivot] at f
  linarith

end Equilibria.Switch
end
