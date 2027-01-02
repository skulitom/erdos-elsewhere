import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-457 · Breaking up the alternation. -/

noncomputable section
namespace Traces.Double

abbrev Word := List Bool
def outputs : ℕ → Word → List Word
  | 0, w => [w]
  | _+1, [] => []
  | d+1, a::w => outputs d w ++ (outputs (d+1) w).map (a :: ·)
def pairs (l : List Word) := (l.map fun w => l.count w).sum
def score (d : ℕ) (v : Word) := pairs (outputs d v)
def best (n d : ℕ) (v : Word) :=
  v.length = n ∧ ∀ w : Word, w.length = n → score d v ≤ score d w

def blocks : Word → List ℕ
  | [] => []
  | [_] => [1]
  | a::b::w =>
    let rest := blocks (b::w)
    if a = b then 1::rest else (rest.headD 0+1)::rest.tail
def adjusted (l : List ℕ) := (List.range l.length).map fun i =>
  l[i]?.getD 0 + if i = 0 ∨ i+1 = l.length then 0 else 1
def balancedBlocks : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∃ v, best n 2 v ∧ (∀ a ∈ blocks v, 2 ≤ a) ∧
    ∀ a ∈ adjusted (blocks v), ∀ b ∈ adjusted (blocks v), a ≤ b+1

-- Supporting lemmas
theorem alternating : score 2 [false,true,false,true] = 12 := by decide +kernel
theorem broken : score 2 [false,true,true,false] = 10 := by decide +kernel
theorem cuts : blocks [false,true,false,true,false,false,true,false,true,true,false,true,false,true] = [5,4,5] := by decide +kernel
theorem equal : adjusted [5,4,5] = [5,5,5] := by decide +kernel

end Traces.Double
end
