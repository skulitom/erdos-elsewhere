import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-201 · No two collisions at once. -/

noncomputable section
namespace Rafts.Hurry

abbrev Clock := ℕ × ℕ

-- Clocks are unreduced fractions. A zero denominator means never.
def crossing (l r : List ℕ) : Clock :=
  let a := l.length
  let b := r.length
  ((a+b)*a*b, 2*(b*l.sum - a*r.sum))

def sooner (p q : Clock) : Bool := decide (p.1*q.2 < q.1*p.2)

def boundary (v : List ℕ) (j : ℕ) : Clock :=
  let windows := (List.range j).flatMap fun i =>
    (List.range (v.length-j)).map fun k =>
      crossing ((v.take j).drop i) ((v.drop j).take (k+1))
  windows.foldl (fun best p => if sooner p best then p else best) (1,0)

def clocks (v : List ℕ) := (List.range (v.length-1)).map fun i => boundary v (i+1)

def fast (n C : ℕ) (v : List ℕ) : Prop :=
  (∀ t ∈ clocks v, 0 < t.2 ∧ n*t.1 ≤ (n+C)*t.2) ∧
  (clocks v).Pairwise (fun p q => p.1*q.2 ≠ q.1*p.2)

def sprint : Prop :=
  ∃ C N : ℕ, ∀ n ≥ N, ∃ v, v.Perm (List.range n) ∧ fast n C v

-- Supporting lemmas
def exampleNine := [8,7,4,5,6,2,3,1,0]

theorem speeds : exampleNine.Perm (List.range 9) := by decide +kernel

set_option maxHeartbeats 1300000 in
theorem schedule : fast 9 3 exampleNine := by unfold fast; decide +kernel

theorem together : clocks [3,2,1,0] = [(2,2),(6,6),(12,12)] := by decide +kernel

theorem barrier (s t : ℝ) (hs : 0 < s) (reach : s*(1+t) ≤ 2*s*t) :
    1 ≤ t := by
  by_contra! h
  nlinarith [mul_pos hs (sub_pos.mpr h)]

end Rafts.Hurry
end
