import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-269 · How much of the advantage survives?. -/

noncomputable section
namespace Deals.Advantage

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

def bestLimit : Prop :=
  let L := (2+Real.sqrt 5)/8
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    (∀ w, legal n w = true → balanced w = true →
      (wins 0 1 w : ℝ) < (L+ε)*(n : ℝ)^2) ∧
    (∃ w, legal n w = true ∧ balanced w = true ∧
      (L-ε)*(n : ℝ)^2 < (wins 0 1 w : ℝ))

-- Supporting lemmas
def tiny : Word := [0,2,1,2,1,0,1,0,2]
def large : Word := [0,2,1,0,2,0,2,1,2,1,2,1,2,1,0,1,0,1,0,1,0,1,0,2,0,2,0,2,0,2,1,2,1]

theorem tinyDeal : legal 3 tiny = true ∧ balanced tiny = true := by decide +kernel
theorem tinyWins : wins 0 1 tiny = 5 := by decide +kernel
theorem larger : legal 11 large = true ∧ balanced large = true := by decide +kernel
theorem more : wins 0 1 large = 64 := by decide +kernel

end Deals.Advantage
end
