import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-470 · The twelve-step horizon. -/

noncomputable section
namespace Orbits.Ray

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

def ray (m r : ℕ) : Point := (4*((m:ℤ)+r)+1,2)
def eventualRays : Prop :=
  ∀ m k : ℕ, 1 ≤ k → k < m → ∃ d N : ℕ, 1 ≤ d ∧ ∀ r ≥ N,
    ∃ a b c, period m k (ray m r) a ∧ period m k (ray m (r+d)) b ∧
      period m k (ray m (r+2*d)) c ∧ c+a = 2*b

-- Supporting lemmas
theorem translation (u v x : ℤ) : 2*v-(2*u-x) = x+2*(v-u) := by ring
theorem rayOne : atTime 2 1 (ray 2 1) 18 = ray 2 1 := by decide +kernel
theorem rayTwo : atTime 2 1 (ray 2 2) 10 = ray 2 2 := by decide +kernel
theorem rayThree : atTime 2 1 (ray 2 3) 10 = ray 2 3 := by decide +kernel
theorem distinct : atTime 2 1 (ray 2 1) 10 ≠ ray 2 1 := by decide +kernel

end Orbits.Ray
end
