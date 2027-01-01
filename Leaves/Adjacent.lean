import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-260 · The price of the cheapest pair. -/

noncomputable section
namespace Leaves.Adjacent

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

def price (w : Word) (i : ℕ) := w[i]?.getD 0 + w[i+1]?.getD 0

def joinAt (w : Word) (i : ℕ) :=
  w.take i ++ [price w i] ++ w.drop (i+2)

def greedy : ℕ → Word → ℕ
  | 0, _ => 0
  | t+1, w =>
    let ids := List.range (w.length-1)
    let m := (ids.map (price w)).foldl min w.sum
    let good := ids.filter fun i => price w i == m
    (good.map fun i => m+greedy t (joinAt w i)).foldl max 0

def mergeLoss : Prop :=
  ∀ w : Word, 2 ≤ w.length → (∀ i ∈ w, i = 1 ∨ i = 2) →
    2*greedy w.length w ≤ 2*cost w+w.sum

-- Supporting lemmas
theorem middle : joinAt [1,1,1,1] 1 = [1,2,1] := by decide +kernel
theorem rest : greedy 3 [1,2,1] = 7 := by decide +kernel
theorem worst : greedy 4 [1,1,1,1] = 9 := by decide +kernel
theorem best : cost [1,1,1,1] = 8 := by decide +kernel

end Leaves.Adjacent
end
