import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-374 · How many fastest words?. -/

noncomputable section
namespace Resetting.Choices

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
def many (n : ℕ) (b : ℕ → ℕ) (ws : List Word) : Prop :=
  ws.Nodup ∧ ∀ w ∈ ws, resets n b w = true ∧
    ∀ u, resets n b u = true → w.length ≤ u.length

def lots : Prop :=
  ∀ n : ℕ, 15 ≤ n → ∃ d : ℕ, 2 ≤ d ∧ d < n ∧
    ∃ ws : List Word, many n (merge d) ws ∧ 2^n ≤ ws.length^3

-- Supporting lemmas
def first := [true,false,false,false,false,true,false,false,true,false,false,false,false,true]
def second := [true,false,false,true,false,false,false,false,true,false,false,false,false,true]
theorem different : first ≠ second ∧ first.length = 14 ∧ second.length = 14 := by
  decide +kernel
theorem resetFirst : ((List.range 7).map (run 7 (merge 5) first)) = List.replicate 7 1 := by
  decide +kernel
theorem resetSecond : ((List.range 7).map (run 7 (merge 5) second)) = List.replicate 7 1 := by
  decide +kernel
theorem cutoff : (25 : ℕ)^3 < 2^14 ∧ 2^15 ≤ (75 : ℕ)^3 := by decide +kernel

end Resetting.Choices
end
