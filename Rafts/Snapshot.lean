import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-203 · The one-second polynomial. -/

noncomputable section
namespace Rafts.Snapshot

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

def countAt (t : ℕ) (v : List ℕ) :=
  ((clocks v).filter fun p => decide (t*p.2 < p.1)).length

def orders : List ℕ → List (List ℕ)
  | [] => [[]]
  | x :: xs => (orders xs).flatMap fun w =>
    (List.range (w.length+1)).map fun i => w.take i ++ [x] ++ w.drop i

def coeffs (n t : ℕ) :=
  (List.range n).map fun k =>
    ((orders (List.range n)).filter fun v => countAt t v == k).length

def poly (n : ℕ) (x : ℝ) :=
  ((orders (List.range n)).map fun v => x ^ countAt 1 v).sum

def realZeros : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ r : List ℝ, r.length = n-1 ∧
    ∀ x : ℝ, poly n x = (r.map fun t => x-t).foldr (· * ·) 1

-- Supporting lemmas
theorem snapshot : coeffs 4 1 = [1,11,11,1] := by decide +kernel
theorem late : coeffs 4 4 = [5,10,8,1] := by decide +kernel

theorem earlyFactor (x : ℝ) :
    1+11*x+11*x^2+x^3 = (x+1)*(x^2+10*x+1) := by ring

def disc (a b c : ℝ) := a^2*b^2 - 4*b^3 - 4*a^3*c - 27*c^2 + 18*a*b*c

theorem realSign (r s t : ℝ) :
    0 ≤ disc (-(r+s+t)) (r*s+s*t+t*r) (-(r*s*t)) := by
  have h : disc (-(r+s+t)) (r*s+s*t+t*r) (-(r*s*t)) = ((r-s)*(s-t)*(r-t))^2 := by
    unfold disc
    ring
  rw [h]
  exact sq_nonneg _

theorem badSign : disc 8 10 5 = -1315 := by norm_num [disc]

end Rafts.Snapshot
end
