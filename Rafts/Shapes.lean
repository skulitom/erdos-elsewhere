import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-202 · Direct the collisions. -/

noncomputable section
namespace Rafts.Shapes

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

def follows (v gaps : List ℕ) : Prop :=
  (∀ j ∈ gaps, 0 < (boundary v j).2) ∧
  (gaps.map (boundary v)).Pairwise (fun p q => p.1*q.2 < q.1*p.2)

def direction : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 2 ≤ n → ∀ g, g.Perm ((List.range (n-1)).map Nat.succ) →
    ∃ v : List ℕ, v.length = n ∧ (∀ x ∈ v, 8*x ≤ n*n+8*C*n) ∧ follows v g

-- Supporting lemmas
theorem six : follows [3,2,5,2,2,0] [3,5,4,1,2] := by unfold follows; decide +kernel

theorem tied : ¬ follows [3,2,1,0] [1,2,3] := by unfold follows; decide +kernel

theorem momentum (a b r v : ℝ) :
    a*(v+b*r)+b*(v-a*r) = (a+b)*v := by ring

theorem split (a b r v t : ℝ) (h : 2*r*t = 1) :
    (v+b*r)*t = (a+b)/2 + (v-a*r)*t := by
  nlinarith [congrArg (fun x => (a+b)*x) h]

end Rafts.Shapes
end
