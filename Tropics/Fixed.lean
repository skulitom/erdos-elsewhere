import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-256 · How many score vectors stay put?. -/

noncomputable section
namespace Tropics.Fixed

abbrev Reward := ℕ → ℕ → ℕ
abbrev Scores := List ℕ

def valid (n : ℕ) (A : Reward) := ∀ i < n, ∀ j < n, A i j ≤ 2

def tick (n : ℕ) (A : Reward) (v : Scores) : Scores :=
  let ids := List.range n
  let y := ids.map fun i =>
    (ids.map fun j => A i j + v[j]?.getD 0).foldl max 0
  let m := y.foldl min (y.headD 0)
  y.map fun x => x-m


abbrev Edge := ℕ → ℕ → Bool

def strong (n : ℕ) (e : Edge) : Prop :=
  ∀ s : ℕ → Prop, (∃ i < n, s i) → (∃ j < n, ¬ s j) →
    ∃ i < n, ∃ j < n, s i ∧ ¬ s j ∧ e i j = true

def score (e : Edge) : Reward := fun i j => if i = j then 2 else if e i j then 1 else 0

def vectors : ℕ → List Scores
  | 0 => [[]]
  | k+1 => (vectors k).flatMap fun v => [0::v,1::v,2::v]

def countFixed (n : ℕ) (e : Edge) :=
  ((vectors n).filter fun v => v.contains 0 && tick n (score e) v == v).length

def graph (n : ℕ) (e : Edge) : Prop := strong n e ∧ ∀ i < n, e i i = false

def fixedMaximum : Prop :=
  ∀ n : ℕ, 7 ≤ n →
    (∀ e, graph n e → countFixed n e ≤ 3^(n-1)+1) ∧
    ∃ e, graph n e ∧ countFixed n e = 3^(n-1)+1

-- Supporting lemmas
theorem forbidden (x y : ℕ) (hy : y ≤ 2) : 2+x < 1+y ↔ x = 0 ∧ y = 2 := by omega
theorem zeroEdge (x y : ℕ) (hy : y ≤ 2) : y ≤ 2+x := by omega

theorem hubs (m : ℕ) :
    3*3^m + 4*2^m + 1 = 3^(m+1)+1 + 2^(m+2) := by
  rw [pow_succ, pow_add]
  ring

theorem crossover : 258 > 3^5+1 ∧ 715 < 3^6+1 := by decide

end Tropics.Fixed
end
