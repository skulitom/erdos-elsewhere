import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-532 · Do pooled tables fluctuate less? -/

noncomputable section
namespace Tablesums.Pool

-- Each branch records the column capacities remaining after a row of total r.
def choices : List ℕ → ℕ → List (List ℕ)
  | [], r => if r = 0 then [[]] else []
  | c::cs, r => (List.range (min c r+1)).flatMap fun j =>
    (choices cs (r-j)).map fun w => (c-j)::w

def paths (r : ℕ) : ℕ → List ℕ → ℕ → ℕ
  | 0, v, t => if t = 0 ∧ v.sum = 0 then 1 else 0
  | i+1, v, t => ((choices v r).map fun w =>
    let x := v[i]?.getD 0 - w[i]?.getD 0
    if x ≤ t then paths r i w (t-x) else 0).sum

def count (n r t : ℕ) := paths r n (List.replicate n r) t

def total (n r : ℕ) := ((List.range (n*r+1)).map (count n r)).sum
def tail (n r a : ℕ) :=
  ((List.range (n*r+1)).map fun i => (i-a)*count n r i).sum
def paired (n r s a : ℕ) :=
  ((List.range (n*r+1)).map fun i =>
    ((List.range (n*s+1)).map fun j => (i+j-a)*count n r i*count n s j).sum).sum

def pooling : Prop :=
  ∀ n r s : ℕ, 2 ≤ n → 1 ≤ r → 1 ≤ s → ∀ a : ℕ,
    total n (r+s) * paired n r s a ≤ total n r * total n s * tail n (r+s) a

-- Supporting lemmas
theorem two : (List.range 5).map (count 2 2) = [1,0,1,0,1] := by decide +kernel
theorem totalTwo : total 2 2 = 3 ∧ total 2 1 = 2 := by decide +kernel
theorem separate : paired 2 1 1 2 = 2 := by decide +kernel
theorem joint : tail 2 2 2 = 2 := by decide +kernel
theorem identity (a t : ℕ) : t-a+(min t a) = t := by omega

end Tablesums.Pool
end
