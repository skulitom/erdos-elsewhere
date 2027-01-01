import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-103 · The unluckiest driver. -/

noncomputable section
namespace Parking.Peak

abbrev Row := List ℕ

/-- Probe at most one place per previous driver plus the preferred place. -/
def spot (used : Row) (p : ℕ) : ℕ → ℕ
  | 0 => p
  | k+1 => if p ∈ used then spot used (p+1) k else p

def delays (used : Row) : Row → Row
  | [] => []
  | a :: w =>
    let b := spot used a used.length
    (b-a) :: delays (b :: used) w

def legal (s : Row) : Prop :=
  s.Pairwise (· ≤ ·) ∧ ∀ i : Fin s.length, s[i] ≤ i.val

def peak (w : Row) := (delays [] w).foldl max 0

def total (s : Row) (t : ℕ) :=
  (s.permutations'.map (fun w => peak w-t)).sum

def largestDelay : Prop :=
  ∀ s : Row, legal s →
    let D := (List.range s.length).sum - s.sum
    1 ≤ D → ∀ t : ℕ,
      let chain := 0 :: List.range D
      total s t * chain.permutations'.length ≤ total chain t * s.permutations'.length

-- Supporting lemmas
theorem concentrated : peak [0,0,0] = 2 := by decide +kernel

theorem spread : peak [0,0,1,2] = 1 ∧ peak [0,1,2,0] = 3 := by decide +kernel

theorem single_bill (a b t D : ℕ) (h : a+b ≤ D) (ht : D ≤ 2*t) :
    (a-t)+(b-t) = max a b-t := by omega

theorem sum_tails (a t : ℕ) : a-t = (a-(t+1)) + (if t < a then 1 else 0) := by
  split <;> omega

end Parking.Peak
end
