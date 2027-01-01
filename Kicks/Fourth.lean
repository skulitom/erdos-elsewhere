import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-385 · A penalty for consecutive drifts. -/

noncomputable section
namespace Kicks.Fourth

abbrev Word := List Bool
def balanced (m : ℕ) (v : Word) : Prop :=
  v.count true = m ∧ v.count false = m
-- Alternating subsequences of length j with specified first letter.
def ways (start : Bool) : Word → ℕ → ℕ
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, j+1 => ways start xs (j+1) + if x == start then ways (!start) xs j else 0
def coeff (v : Word) (j : ℕ) := ways true v j + ways false v j
def cancels (v : Word) (r : ℕ) : Prop :=
  ∀ j < r, ways true v j = ways false v j

def pairs (v : Word) :=
  (v.zip (v.drop 1 ++ v.take 1)).count (true,true)
def left (v : Word) (m : ℕ) := 12*(coeff v 4 + pairs v*(m-pairs v))
def fourth : Prop :=
  ∀ m : ℕ, 1 ≤ m →
    (∀ v, balanced m v → left v m ≤ m^2*(m^2-1)) ∧
    (∀ k : ℕ, 2*k ≤ m → ∃ v, balanced m v ∧ pairs v = k ∧ left v m = m^2*(m^2-1))

-- Supporting lemmas
def exampleWord := [true,false,true,false,true,true,false,false,true,true,false,false]
theorem wrap : pairs [true,false,false,true] = 1 := by decide +kernel
theorem budget : pairs exampleWord = 2 := by decide +kernel
theorem patterns : ways true exampleWord 4 = 73 ∧ ways false exampleWord 4 = 24 := by
  decide +kernel
theorem equality : left exampleWord 6 = 6^2*(6^2-1) := by decide +kernel

end Kicks.Fourth
end
