import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-545 · Put the even leaves first. -/

noncomputable section
namespace Parses.Blocks

-- false = a, true = b. Allow at most h edges on a root-to-leaf path.
def trees : ℕ → Bool → List Bool → ℕ
  | 0, c, w => if w == [c] then 1 else 0
  | h+1, c, w =>
      if w == [c] then 1 else
        ((List.range (w.length-1)).map fun i =>
          trees h (!c) (w.take (i+1)) * trees h (!c) (w.drop (i+1))).sum

def ways (w : List Bool) := trees (w.length-1) false w

def sortedWord (w : List Bool) :=
  List.replicate (w.count false) false ++ List.replicate (w.count true) true

def blocks : Prop := ∀ w : List Bool, ways w ≤ ways (sortedWord w)

-- Supporting lemmas
theorem repeated (h : ℕ) (c : Bool) : trees h c [c] = 1 := by
  cases h <;> simp [trees]
theorem impossible (h : ℕ) : trees h false [] = 0 := by cases h <;> simp [trees]
theorem split : ways [false,false,true,true,false] = 1 := by decide +kernel
theorem together : ways [false,false,false,true,true] = 2 := by decide +kernel
theorem fixed (i j : ℕ) :
    sortedWord (List.replicate i false ++ List.replicate j true) =
      List.replicate i false ++ List.replicate j true := by
  have a : (List.replicate j true).count false = 0 := by
    exact List.count_eq_zero.mpr (by simp)
  have b : (List.replicate i false).count true = 0 := by
    exact List.count_eq_zero.mpr (by simp)
  simp [sortedWord, a, b]

end Parses.Blocks
end
