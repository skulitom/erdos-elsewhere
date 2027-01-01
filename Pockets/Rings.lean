import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-192 · Choose the first parcel. -/

noncomputable section
namespace Pockets.Rings

def place (c x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if y+x ≤ c then (y+x) :: ys else y :: place c x ys

def loads (c : ℕ) (w : List ℕ) := w.foldl (fun b x => place c x b) []

def used (c : ℕ) (w : List ℕ) := (loads c w).length

def cycleFrom (w : List ℕ) (i : ℕ) := w.drop i ++ w.take i

def goodSeam : Prop :=
  ∀ c : ℕ, ∀ pairs : List (ℕ × ℕ), 0 < pairs.length →
    (∀ p ∈ pairs, 0 < p.1 ∧ 0 < p.2 ∧ p.1+p.2 = c) →
    ∀ w, w.Perm (pairs.flatMap (fun p => [p.1,p.2])) →
      ∃ i < w.length, 3*used c (cycleFrom w i) ≤ 4*pairs.length

-- Supporting lemmas
def ringParcels := [2,8,5,6,4,5]

theorem noBetter : ∀ i ∈ List.range 6, used 10 (cycleFrom ringParcels i) = 4 := by
  decide +kernel

theorem first : loads 10 ringParcels = [10,9,6,5] := by decide +kernel

theorem offline : ringParcels.Perm [2,8,5,5,6,4] := by
  unfold ringParcels
  apply List.Perm.cons
  apply List.Perm.cons
  apply List.Perm.cons
  exact (List.Perm.cons 6 (List.Perm.swap 5 4 [])).trans (List.Perm.swap 5 6 [4])

theorem singletons (m s b : ℕ) (h : s ≤ m) (k : 2*(b-s) ≤ 2*m-s) :
    2*b ≤ 3*m := by omega

end Pockets.Rings
end
