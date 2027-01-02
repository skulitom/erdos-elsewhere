import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-428 · Touching the boundary. -/

noncomputable section
namespace Contents.Paths

abbrev Shape := List ℕ
def charge : Shape → ℤ
  | [] => 0
  | a::t => (a:ℤ)*((a:ℤ)-1)/2 + charge t - (t.sum:ℤ)
def grow : Shape → List Shape
  | [] => [[1]]
  | a::t => ((a+1)::t) :: (((grow t).filter fun u => u.headD 0 ≤ a).map (a :: ·))
-- Newest shape first. The empty diagram has one history.
abbrev Path := List Shape
def paths : ℕ → List Path
  | 0 => [[]]
  | n+1 => (paths n).flatMap fun p => (grow (p.headD [])).map (· :: p)
def lastShape (p : Path) := p.headD []
def weight (n : ℕ) (p : Path) :=
  ((paths n).filter fun q => lastShape q == lastShape p).length
def mass (n : ℕ) (test : Path → Bool) :=
  (((paths n).filter test).map (weight n)).sum

def stays (strict : Bool) (p : Path) := p.all fun t =>
  decide (t.sum < 2) || if strict then decide (0 < charge t) else decide (0 ≤ charge t)
def relative (n : ℕ) : ℝ :=
  (mass n (stays false) : ℝ) / mass n (stays true)
def touchRatio : Prop :=
  ∃ c : ℝ, 5/2 < c ∧ c < 3 ∧ ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |relative n - c| < ε

-- Supporting lemmas
def returning : Path := [[3,1],[2,1],[2],[1]]
theorem valid : returning ∈ paths 4 := by decide +kernel
theorem allowed : stays false returning = true ∧ stays true returning = false := by
  decide +kernel
theorem atThree : mass 3 (stays true) = 1 ∧ mass 3 (stays false) = 3 := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem atFour : mass 4 (stays true) = 4 ∧ mass 4 (stays false) = 9 := by decide +kernel

end Contents.Paths
end
