import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-254 · Is one quarter the right quadratic coefficient?. -/

noncomputable section
namespace Tropics.Delay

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

def transientBound : Prop :=
  ∀ (n : ℕ) (A : Reward), 1 ≤ n → valid n A →
    ∃ t : ℕ, 4*t ≤ n^2 + 4*n ∧ recurs n A t

-- Supporting lemmas
def exampleA : Reward := fun i j =>
  if i = 1 ∧ j = 2 then 1 else if i = 2 ∧ j = 0 then 2 else 0

def demo := state 3 exampleA

theorem firstFive : (List.range 5).map demo =
    [[0,0,0],[0,1,2],[0,1,0],[0,0,1],[0,1,1]] := by decide +kernel
theorem fixed : demo 5 = demo 4 := by decide +kernel
theorem hits : recurs 3 exampleA 4 := ⟨1,by decide,fixed⟩
theorem scale (k : ℕ) : 4*(k*(k+1))+1 = (2*k+1)^2 := by ring
theorem normalized (x m M : ℕ) (hx : x ≤ M+2) (hm : M ≤ m) : x-m ≤ 2 := by omega

end Tropics.Delay
end
