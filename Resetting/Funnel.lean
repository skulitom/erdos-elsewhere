import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-373 · Where to put the second arrow. -/

noncomputable section
namespace Resetting.Funnel

-- false is A, true is B. The map b describes the special letter.
abbrev Word := List Bool
def run (n : ℕ) (b : ℕ → ℕ) : Word → ℕ → ℕ
  | [], i => i
  | x::xs, i => run n b xs (if x then b i else (i+1)%n)
def resets (n : ℕ) (b : ℕ → ℕ) (w : Word) : Bool :=
  (List.range n).all fun i => run n b w i == run n b w 0
def shortest (n : ℕ) (b : ℕ → ℕ) (k : ℕ) : Prop :=
  (∃ w : Word, w.length = k ∧ resets n b w = true) ∧
    ∀ w, resets n b w = true → k ≤ w.length
def block (i : ℕ) := List.replicate i false ++ [true]
def merge (d i : ℕ) := if i = 0 ∨ i = d then 1 else i

def bound (n : ℕ) := (n-1)*(n-2)/2 + (if n%2 = 0 then 1 else 0)
def farthest : Prop :=
  ∀ n : ℕ, 5 ≤ n → shortest n (merge (n/2+1)) (bound n) ∧
    ∀ d : ℕ, 2 ≤ d → d < n →
      ∃ w : Word, w.length ≤ bound n ∧ resets n (merge d) w = true

-- Supporting lemmas
def atBound (n : ℕ) (w : Word) :=
  w.length == bound n && resets n (merge (n/2+1)) w
theorem five : atBound 5 [true,false,false,false,false,true] = true := by decide +kernel
theorem six : atBound 6 ([true] ++ block 3 ++ block 5) = true := by decide +kernel
theorem seven : atBound 7 ([true] ++ block 6 ++ block 6) = true := by decide +kernel
theorem eight : atBound 8 ([true] ++ block 4 ++ block 7 ++ block 7) = true := by
  decide +kernel

end Resetting.Funnel
end
