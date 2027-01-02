import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-493 · A fifth picture for free. -/

noncomputable section
namespace Snapshots.Bonus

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

def extraView : Prop :=
  ∀ s u, pair 6 s u → ∀ times : List ℤ, times.Nodup → times.length = 4 →
    (∀ t ∈ times, clean s u t) → ∃ a b : ℤ, 0 < b ∧
      (∀ t ∈ times, a ≠ b*t) ∧ (view a b s).Perm (view a b u)

-- Supporting lemmas
theorem speeds : red.map Prod.snd = blue.map Prod.snd := by decide +kernel
theorem four : ([0,1,2,3] : List ℤ).all (fun i =>
    sorted (view i 1 red) == sorted (view i 1 blue)) = true := by decide +kernel
theorem halfRed : sorted (view 3 2 red) = [19,21,24,28,31,33] := by decide +kernel
theorem halfBlue : sorted (view 3 2 blue) = [19,21,24,28,31,33] := by decide +kernel
theorem later : (view 4 1 red ++ view 4 1 blue).eraseDups.length = 12 := by decide +kernel

end Snapshots.Bonus
end
