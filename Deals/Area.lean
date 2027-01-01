import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-272 · The area of a balanced deal. -/

noncomputable section
namespace Deals.Area

abbrev Word := List ℕ

def wins (a b : ℕ) : Word → ℕ
  | [] => 0
  | x::w => (if x = b then w.count a else 0) + wins a b w

def apart : Word → Bool
  | [] => true
  | [_] => true
  | x::y::w => x != y && apart (y::w)

def legal (n : ℕ) (w : Word) : Bool :=
  w.length == 3*n && w.count 0 == n && w.count 1 == n && w.count 2 == n && apart w

def balanced (w : Word) : Bool :=
  wins 0 1 w == wins 1 2 w && wins 1 2 w == wins 2 0 w

def words : ℕ → List Word
  | 0 => [[]]
  | t+1 => (words t).flatMap fun w => [0::w,1::w,2::w]

def allowed (n : ℕ) := (words (3*n)).filter (legal n)
def fair (n : ℕ) := (allowed n).filter balanced

def sq (n : ℕ) (w : Word) := ((2*(wins 0 1 w : ℤ)-(n : ℤ)^2)^2).natAbs
def statistic (n : ℕ) : ℝ :=
  (((fair n).map (sq n)).sum : ℝ) / (((fair n).length : ℝ) * (n : ℝ)^2)

def marginScale : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, |statistic n - 1/135| < ε

-- Supporting lemmas
theorem area (n w : ℤ) :
    (n^2-w-w)+(n^2-w-w)+(n^2-w-w) = 3*(n^2-2*w) := by ring
theorem reversed (n w : ℤ) : (2*(n^2-w)-n^2)^2 = (2*w-n^2)^2 := by ring
theorem covariance : (2/3 : ℝ)^2-(1/3 : ℝ)^2 = 1/3 := by norm_num
theorem variance : (1/15 - 1/60 : ℝ)*(1/3)*(4/9) = 1/135 := by norm_num

end Deals.Area
end
