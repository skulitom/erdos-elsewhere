import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-425 · Missing sums in the spectrum. -/

noncomputable section
namespace Contents.Gaps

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

def hits (n : ℕ) := ((paths n).map fun p => charge (lastShape p)).eraseDups
def missing (n : ℕ) := n*(n-1)+1 - (hits n).length

-- Squaring the ratio avoids a fractional exponent.
def edgeLoss : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    |(missing n : ℝ)^2 / (n:ℝ)^3 - 16/9| < ε

-- Supporting lemmas
theorem two : missing 2 = 1 := by decide +kernel
theorem three : missing 3 = 4 := by decide +kernel
theorem four : missing 4 = 8 := by decide +kernel
theorem ends (k n : ℤ) : k*n-k*(n-k+1) = k*(k-1) := by ring
theorem shift (n b : ℤ) :
    n*(n-1) - (n-b)*(n-b-1) + b*(b-1) - 2*(n-b) = 2*n*(b-1) := by ring

end Contents.Gaps
end
