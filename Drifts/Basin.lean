import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-337 · A single attracting region. -/

noncomputable section
namespace Drifts.Basin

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

def singleBasin : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ v : RingWord, balanced m v →
    num (block m) * den v ≤ num v * den (block m)

-- Supporting lemmas
def alternating := [true,false,true,false,true,false,true,false]
theorem hill : heights (block 4) = [5,6,7,8,7,6,5,4] := by decide +kernel
theorem weights : conduct (block 4) = [32,64,128,256,128,64,32,16] := by decide +kernel
theorem basin : 10*num (block 4) = 97*den (block 4) := by decide +kernel
theorem alternate : 4*num alternating = 47*den alternating := by decide +kernel
theorem contrast :
    num (block 4)*den alternating < num alternating*den (block 4) := by decide +kernel

end Drifts.Basin
end
