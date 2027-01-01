import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-105 · Four missing marks. -/

noncomputable section
namespace Echoes.Holes

abbrev Ruler := List ℕ

def valid (s : Ruler) : Prop :=
  s.Pairwise (· < ·) ∧ s.head? = some 0

def readings : Ruler → List ℕ
  | [] => []
  | x :: xs => (xs.map fun y => y-x) ++ readings xs

def same (s t : Ruler) : Prop := (readings s).Perm (readings t)

def flip (s : Ruler) := s.reverse.map fun i => s.getLast?.getD 0 - i

def eraseFour (N : ℕ) (h : Ruler) : Ruler :=
  (List.range (N+1)).filter fun i => !(h.contains i)

def holes (N : ℕ) (h : Ruler) : Prop :=
  h.length = 4 ∧ h.Nodup ∧ ∀ a ∈ h, 0 < a ∧ a < N

def ambiguous (N : ℕ) : Prop :=
  ∃ h j : Ruler, holes N h ∧ holes N j ∧
    let s := eraseFour N h
    let t := eraseFour N j
    s ≠ t ∧ flip s ≠ t ∧ same s t

def multiplesOfThree : Prop := ∀ N ≥ 12, ambiguous N ↔ 3 ∣ N

-- Supporting lemmas
def first := eraseFour 12 [1,4,6,10]
def second := eraseFour 12 [1,5,8,10]

theorem different : first ≠ second ∧ flip first ≠ second := by decide +kernel

theorem identical_readings : same first second := by unfold same; decide +kernel

theorem lost_twice (m : ℕ) (h : 4 ≤ m) :
    2*m+2 < 3*m ∧ 1 < 3*m-(2*m+2) ∧ m+2 < 2*m-1 := by omega

theorem one_step (a d : ℕ) : (d ≤ a+1 ∧ ¬d ≤ a) ↔ d = a+1 := by omega

end Echoes.Holes
end
