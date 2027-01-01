import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-311 · A broken diagonal of forbidden squares. -/

noncomputable section
namespace Exclusion.Rooks

abbrev Row := List Bool
def rows : ℕ → List Row
  | 0 => [[]]
  | n+1 => (rows n).flatMap fun r =>
    if r.headD false then [false::r] else [false::r,true::r]
def clear (a b : Row) := !(List.zipWith (· && ·) a b).any id
def occupied (r : Row) (j : ℕ) := r.getD j false
-- The row weight may impose extra restrictions or supply a sign.
def fill (n : ℕ) (w : ℕ → Row → ℤ) : ℕ → ℕ → Row → ℤ
  | 0, _, _ => 1
  | k+1, i, a => ((rows n).map fun b =>
    if clear a b then w i b * fill n w k (i+1) b else 0).sum
def total (n : ℕ) (w : ℕ → Row → ℤ) := fill n w n 0 []
def avoids (p : List ℕ) (i : ℕ) (r : Row) := !occupied r (p.getD i 0)
def allowed (p : List ℕ) :=
  total p.length (fun i r => if avoids p i r then 1 else 0)

def breaks (p : List ℕ) :=
  ((List.zipWith (fun x y => decide (x+1 < y ∨ y+1 < x)) p p.tail).filter id).length

def fewBreaks : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, ∃ p : List ℕ, p.Perm (List.range n) ∧
    breaks p ≤ C ∧ ∀ q : List ℕ, q.Perm (List.range n) → allowed q ≤ allowed p

-- Supporting lemmas
theorem unbroken : breaks [0,1,2,3,4,5] = 0 := by decide +kernel
theorem swapped : breaks [1,0,3,2,5,4] = 2 := by decide +kernel
theorem diagonal : allowed [0,1,2] = 25 := by decide +kernel
theorem shifted : allowed [2,0,1] = 26 := by decide +kernel
theorem improves : allowed [0,1,2] < allowed [2,0,1] := by
  rw [diagonal, shifted]
  decide

end Exclusion.Rooks
end
