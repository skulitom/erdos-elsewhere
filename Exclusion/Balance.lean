import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-312 · Do even and odd sets almost cancel?. -/

noncomputable section
namespace Exclusion.Balance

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
def signed (p : List ℕ) :=
  total p.length (fun i r =>
    if avoids p i r then (-1 : ℤ)^(r.filter id).length else 0)

def boundaryBudget : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ p : List ℕ, p.Perm (List.range n) → |signed p| ≤ 2^n

-- Supporting lemmas
theorem oneHole : signed [0] = 1 := by decide +kernel
theorem straight : allowed [0,1,2] = 25 ∧ signed [0,1,2] = 1 := by decide +kernel
theorem shifted : allowed [2,0,1] = 26 ∧ signed [2,0,1] = 0 := by decide +kernel
theorem split (e o : ℤ) (h : e+o = allowed [2,0,1]) (s : e-o = signed [2,0,1]) :
    e = 13 ∧ o = 13 := by
  rw [shifted.1] at h
  rw [shifted.2] at s
  omega

end Exclusion.Balance
end
