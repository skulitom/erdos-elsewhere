import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-407 · How many ladders sound alike?. -/

noncomputable section
namespace Ladders.Echo

abbrev Gaps := List ℕ
def valid (v : Gaps) := ∀ x ∈ v, x = 1 ∨ x = 2
def add : List ℕ → List ℕ → List ℕ
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => (x+y)::add xs ys
-- Coefficients in increasing order. The second list omits the new rung factor.
def advance (p : List ℕ × List ℕ) (g : ℕ) :=
  let h := add p.2 (p.1.map fun t => 2*g*t)
  (add p.1 (0::h),h)
def counts (v : Gaps) := (v.foldl advance ([0,1],[1])).1
def total (v : Gaps) := (counts v).sum
def copies (x k : ℕ) := List.replicate k x

def family (k : ℕ) (W : List Gaps) : Prop :=
  W.Nodup ∧ (∀ v ∈ W, valid v ∧ v.length = 3^k-1) ∧
    ∀ v ∈ W, ∀ w ∈ W, counts v = counts w
def echoLimit : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    (∀ W, family k W → W.length ≤ 2^k) ∧
    (∃ W, family k W ∧ W.length = 2^k)

-- Supporting lemmas
def a : Gaps := [1,2,1,1,2,2,1,2]
def b : Gaps := [1,2,2,1,2,1,1,2]
theorem different : [a,a.reverse,b,b.reverse].Nodup := by decide +kernel
theorem first : counts a = [0,9,360,4104,20496,52832,75264,59648,24576,4096] := by
  decide +kernel
theorem second : counts a = counts b := by decide +kernel
theorem flips : counts a.reverse = counts a ∧ counts b.reverse = counts a := by
  decide +kernel
theorem totalCheck : total b = 241385 := by decide +kernel

end Ladders.Echo
end
