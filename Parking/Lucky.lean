import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.Positivity

/-! EE-102 · How many get their first choice?. -/

noncomputable section
namespace Parking.Lucky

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

def ways (s : Row) (j : ℕ) : ℕ :=
  (s.permutations'.filter fun w => (delays [] w).count 0 == j).length

def passes (n j a b c : ℕ) : Prop :=
  j*(n-j)*b^2 ≥ (j+1)*(n-j+1)*a*c

def normalizedCounts : Prop :=
  ∀ s : Row, legal s → ∀ j : ℕ, 0 < j → j < s.length →
    passes s.length j (ways s (j-1)) (ways s j) (ways s (j+1))

-- Supporting lemmas
theorem tiny : [1,2,3].map (ways [0,0,1,2]) = [2,10,12] := by decide +kernel

theorem tiny_middle : passes 4 2 2 10 12 := by unfold passes; decide

theorem inside (n j a b c : ℕ) (h : passes n j a b c) (ha : 0 < a) (hc : 0 < c) :
    0 < b := by
  by_contra! hb
  have he : b = 0 := by omega
  have hp : 0 < (j+1)*(n-j+1)*a*c := by positivity
  simp [passes, he] at h
  omega

theorem mass_eight : 972+6312+14508+13920+4608 = (40320:ℕ) := by decide

end Parking.Lucky
end
