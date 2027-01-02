import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-536 · Do the visibility corrections cluster? -/

noncomputable section
namespace Skyline.Clusters

def prodN (xs : List ℕ) := xs.foldr (· * ·) 1
def finiteProduct (q d : ℕ) : ℝ :=
  let idx := (List.range (d-1)).map (·+1)
  (prodN (idx.map fun a => (a*q+d-1)/d - a) : ℝ) /
    (prodN (idx.map fun a => q-a) : ℝ)
def offset (q : ℕ) :=
  (q:ℝ)*((List.range q).map fun (i : ℕ) =>
    ((i+1).factorial : ℝ)/((i:ℝ)+1)^(i+1) - finiteProduct q (i+1)).sum

def diffuse : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∃ N : ℕ,
    ∀ m : ℕ, N ≤ m → ∀ x : ℝ,
      (((List.range m).filter fun i =>
        decide (x ≤ offset (i+2) ∧ offset (i+2) ≤ x+δ)).length : ℝ) ≤ ε*m

-- Supporting lemmas
theorem first (q : ℕ) : finiteProduct q 1 = 1 := by simp [finiteProduct,prodN]
theorem even : finiteProduct 6 2 = 2/5 := by
  norm_num [finiteProduct, prodN, show List.range 1 = [0] from rfl]
theorem odd : finiteProduct 7 2 = 1/2 := by
  norm_num [finiteProduct, prodN, show List.range 1 = [0] from rfl]
theorem tail (x y : ℝ) (h' : x ≤ y) : |x-y| = y-x := by
  rw [abs_of_nonpos (by linarith)]
  ring

end Skyline.Clusters
end
