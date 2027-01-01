import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-283 · Averaging over rest locations. -/

noncomputable section
namespace Juggling.Density

def land (w : List ℕ) (i : ℕ) := (i + w[i]?.getD 0) % w.length
def valid (w : List ℕ) : Bool := ((List.range w.length).map (land w)).eraseDups.length == w.length

def schedules (m : ℕ) : ℕ → ℕ → List (List ℕ)
  | 0, s => if s = 0 then [[]] else []
  | n+1, s => (List.range (min m s+1)).flatMap fun a =>
      (schedules m n (s-a)).map (a :: ·)

def count (n b m k : ℕ) :=
  ((schedules m n (b*n)).filter fun w => w.count 0 == k && valid w).length

def restDensity : Prop :=
  ∀ n b m k : ℕ, 2 ≤ n → 2 ≤ b → b < m → 0 < k → k < n →
    let c := count n b m
    0 < c (k-1) → 0 < c (k+1) →
    (k+1)*(n-k+1)*c (k-1)*c (k+1) < k*(n-k)*c k ^ 2

-- Supporting lemmas
set_option maxHeartbeats 3000000 in
theorem four : (List.range 3).map (count 4 2 4) = [11,16,6] := by decide +kernel
theorem oneBall : (List.range 3).map (count 3 1 3) = [1,3,3] := by decide +kernel
theorem comparison : 2*4*11*6 < 1*3*16^2 := by decide
theorem noRealRoots (x : ℝ) : 0 < 11+16*x+6*x^2 := by
  nlinarith [sq_nonneg (3*x+4)]

end Juggling.Density
end
