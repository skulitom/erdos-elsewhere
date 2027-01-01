import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-258 · How many optimal shapes?. -/

noncomputable section
namespace Leaves.Ties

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

def ways (w : Word) := (opt w.length w).2

def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

def fibCeiling : Prop :=
  ∀ w : Word, 2 ≤ w.length → (∀ x ∈ w, x = 1 ∨ x = 2) →
    ways w ≤ fib w.length

-- Supporting lemmas
theorem two : ways [1,2] = fib 2 := by decide +kernel
theorem three : ways [1,1,1] = fib 3 := by decide +kernel
theorem four : ways [1,1,1,2] = fib 4 := by decide +kernel
theorem more : ways [1,1,1,2] > ways [1,1,1,1] := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem seven : ways [1,1,1,2,1,1,1] = 12 := by decide +kernel

end Leaves.Ties
end
