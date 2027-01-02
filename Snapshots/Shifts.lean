import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-496 · Move every start one step. -/

noncomputable section
namespace Snapshots.Shifts

abbrev Track := ℤ × ℤ
abbrev Scene := List Track
def view (a b : ℤ) (s : Scene) := s.map fun p => b*p.1+a*p.2
def insertAt (x : ℤ) : List ℤ → List ℤ
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::insertAt x ys
def sorted (l : List ℤ) := l.foldr insertAt []

def tracks (n : ℕ) (x : ℕ → ℤ) : Scene := (List.range n).map fun i => (x i,(i:ℤ))
def binaryCost : Prop :=
  ∀ n k : ℕ, 1 ≤ n → 1 ≤ k → ∀ x y : ℕ → ℤ,
    (∀ i < n, |x i-y i| = 1) → ((List.range n).map x).Nodup →
    ((List.range n).map y).Nodup →
    (∀ t : ℕ, t < k → (view t 1 (tracks n x)).Perm (view t 1 (tracks n y))) →
    2^k ≤ n
def red : Scene := [(0,0),(1,1),(-1,2),(-2,3)]
def blue : Scene := [(1,0),(0,1),(-2,2),(-1,3)]

-- Supporting lemmas
theorem toggle (b t d v : ℤ) : b-t*d+t*(v+d) = b+t*v := by ring
theorem swap (e : ℤ) : 1-(1-e) = e := by ring
theorem initial : sorted (view 0 1 red) = sorted (view 0 1 blue) := by decide +kernel
theorem first : sorted (view 1 1 red) = sorted (view 1 1 blue) := by decide +kernel
theorem collision : sorted (view 1 1 red) = [0,1,1,2] := by decide +kernel

end Snapshots.Shifts
end
