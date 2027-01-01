import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Log

/-! EE-340 · Return at one circuit’s length. -/

noncomputable section
namespace Drifts.Return

abbrev RingWord := List Bool
def balanced (m : ℕ) (v : RingWord) :=
  v.length = 2*m ∧ (v.filter id).length = m
def block (m : ℕ) := List.replicate m true ++ List.replicate m false


def weight (v : RingWord) (i : ℕ) := if v.getD i false then 2 else 1
def routes (v : RingWord) (start : ℕ) : ℕ → List ℕ
  | 0 => (List.range v.length).map fun i => if i = start then 1 else 0
  | k+1 =>
    let r := routes v start k
    (List.range v.length).map fun i =>
      weight v i * r.getD ((i+1)%v.length) 0 +
      (3-weight v i) * r.getD ((i+v.length-1)%v.length) 0
def traceCount (v : RingWord) :=
  ((List.range v.length).map fun i => (routes v i v.length).getD i 0).sum
def scaled (m : ℕ) (v : RingWord) : ℝ :=
  (traceCount v : ℝ) * Nat.log 2 m / ((2*m : ℝ)*3^(2*m))

def logReturns : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m ≥ M,
    (∀ v, balanced m v → scaled m v < 1+ε) ∧
    (∃ v, balanced m v ∧ 1-ε < scaled m v)

-- Supporting lemmas
theorem small : traceCount [true,false,true,false] = 164 := by decide +kernel
theorem twice : traceCount (block 2 ++ block 2) = 16900 := by decide +kernel
theorem unit (v : RingWord) (i : ℕ) : weight v i + (3-weight v i) = 3 := by
  unfold weight
  split <;> decide
theorem size (v : RingWord) (s k : ℕ) : (routes v s k).length = v.length := by
  cases k <;> simp [routes]

end Drifts.Return
end
