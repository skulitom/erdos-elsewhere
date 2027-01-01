import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-257 · The most expensive order. -/

noncomputable section
namespace Leaves.Alternate

abbrev Word := List ℕ

-- Entries are the minimum weighted depth and the number of minimizing shapes.
def opt : ℕ → Word → ℕ × ℕ
  | 0, _ => (0,1)
  | f+1, w =>
    if w.length ≤ 1 then (0,1) else
    let choices := (List.range (w.length-1)).map fun j =>
      let a := opt f (w.take (j+1))
      let b := opt f (w.drop (j+1))
      (a.1+b.1+w.sum,a.2*b.2)
    let m := (choices.map Prod.fst).foldl min (w.length*w.sum+1)
    (m, ((choices.filter (fun p => p.1 == m)).map Prod.snd).sum)

def cost (w : Word) := (opt w.length w).1

def alt (n k : ℕ) : Word := (List.replicate n [1,k]).flatten

def worstOrder : Prop :=
  ∀ n k : ℕ, 1 ≤ n → 2 ≤ k →
    cost (alt n k) = (k+1)*(n+cost (List.replicate n 1)) ∧
    ∀ w : Word, w.length = 2*n → w.count 1 = n → w.count k = n →
      cost w ≤ cost (alt n k)

-- Supporting lemmas
theorem separated : cost [4,1,4,1] = 20 := by decide +kernel
theorem grouped : cost [4,4,1,1] = 18 := by decide +kernel
theorem units : cost [1,1,1] = 5 := by decide +kernel
theorem three : cost (alt 3 4) = (4+1)*(3+cost [1,1,1]) := by decide +kernel

end Leaves.Alternate
end
