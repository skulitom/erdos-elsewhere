import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.GCD.Basic

/-! EE-255 · The smallest room for a period. -/

noncomputable section
namespace Tropics.Period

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

def period (n : ℕ) (A : Reward) (p : ℕ) : Prop :=
  ∃ t, state n A (t+p) = state n A t ∧
    ∀ j : ℕ, 0 < j → j < p → state n A (t+j) ≠ state n A t

def periodCriterion : Prop :=
  ∀ n p : ℕ, 1 ≤ n → 2 ≤ p →
    (∃ A : Reward, valid n A ∧ period n A p) ↔
    (∃ (d : ℕ) (ds : List ℕ), 1 < d ∧ ds ≠ [] ∧ ds.sum ≤ n ∧
      (∀ x ∈ ds, 0 < x ∧ d ∣ x) ∧ ds.foldl Nat.lcm 1 = p)

-- Supporting lemmas
def tiny : Reward := fun i j => if i = 1 ∧ j = 0 then 1 else 0

theorem tickOne : state 2 tiny 1 = [0,1] := by decide +kernel
theorem tickTwo : state 2 tiny 2 = [0,0] := by decide +kernel
theorem oscillates : period 2 tiny 2 := by
  refine ⟨0, tickTwo, ?_⟩
  intro j hj hk
  have e : j = 1 := by omega
  subst j
  decide +kernel

theorem twoBlocks : ([4,6] : List ℕ).sum = 10 ∧ [4,6].foldl Nat.lcm 1 = 12 := by
  decide +kernel

end Tropics.Period
end
