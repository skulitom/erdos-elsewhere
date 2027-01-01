import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-190 · Does shuffling help?. -/

noncomputable section
namespace Pockets.Shuffle

def place (c x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if y+x ≤ c then (y+x) :: ys else y :: place c x ys

def loads (c : ℕ) (w : List ℕ) := w.foldl (fun b x => place c x b) []

def used (c : ℕ) (w : List ℕ) := (loads c w).length

def shuffles : List ℕ → List (List ℕ)
  | [] => [[]]
  | x :: xs => (shuffles xs).flatMap fun a =>
    (List.range (a.length+1)).map fun i => a.take i ++ [x] ++ a.drop i

def aggregate (c : ℕ) (w : List ℕ) := ((shuffles w).map (used c)).sum

def meanDrops : Prop :=
  ∀ c : ℕ, ∀ w : List ℕ, (∀ x ∈ w, 0 < x ∧ x ≤ c) →
    aggregate (c+1) w ≤ aggregate c w

-- Supporting lemmas
def trial := [13,15,3,18,11,9,9]

theorem smaller : loads 27 trial = [27,24,27] := by decide +kernel

theorem bigger : loads 28 trial = [28,21,20,9] := by decide +kernel

theorem repeated : (shuffles [9,9,3]).length = 6 ∧ (shuffles [9,9,3]).count [9,3,9] = 2 := by
  decide +kernel

theorem strictExample : aggregate 5 [2,3,1,2] < aggregate 4 [2,3,1,2] := by decide +kernel

end Pockets.Shuffle
end
