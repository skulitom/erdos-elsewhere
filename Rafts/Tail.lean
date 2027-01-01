import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-204 · The last impact. -/

noncomputable section
namespace Rafts.Tail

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

def lastTime (v : List ℕ) :=
  (clocks v).foldl (fun t p => max t ((p.1 : ℝ)/p.2)) 0

def average (n : ℕ) :=
  ((List.range n).permutations.map lastTime).sum / n.factorial

def harmonic (n : ℕ) := ((List.range n).map fun i => (1 : ℝ)/(i+1)).sum

def typical : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → average n ^ 2 ≤ C*n*harmonic n ^ 2

-- Supporting lemmas
def run := [2,3,4,1,5,0]

theorem escape : (boundary run 1).2 = 0 := by decide +kernel

theorem late : boundary run 4 = (30,2) := by decide +kernel

theorem smallGap (k : ℕ) :
    (2*k)*((2*k+1)^2 : ℤ) - (2*(k : ℤ)) -
      (2*(k : ℤ)+1)*(2*k*(2*k+1)-1) = 1 := by ring

theorem maximum (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    4*(a*b*(a+b)) ≤ (a+b)^3 := by
  nlinarith [mul_nonneg (sq_nonneg (a-b)) (add_nonneg ha hb)]

end Rafts.Tail
end
