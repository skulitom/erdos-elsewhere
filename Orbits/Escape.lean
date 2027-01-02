import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-471 · How far from a small table?. -/

noncomputable section
namespace Orbits.Escape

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

def height (z : Point) := max z.1.natAbs z.2.natAbs
def cap (m : ℕ) := 16*m*(m-1)-2
def excursion : Prop :=
  ∀ m k : ℕ, 1 ≤ k → k < m →
    (∀ t, height (atTime m k (start m) t) ≤ cap m) ∧
    ((∃ t, height (atTime m k (start m) t) = cap m) ↔ k = 2 ∧ m%4 = 1)

-- Supporting lemmas
theorem away : atTime 2 1 (start 2) 5 = (15,6) := by decide +kernel
theorem smallRecord : height (atTime 2 1 (start 2) 5) = 15 := by decide +kernel
theorem five : height (19,318) = cap 5 := by decide
theorem nine : height (35,1150) = cap 9 := by decide
theorem thirteen : height (51,2494) = cap 13 := by decide

end Orbits.Escape
end
