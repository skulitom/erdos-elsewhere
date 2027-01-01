import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-032 · Three snapshots. -/

noncomputable section
namespace Bridges.Gaps

open Finset

def peak (x y z : ℤ) := max 0 (max x (max (x+y) (x+y+z)))

def total (n a b c d : ℕ) : ℕ :=
  ∑ i ∈ range (a+1), ∑ j ∈ range (b+1), ∑ k ∈ range (c+1),
    if i+j+k ≤ n then
      a.choose i * b.choose j * c.choose k * d.choose (n-(i+j+k)) *
        (peak (2*(i:ℤ)-a) (2*(j:ℤ)-b) (2*(k:ℤ)-c)).toNat
    else 0

def legal (n a b c d : ℕ) := 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ a+b+c+d = 2*n

/-- Representatives up to cyclic shifts. -/
def proposed (a b c d : ℕ) : Prop :=
  a%2 = 1 ∧ ((b=a ∧ c=a ∧ d=a) ∨ (b=a ∧ c=a ∧ d=a+2) ∨
    (b=a+2 ∧ c=a ∧ d=a+2) ∨ (b=a+2 ∧ c=a+2 ∧ d=a+2))

def spacing : Prop :=
  ∀ n ≥ 2, ∃ a b c d, legal n a b c d ∧ proposed a b c d ∧
    ∀ i j k l, legal n i j k l → total n i j k l ≤ total n a b c d

-- Supporting lemmas

theorem rotate (x y z w : ℤ) (h : x+y+z+w = 0) :
    peak x y z = x + peak y z w := by unfold peak; omega

theorem reflection (x y z : ℤ) :
    peak x y z + peak (-x) (-y) (-z) =
      peak x y z - min 0 (min x (min (x+y) (x+y+z))) := by unfold peak; omega

set_option maxHeartbeats 2000000 in
theorem eight : total 4 2 2 2 2 = 58 ∧ total 4 1 1 3 3 = 70 ∧
    total 4 1 3 1 3 = 71 := by decide +kernel

end Bridges.Gaps
end
