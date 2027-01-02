import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-547 · Two trees tell the same story. -/

noncomputable section
namespace Parses.Moments

-- false = a, true = b. Allow at most h edges on a root-to-leaf path.
def trees : ℕ → Bool → List Bool → ℕ
  | 0, c, w => if w == [c] then 1 else 0
  | h+1, c, w =>
      if w == [c] then 1 else
        ((List.range (w.length-1)).map fun i =>
          trees h (!c) (w.take (i+1)) * trees h (!c) (w.drop (i+1))).sum

def ways (w : List Bool) := trees (w.length-1) false w

def words : ℕ → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).flatMap fun w => [false :: w, true :: w]

def pairs (n : ℕ) := ((words n).map fun w => ways w ^ 2).sum
def logConvex : Prop :=
  ∀ n : ℕ, 1 ≤ n → pairs (n+1)^2 < pairs n * pairs (n+2)

-- Supporting lemmas
theorem alphabet (n : ℕ) : (words n).length = 2^n := by
  have h (v : List (List Bool)) :
      (v.flatMap fun w => [false :: w, true :: w]).length = v.length*2 := by
    induction v with
    | nil => rfl
    | cons a v ih => simp [ih]; omega
  induction n with
  | zero => rfl
  | succ n ih => rw [words, h, ih, pow_succ]
theorem small : pairs 1 = 1 ∧ pairs 2 = 1 ∧ pairs 3 = 2 := by decide +kernel
set_option maxHeartbeats 4000000 in
theorem fourth : pairs 4 = 5 := by decide +kernel
theorem fifthGap : 22^2 + 6 = 5*98 := by decide
theorem failedMoment :
    (1:ℤ)*(5*98-22^2)-2*(2*98-5*22)+5*(2*22-5^2) = -71 := by decide

end Parses.Moments
end
