import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-282 · Spacing the rests. -/

noncomputable section
namespace Juggling.Rests

-- Counts in the order 01, 02, 03, 12, 13, 23. True marks an exact rest.
def advance : List ℕ → Bool → List ℕ
  | [a,b,c,d,e,f], r =>
    if r then [d,e,0,f,0,0] else [a+b,a+c,a,b+c,b,c]
  | _, _ => []

def completions (mask : List Bool) : ℕ :=
  let states := List.range 6
  (states.map fun i =>
    let row := states.map fun j => if i = j then 1 else 0
    (mask.foldl advance row)[i]?.getD 0).sum

def spaced (n k : ℕ) := (List.range n).map fun i => i % 4 == 0 && i < 4*k

def fourApart : Prop :=
  ∀ n k : ℕ, 2 ≤ k → 4*k ≤ n → ∀ mask : List Bool, mask.length = n →
    mask.count true = k → completions mask ≤ completions (spaced n k)

-- Supporting lemmas
theorem launch : advance [0,1,0,0,0,0] false = [1,0,0,1,1,0] := by decide +kernel
theorem pause : advance [0,0,0,0,1,0] true = [0,1,0,0,0,0] := by decide +kernel
set_option maxHeartbeats 2000000 in
theorem opposite : completions (spaced 8 2) = 18 := by decide +kernel
set_option maxHeartbeats 2000000 in
theorem adjacent : completions [true,true,false,false,false,false,false,false] = 7 := by
  decide +kernel

end Juggling.Rests
end
