import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-191 · Exchange the first two. -/

noncomputable section
namespace Pockets.Exchange

def place (c x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if y+x ≤ c then (y+x) :: ys else y :: place c x ys

def loads (c : ℕ) (w : List ℕ) := w.foldl (fun b x => place c x b) []

def used (c : ℕ) (w : List ℕ) := (loads c w).length

def oneBin : Prop :=
  ∀ c x y : ℕ, 0 < x → x ≤ c → 0 < y → y ≤ c →
    ∀ w : List ℕ, (∀ z ∈ w, 0 < z ∧ z ≤ c) →
      used c (x::y::w) ≤ used c (y::x::w)+1

-- Supporting lemmas
theorem common (c x y : ℕ) (h : x+y ≤ c) (w : List ℕ) :
    loads c (x::y::w) = loads c (y::x::w) := by
  have k : y+x ≤ c := by omega
  simp [loads,place,h,k,Nat.add_comm y x]

theorem separated (c x y : ℕ) (h : c < x+y) : loads c [x,y] = [x,y] := by
  simp [loads,place,not_le.mpr h]

theorem difference : loads 4 [2,3,1,2] = [3,3,2] ∧ loads 4 [3,2,1,2] = [4,4] := by
  decide +kernel

theorem lower : used 4 [2,3,1,2] = used 4 [3,2,1,2]+1 := by decide +kernel

end Pockets.Exchange
end
