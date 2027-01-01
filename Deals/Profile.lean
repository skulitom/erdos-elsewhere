import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-270 · Is the center always most crowded?. -/

noncomputable section
namespace Deals.Profile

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

def freq (n k : ℕ) := ((fair n).filter fun w => wins 0 1 w == k).length

def fallsAway : Prop :=
  ∀ n k : ℕ, 3 ≤ n → n^2 ≤ 2*k → freq n (k+1) ≤ freq n k

-- Supporting lemmas
def w : Word := [0,2,1,2,1,0,1,0,2]
theorem forwards : wins 0 1 w = 5 := by decide +kernel
theorem backwards : wins 0 1 w.reverse = 4 := by decide +kernel
theorem survives : legal 3 w.reverse = true ∧ balanced w.reverse = true := by decide +kernel
theorem tailFailure : 174^2 < 20844*6 := by decide +kernel

end Deals.Profile
end
