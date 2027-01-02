import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-520 · One spare handle. -/

noncomputable section
namespace Seams.Spare

def atIndex (v : List ℕ) (i : ℕ) := v[i]?.getD 0
def least (f : ℕ → ℕ) (i : ℕ) : ℕ → ℕ → Bool
  | 0, _ => true
  | k+1, j => decide (i ≤ j) && least f i k (f j)

def cycles (n : ℕ) (f : ℕ → ℕ) :=
  ((List.range n).filter fun i => least f i n i).length

def perm (v : List ℕ) := v.Nodup ∧ ∀ a ∈ v, a < v.length

def swap (v : List ℕ) (i : ℕ) :=
  let a := i % v.length
  let b := (i+1) % v.length
  (v.set a (atIndex v b)).set b (atIndex v a)

def corner (v : List ℕ) (i : ℕ) :=
  (atIndex v ((v.idxOf i + v.length - 1) % v.length) + 1) % v.length
def handles (v : List ℕ) := (v.length - cycles v.length (corner v))/2
def allowed (h : ℕ) : List ℕ → List ℕ → Bool
  | v, [] => handles v == 0
  | v, i::is => decide (handles v ≤ h) && allowed h (swap v i) is

def spareHandle : Prop :=
  ∀ v : List ℕ, 1 ≤ v.length → perm v →
    ∃ s : List ℕ, allowed (handles v+1) v s = true

-- Supporting lemmas
def trapped := [0,1,5,3,4,2]
theorem corners : (List.range 6).map (corner trapped) = [3,1,5,0,4,2] := by decide +kernel
theorem start : handles trapped = 1 := by decide +kernel
theorem forced : (List.range 6).map (fun i => handles (swap trapped i)) =
    [2,2,2,2,2,2] := by decide +kernel
theorem solution : allowed 2 trapped [2,3,4,3,2] = true := by decide +kernel

end Seams.Spare
end
