import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-367 · Two retained leaves change the order. -/

noncomputable section
namespace Generations.Pair

abbrev Schedule := List Bool
-- false = two children on success, true = three. Earliest generation first.
def block (k : Bool) (m : ℕ) := List.replicate m k
def balanced (m : ℕ) (v : Schedule) : Prop := v.count true = m ∧ v.count false = m
structure Counts where
  zero : ℝ
  one : ℝ
  two : ℝ

def liftCounts (k : Bool) (c : Counts) : Counts :=
  let a := c.zero
  let b := c.one
  if k then ⟨(2+a^3)/3,a^2*b,a^2*c.two+a*b^2⟩
  else ⟨(1+a^2)/2,a*b,a*c.two+b^2/2⟩
def retain (p : ℝ) : Schedule → Counts
  | [] => ⟨1-p,p,0⟩
  | k::v => liftCounts k (retain p v)

def twoBest : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ p : ℝ, 0 < p → p < 1 →
    ∃ i ≤ m, ∀ w, balanced m w →
      (retain p w).two ≤
        (retain p (block true i ++ block false m ++ block true (m-i))).two

-- Supporting lemmas
theorem diff (p : ℝ) :
    (retain p [true,false]).two - (retain p [false,true]).two =
      p^4*(-12+20*p-5*p^2)/24 := by
  simp [retain, liftCounts]
  ring
theorem half : (retain (1/2) [true,false]).two < (retain (1/2) [false,true]).two := by
  apply sub_neg.mp
  rw [diff]; norm_num
theorem fourFifths : (retain (4/5) [false,true]).two < (retain (4/5) [true,false]).two := by
  apply sub_pos.mp
  rw [diff]; norm_num
theorem oneStep (p : ℝ) : (retain p [true]).two = (1-p)*p^2 := by
  simp [retain,liftCounts]

end Generations.Pair
end
