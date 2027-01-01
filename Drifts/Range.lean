import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-339 · The price of a shallow landscape. -/

noncomputable section
namespace Drifts.Range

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

def span (v : RingWord) :=
  (heights v).foldl max 0 - (heights v).foldl min v.length

def heightPrice : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ v : RingWord, balanced m v →
    (3*m^2-1)*den v ≤ 2*(span v+1)*num v

-- Supporting lemmas
def alt := [true,false,true,false,true,false]
theorem low : span alt = 1 := by decide +kernel
theorem high : span (block 4) = 4 := by decide +kernel
theorem tight : (3*3^2-1)*den alt = 2*(span alt+1)*num alt := by decide +kernel
theorem forced (m A H K : ℝ) (hm : 0 < m) (hh : 0 ≤ H) (hk : K ≤ A*m)
    (h : 3*m^2-1 ≤ 2*(H+1)*K) : 3*m - 1/m ≤ 2*(H+1)*A := by
  rw [sub_le_comm, le_div_iff₀ hm]
  nlinarith [mul_le_mul_of_nonneg_left hk (show 0 ≤ 2*(H+1) by linarith)]

end Drifts.Range
end
