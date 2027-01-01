import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-324 · The chance of an empty queue. -/

noncomputable section
namespace Waiting.Empty

-- List one final workload per sign word, retaining multiplicities.
def last : List ℕ → ℕ → List ℕ
  | [], w => [w]
  | x::xs, w => last xs (w+x) ++ last xs (w-x)
def wins (v : List ℕ) := ((last v 0).filter (· == 0)).length
def rising (n : ℕ) := (List.range n).map (· + 1)

def clearRatio : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ v : List ℕ, v.Perm (rising n) →
    (1-ε)*(wins v : ℝ) ≤ wins (rising n)

-- Supporting lemmas
theorem count (v : List ℕ) (w : ℕ) : (last v w).length = 2^v.length := by
  induction v generalizing w with
  | nil => rfl
  | cons a u ih =>
    simp only [last, List.length_append, List.length_cons, ih, pow_succ]
    omega
theorem legal : [1,4,5,3,2,6].Perm (rising 6) := by decide +kernel
theorem ordinary : wins (rising 6) = 23 := by decide +kernel
theorem better : wins [1,4,5,3,2,6] = 24 := by decide +kernel
theorem comparison : wins (rising 6) < wins [1,4,5,3,2,6] := by
  rw [ordinary, better]
  decide

end Waiting.Empty
end
