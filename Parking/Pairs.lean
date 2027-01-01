import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-104 · The same queue both ways. -/

noncomputable section
namespace Parking.Pairs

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

def cost (w : Row) := ((delays [] w).map fun x => x^2).sum

def baseline (s : Row) := ((s.zipIdx.map fun z => (z.2-z.1)^2)).sum

def bothWays : Prop :=
  ∀ s : Row, legal s → ∃ w : Row, w.Perm s ∧
    cost w ≤ 2 * baseline s ∧ cost w.reverse ≤ 2 * baseline s

-- Supporting lemmas
theorem uncross (a b x y : ℝ) :
    (y-a)^2+(x-b)^2 - ((x-a)^2+(y-b)^2) = 2*(b-a)*(y-x) := by ring

theorem small_baseline : baseline [0,0,1] = 2 := by decide +kernel

theorem tight :
    ∀ w ∈ ([0,0,1] : Row).permutations', 4 ≤ max (cost w) (cost w.reverse) := by
  decide +kernel

theorem interlace :
    cost [3,1,0,0,2] = 8 ∧ cost [2,0,0,1,3] = 6 := by decide +kernel

end Parking.Pairs
end
