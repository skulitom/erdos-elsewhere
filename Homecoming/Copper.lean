import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-199 · Listen to the copper. -/

noncomputable section
namespace Homecoming.Copper

inductive Net where
  | leaf
  | series (a b : Net)
  | parallel (a b : Net)

open Net

def size : Net → ℕ
  | leaf => 1
  | series a b | parallel a b => size a + size b

def pass (p : ℝ) : Net → ℝ
  | leaf => p
  | series a b => pass p a * pass p b
  | parallel a b => 1 - (1-pass p a)*(1-pass p b)

def conductance : Net → ℝ
  | leaf => 1
  | series a b => ((conductance a)⁻¹ + (conductance b)⁻¹)⁻¹
  | parallel a b => conductance a + conductance b

def sixthRoot : Prop :=
  ∀ a b : Net, size a = size b → (∀ p : ℝ, 0 ≤ p → p ≤ 1 → pass p a = pass p b) →
    conductance a ^ 6 ≤ (size a : ℝ) * conductance b ^ 6

-- Supporting lemmas
def D := series leaf leaf
def Y := parallel leaf D
def Z := parallel leaf Y
def H := parallel leaf Z
def A := series leaf (parallel leaf leaf)
def B := series leaf (parallel leaf (parallel leaf leaf))
def low := series H (parallel leaf (series Y Z))
def high := parallel D (parallel A (series leaf (parallel A B)))

theorem lengths : size low = 13 ∧ size high = 13 := by decide +kernel

set_option maxHeartbeats 1400000 in
theorem sameCurve (p : ℝ) : pass p low = pass p high := by
  simp only [low,high,H,Z,Y,D,A,B,pass]
  ring

theorem readings : conductance low = 217/174 ∧ conductance high = 305/174 := by
  norm_num [low,high,H,Z,Y,D,A,B,conductance]

theorem eighthFails : 13*conductance low ^ 8 < conductance high ^ 8 := by
  rw [readings.1,readings.2]; norm_num

def replace : Net → Net → Net
  | leaf, w => w
  | series a b, w => series (replace a w) (replace b w)
  | parallel a b, w => parallel (replace a w) (replace b w)

theorem composed (p : ℝ) (a w : Net) : pass p (replace a w) = pass (pass p w) a := by
  induction a <;> simp_all [replace,pass]

theorem scaled (a w : Net) : conductance (replace a w) = conductance a * conductance w := by
  induction a with
  | leaf => simp [replace,conductance]
  | parallel a b i j => simp only [replace,conductance,i,j,add_mul]
  | series a b i j =>
    simp only [replace,conductance,i,j,mul_inv_rev]
    rw [← mul_add, mul_inv_rev, inv_inv]

end Homecoming.Copper
end
