import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-469 · An extra row changes the period. -/

noncomputable section
namespace Orbits.Side

abbrev Point := ℤ × ℤ
-- Multiply coordinates by four. Select the forward support vertex.
def pivot (m k : ℕ) (z : Point) : Point :=
  let a := (4:ℤ)*m
  let b := a-4*k
  let x := z.1
  let y := z.2
  if x < 0 ∧ 0 < y then (0,0)
  else if y < 0 ∧ x < a then (a,0)
  else if a < x ∧ x+y < a+b then (a,b)
  else if a+b < x+y ∧ y < a then (b,a)
  else if a < y ∧ 0 < x then (0,a)
  else z
def step (m k : ℕ) (z : Point) : Point :=
  let v := pivot m k z
  (2*v.1-z.1, 2*v.2-z.2)
def atTime (m k : ℕ) (z : Point) : ℕ → Point
  | 0 => z
  | t+1 => step m k (atTime m k z t)
def period (m k : ℕ) (z : Point) (t : ℕ) :=
  0 < t ∧ atTime m k z t = z ∧ ∀ j, 0 < j → j < t → atTime m k z j ≠ z
def start (m : ℕ) : Point := (4*(m:ℤ)+1,2)

def side (m j : ℕ) : Point := (4*(m:ℤ)+1,4*(j:ℤ)+2)
def guess (m j : ℕ) :=
  if m%2 = j%2 then 8*m-2 else if m%2 = 0 then 16*m-14 else 16*m^2-12*m-6
def sideReturns : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ j < m, period m 1 (side m j) (guess m j)

-- Supporting lemmas
theorem first : step 2 1 (side 2 0) = (7,6) := by decide +kernel
theorem second : atTime 2 1 (side 2 0) 2 = (1,10) := by decide +kernel
theorem closes : atTime 2 1 (side 2 0) 14 = side 2 0 := by decide +kernel
theorem other : atTime 2 1 (side 2 1) 18 = side 2 1 := by decide +kernel
theorem jump : guess 7 0 = 694 ∧ guess 7 1 = 54 := by decide

end Orbits.Side
end
