import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-366 · One retained leaf. -/

noncomputable section
namespace Generations.Singleton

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

def oneBest : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ p : ℝ, 0 < p → p < 1 → ∀ w, balanced m w →
    (retain p w).one ≤ (retain p (block true m ++ block false m)).one

-- Supporting lemmas
theorem diff (p : ℝ) :
    (retain p [true,false]).one - (retain p [false,true]).one =
      p^4*(1-p)*(4-p)/12 := by
  simp [retain, liftCounts]
  ring
theorem positive (p : ℝ) (hp : 0 < p) (h : p < 1) :
    (retain p [false,true]).one < (retain p [true,false]).one := by
  apply sub_pos.mp
  rw [diff]
  exact div_pos (mul_pos (mul_pos (pow_pos hp 4) (by linarith)) (by linarith)) (by norm_num)
theorem first : (retain (1/2) [true,false]).one = 25/256 := by norm_num [retain,liftCounts]
theorem second : (retain (1/2) [false,true]).one = 17/192 := by norm_num [retain,liftCounts]

end Generations.Singleton
end
