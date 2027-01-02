import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-472 · The fourth difference. -/

noncomputable section
namespace Orbits.Fourth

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

def forecast (r : ℕ) :=
  22916 + 61384*r + 75680*r.choose 2 + 44608*r.choose 3 + 10240*r.choose 4
def quarticReturn : Prop :=
  ∀ r : ℕ, period (9+4*r) 2 (start (9+4*r)) (forecast r)

-- Supporting lemmas
theorem initial : forecast 0 = 22916 := by decide +kernel
theorem nextTwo : forecast 1 = 84300 ∧ forecast 2 = 221364 := by decide +kernel
theorem fourth : forecast 4 + 6*forecast 2 + forecast 0 =
    10240 + 4*forecast 3 + 4*forecast 1 := by decide +kernel
theorem prediction : forecast 5 = 1583916 := by decide +kernel
theorem extrapolation : (22916:ℤ)-61384+75680-44608+10240 = 2844 := by decide

end Orbits.Fourth
end
