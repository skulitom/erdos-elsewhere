import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-194 · No single reversal helps. -/

noncomputable section
namespace Coins.Order

abbrev Row := List ℕ

def appendDisk (placed : List (ℕ × ℕ)) (a : ℕ) :=
  let x := placed.foldl (fun u p => max u (p.2+2*p.1*a)) (a^2)
  (a,x) :: placed

def positions (w : Row) := w.foldl appendDisk []

def width (w : Row) :=
  (positions w).foldl (fun u p => max u (p.2+p.1^2)) 0

def flip (w : Row) (i k : ℕ) :=
  w.take i ++ ((w.drop i).take k).reverse ++ w.drop (i+k)

def stable (w : Row) : Prop :=
  ∀ i ∈ List.range w.length, ∀ k ∈ List.range (w.length-i+1), width w ≤ width (flip w i k)

def stableQuality : Prop :=
  ∀ m : ℕ, 0 < m → ∀ w, (∀ a ∈ w, m ≤ a ∧ a ≤ 3*m) → stable w →
    ∀ t, w.Perm t → 5*width w ≤ 6*width t

-- Supporting lemmas
def a : Row := [2,3,2,6,3]
def b : Row := [3,2,6,2,3]

theorem stuck : stable a := by unfold stable; decide +kernel

theorem exampleWidths : width a = 97 ∧ width b = 90 := by decide +kernel

theorem same : a.Perm b := by
  unfold a b
  apply List.Perm.trans (List.Perm.swap 3 2 [2,6,3])
  exact List.Perm.cons 3 (List.Perm.cons 2 (List.Perm.swap 6 2 [3]))

theorem worse : width b < width a := by rw [exampleWidths.1,exampleWidths.2]; decide

end Coins.Order
end
