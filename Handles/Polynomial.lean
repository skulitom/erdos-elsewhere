import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-268 · Real zeros after banning short pairs?. -/

noncomputable section
namespace Handles.Polynomial

abbrev Pairing := List ℕ
def mate (p : Pairing) (i : ℕ) := p[i]?.getD 0
def valid (n : ℕ) (p : Pairing) : Prop :=
  p.length = 2*n ∧ ∀ i < 2*n, mate p i < 2*n ∧ mate p i ≠ i ∧ mate p (mate p i) = i

-- One representative for each cycle of "go to the mate, then advance".
def leader (p : Pairing) (s : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k+1, i =>
    let j := (mate p i + 1)%p.length
    if j = s then true else if j < s then false else leader p s k j

def genus (p : Pairing) :=
  let v := ((List.range p.length).filter fun i => leader p i p.length i).length
  (p.length/2+1-v)/2

def spanAt (p : Pairing) (i : ℕ) :=
  let j := mate p i
  let d := (j-i)+(i-j)
  min d (p.length-d)

def choices (n d : ℕ) : List Pairing :=
  (List.range (2*n)).permutations'.filter fun p => (List.range (2*n)).all fun i =>
    mate p (mate p i) == i && d ≤ spanAt p i

def tally (n d g : ℕ) :=
  ((choices n d).filter fun p => genus p == g).length

def evaluate (n : ℕ) (x : ℝ) : ℝ :=
  ((List.range (n/2+1)).map fun g => (tally n 3 g : ℝ)*x^g).sum

def realFactors : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∃ (c : ℝ) (ts : List ℝ),
    0 < c ∧ (∀ t ∈ ts, 0 ≤ t) ∧
    ∀ x : ℝ, evaluate n x = c * (ts.map fun t => x+t).foldl (· * ·) 1

-- Supporting lemmas
def disc (a b c d : ℤ) := 18*a*b*c*d - 4*a*c^3 + b^2*c^2 - 4*d*b^3 - 27*a^2*d^2

set_option maxHeartbeats 2200000 in
theorem smallest : tally 3 3 1 = 1 := by decide +kernel
theorem quadratic : 4*29*271 < 537^2 := by decide +kernel
theorem eighth : 0 < disc 76 14678 123672 51077 := by decide +kernel
theorem wider : disc 30 972 9689 12868 = -6306356099112 := by decide +kernel

end Handles.Polynomial
end
