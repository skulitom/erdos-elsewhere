import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-494 · Five clean frames. -/

noncomputable section
namespace Snapshots.Five

abbrev Track := ℤ × ℤ
abbrev Scene := List Track
def view (a b : ℤ) (s : Scene) := s.map fun p => b*p.1+a*p.2
def clean (s u : Scene) (t : ℤ) :=
  (view t 1 s).Nodup ∧ (view t 1 s).Perm (view t 1 u)
def pair (n : ℕ) (s u : Scene) :=
  s.length = n ∧ u.length = n ∧ (s.map Prod.snd).Nodup ∧
    (s.map Prod.snd).Perm (u.map Prod.snd) ∧ ∀ p ∈ s, p ∉ u
def movie (n k : ℕ) (s u : Scene) :=
  pair n s u ∧ ∀ t : ℕ, t < k → clean s u t
def red : Scene := [(14,0),(9,1),(12,3),(2,5),(5,7),(0,8)]
def blue : Scene := [(12,0),(14,1),(5,3),(9,5),(0,7),(2,8)]
def insertAt (x : ℤ) : List ℤ → List ℤ
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::insertAt x ys
def sorted (l : List ℤ) := l.foldr insertAt []

def shift (s : Scene) := s.map fun p => (p.1-160, p.2+40)
def left := red ++ shift blue
def right := blue ++ shift red
def twelve : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ s u, movie n 5 s u → 12 ≤ n

-- Supporting lemmas
theorem atFour (x v : ℤ) : x-160+4*(v+40) = x+4*v := by ring
theorem before (x v t : ℤ) (h : t ≤ 3) :
    x-160+t*(v+40) ≤ x+t*v-40 := by nlinarith
theorem different : (left.map Prod.snd).eraseDups.length = 12 := by decide +kernel
set_option maxHeartbeats 2000000 in
theorem pictures : ([0,1,2,3,4] : List ℤ).all (fun t =>
    sorted (view t 1 left) == sorted (view t 1 right) &&
      (view t 1 left).eraseDups.length == 12) = true := by decide +kernel

end Snapshots.Five
end
