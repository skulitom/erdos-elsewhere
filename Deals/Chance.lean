import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.NormNum

/-! EE-271 · The odds of exact balance. -/

noncomputable section
namespace Deals.Chance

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

def prob (n : ℕ) : ℝ := ((fair n).length : ℝ) / ((allowed n).length : ℝ)

def balanceLimit : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    |(n : ℝ)^3*prob n - 2*Real.sqrt 3/Real.pi| < ε

-- Supporting lemmas
theorem constraints (x y z t : ℤ) (ha : t+x-z = t) (hb : t+y-x = t) :
    x = y ∧ y = z := by omega
theorem converse (t x : ℤ) : t+x-x = t := by omega
theorem center (n : ℝ) : n*(n+1)/2+n^2 = n*(3*n+1)/2 := by ring
theorem determinant : (1/6 : ℝ)^2-(-1/12 : ℝ)^2 = 1/48 := by norm_num

end Deals.Chance
end
