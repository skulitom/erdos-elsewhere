import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-427 · The mass at exactly zero. -/

noncomputable section
namespace Contents.Center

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

def atom (n : ℕ) : ℝ :=
  (mass n (fun p => charge (lastShape p) == 0) : ℝ) / mass n (fun _ => true)

def centralAtom : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    |Real.pi * ((n:ℝ)*atom n)^2 - 1| < ε

-- Supporting lemmas
theorem options : grow [2,1] = [[3,1],[2,2],[2,1,1]] := by decide +kernel
theorem third : (paths 3).length = 4 := by decide +kernel
theorem pairs : mass 3 (fun _ => true) = 6 := by decide +kernel
theorem center : mass 3 (fun p => charge (lastShape p) == 0) = 4 := by decide +kernel
theorem probability : atom 3 = 2/3 := by norm_num [atom, pairs, center]

end Contents.Center
end
