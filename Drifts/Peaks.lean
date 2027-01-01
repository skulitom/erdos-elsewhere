import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-338 · Two peaks on a ring. -/

noncomputable section
namespace Drifts.Peaks

abbrev RingWord := List Bool
def balanced (m : ℕ) (v : RingWord) :=
  v.length = 2*m ∧ (v.filter id).length = m
def block (m : ℕ) := List.replicate m true ++ List.replicate m false

-- Heights after each step, with starting height m on a balanced word.
def heights (v : RingWord) :=
  (List.range v.length).map fun i =>
    v.length/2 + 2*((v.take (i+1)).filter id).length - (i+1)
def conduct (v : RingWord) := (heights v).map fun h => 2^h
def resist (v : RingWord) := (heights v).map fun h => 2^(v.length-h)
def degree (c : List ℕ) (i : ℕ) :=
  c.getD i 0 + c.getD ((i+c.length-1)%c.length) 0

def num (v : RingWord) :=
  let c := conduct v
  let r := resist v
  ((List.range v.length).map fun j =>
    ((List.range j).map fun i =>
      let d := ((r.take j).drop i).sum
      degree c i * degree c j * d * (r.sum - d)).sum).sum
def den (v : RingWord) := 2 * (conduct v).sum * (resist v).sum * 2^v.length

def twin (m : ℕ) := block (m/2) ++ block (m-m/2)

def twinBasins : Prop :=
  ∀ m : ℕ, 4 ≤ m → ∀ v : RingWord, balanced m v →
    num v * den (twin m) ≤ num (twin m) * den v

-- Supporting lemmas
def alt := [true,false,true,false,true,false]
theorem three : 20*num (twin 3) = 127*den (twin 3) := by decide +kernel
theorem exception : num (twin 3)*den alt < num alt*den (twin 3) := by decide +kernel
theorem four : 8*num (twin 4) = 101*den (twin 4) := by decide +kernel
theorem split : heights (twin 5) = [6,7,6,5,6,7,8,7,6,5] := by decide +kernel

end Drifts.Peaks
end
