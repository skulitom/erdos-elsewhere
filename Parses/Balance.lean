import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-546 · Three breaks in the alternating pattern. -/

noncomputable section
namespace Parses.Balance

-- false = a, true = b. Allow at most h edges on a root-to-leaf path.
def trees : ℕ → Bool → List Bool → ℕ
  | 0, c, w => if w == [c] then 1 else 0
  | h+1, c, w =>
      if w == [c] then 1 else
        ((List.range (w.length-1)).map fun i =>
          trees h (!c) (w.take (i+1)) * trees h (!c) (w.drop (i+1))).sum

def ways (w : List Bool) := trees (w.length-1) false w

def run : ℕ → List Bool
  | 0 => [true]
  | n+1 => true :: false :: run n

def triple (a b c : ℕ) := ways (run a ++ run b ++ (run c).dropLast)

def evenOut : Prop :=
  ∀ a b c : ℕ, b+2 ≤ a → triple a b c < triple (a-1) (b+1) c

-- Supporting lemmas
theorem size (k : ℕ) : (run k).length = 2*k+1 := by
  induction k with
  | zero => rfl
  | succ k h => simp [run, h]; omega
theorem conserved (a b : ℕ) (h : b+2 ≤ a) :
    (run (a-1)).length + (run (b+1)).length = (run a).length + (run b).length := by
  simp only [size]
  omega
theorem start : triple 0 0 0 = 1 := by decide +kernel
set_option maxHeartbeats 2000000 in
theorem unbalanced : triple 2 0 0 = 1 := by decide +kernel
set_option maxHeartbeats 2000000 in
theorem improved : triple 1 1 0 = 2 := by decide +kernel

end Parses.Balance
end
