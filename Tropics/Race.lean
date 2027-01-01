import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-253 · A race between unequal circuits. -/

noncomputable section
namespace Tropics.Race

abbrev Reward := ℕ → ℕ → ℕ
abbrev Scores := List ℕ

def valid (n : ℕ) (A : Reward) := ∀ i < n, ∀ j < n, A i j ≤ 2

def tick (n : ℕ) (A : Reward) (v : Scores) : Scores :=
  let ids := List.range n
  let y := ids.map fun i =>
    (ids.map fun j => A i j + v[j]?.getD 0).foldl max 0
  let m := y.foldl min (y.headD 0)
  y.map fun x => x-m

def state (n : ℕ) (A : Reward) : ℕ → Scores
  | 0 => List.replicate n 0
  | t+1 => tick n A (state n A t)

def recurs (n : ℕ) (A : Reward) (t : ℕ) :=
  ∃ p : ℕ, 0 < p ∧ state n A (t+p) = state n A t

def lap (r i j : ℕ) : ℕ :=
  if j = (i+1)%r then (if i = 0 then 1 else 2) else 0

def race (a b : ℕ) : Reward := fun i j =>
  if i < a then lap a i j else if j < a then 0 else lap b (i-a) (j-a)

def twoRings : Prop :=
  ∀ a b : ℕ, 1 ≤ a → a < b →
    let t := a*((b+(b-a)-1)/(b-a))
    let u := state (a+b) (race a b)
    u (t+b) = u t ∧ (∀ p : ℕ, 0 < p → p < b → u (t+p) ≠ u t) ∧
    ∀ s < t, ¬ recurs (a+b) (race a b) s

-- Supporting lemmas
def sample := state 3 (race 1 2)

theorem start : sample 0 = [0,0,0] := by decide +kernel
theorem turn : sample 1 = [0,0,1] := by decide +kernel
theorem enters : sample 2 = [0,1,1] := by decide +kernel
theorem other : sample 3 = [0,1,2] := by decide +kernel
theorem repeatAfterTwo : sample 4 = sample 2 := by decide +kernel

end Tropics.Race
end
