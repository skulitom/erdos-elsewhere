import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-376 · A button press goes missing. -/

noncomputable section
namespace Resetting.Deletion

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

def inward (d i : ℕ) := if i = 0 then 1 else if i = d then d-1 else i
def robust (n d : ℕ) (w : Word) : Bool :=
  let dest := run n (inward d) w 0
  let works := fun v => (List.range n).all fun i => run n (inward d) v i == dest
  works w && (List.range w.length).all fun j => works (w.take j ++ w.drop (j+1))
def plan (n : ℕ) : Word := true :: (List.replicate (n-2) [false,true,true]).flatten
def oneLoss : Prop :=
  ∀ n d : ℕ, 4 ≤ n → 2 ≤ d → d < n →
    (plan n).length = 3*n-5 ∧ robust n d (plan n) = true ∧
      ∀ w, robust n d w = true → 3*n-5 ≤ w.length

-- Supporting lemmas
theorem four : robust 4 2 (plan 4) = true := by decide +kernel
theorem five : robust 5 3 (plan 5) = true ∧ run 5 (inward 3) (plan 5) 0 = 2 := by
  decide +kernel
theorem seven : robust 7 6 (plan 7) = true := by decide +kernel
theorem missing : robust 5 3 (plan 4) = false := by decide +kernel
theorem fixed (d : ℕ) (h : 2 ≤ d) : inward d ((d-1+1)% (d+1)) = d-1 := by
  rw [show d-1+1=d by omega, Nat.mod_eq_of_lt (by omega)]
  simp [inward, show d ≠ 0 by omega]

end Resetting.Deletion
end
