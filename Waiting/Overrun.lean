import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-323 · How costly is the largest spread first?. -/

noncomputable section
namespace Waiting.Overrun

-- List one final workload per sign word, retaining multiplicities.
def last : List ℕ → ℕ → List ℕ
  | [], w => [w]
  | x::xs, w => last xs (w+x) ++ last xs (w-x)
def squareCost (v : List ℕ) := ((last v 0).map fun w => w^2).sum

def overrunLoss : Prop :=
  ∀ M : ℕ, ∀ v : List ℕ, v ≠ [] → v.Pairwise (· ≥ ·) →
    (∀ x ∈ v, 1 ≤ x ∧ x ≤ M) → ∀ u, List.Perm u v →
      squareCost v ≤ squareCost u + 2^v.length * M^2

-- Supporting lemmas
theorem conditional (w a : ℕ) :
    (w+a)^2 + (w-a)^2 + (a-w)^2 = 2*(w^2+a^2) := by
  rcases le_total w a with h | h
  · obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [Nat.sub_eq_zero_of_le (Nat.le_add_right w x), Nat.add_sub_cancel_left]
    ring
  · obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [Nat.add_sub_cancel_left, Nat.sub_eq_zero_of_le (Nat.le_add_right a x)]
    ring
theorem exchange : [5,3,3,2,2].Perm [5,3,2,3,2] := by decide +kernel
theorem reverseCost : squareCost [5,3,3,2,2] = 1083 := by decide +kernel
theorem smaller : squareCost [5,3,2,3,2] = 1081 := by decide +kernel
theorem sameMean : (last [5,3,3,2,2] 0).sum = 139 ∧
    (last [5,3,2,3,2] 0).sum = 139 := by decide +kernel

end Waiting.Overrun
end
