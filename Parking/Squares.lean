import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-101 · Who pays for the traffic?. -/

noncomputable section
namespace Parking.Squares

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

def traffic (s : Row) := (List.range s.length).sum - s.sum

def bill (w : Row) (t : ℕ) := ((delays [] w).map (fun d => d-t)).sum

def upper (D t : ℕ) : ℝ :=
  ((List.range (D+1)).map (fun j =>
    if t < j then (1 : ℝ) - (t:ℝ)/(j+1) else 0)).sum

def excessBound : Prop :=
  ∀ s : Row, legal s → ∀ t : ℕ,
    let orders := s.permutations'
    (↑((orders.map (fun w => bill w t)).sum) : ℝ) ≤
      (orders.length : ℝ) * upper (traffic s) t

-- Supporting lemmas
theorem distance_bound (u : Row) (p k : ℕ) :
    p ≤ spot u p k ∧ spot u p k ≤ p+k := by
  induction k generalizing p with
  | zero => simp [spot]
  | succ k ih =>
    rw [spot]
    split
    · have h := ih (p+1)
      omega
    · omega

theorem same_total : (delays [] [0,0,1,2]).sum = (delays [] [0,1,2,0]).sum := by
  decide +kernel

theorem different_charge : bill [0,0,1,2] 1 = 0 ∧ bill [0,1,2,0] 1 = 2 := by
  decide +kernel

theorem increment (j t : ℕ) (h : t < j) :
    2*(j-t) - (j-1-t) = j+1-t := by omega

theorem positive_part (x y t : ℕ) : (x-t)+(y-t) ≤ x+y-t := by omega

end Parking.Squares
end
