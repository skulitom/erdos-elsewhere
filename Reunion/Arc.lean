import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-100 · One empty arc, revisited. -/

noncomputable section
namespace Reunion.Arc

/-- A finite mixture of assignments of the n named points to m equal arcs.
Every assignment in the mixture misses exactly one label. -/
def law (m n : ℕ) : Prop :=
  ∃ (k : ℕ) (w : ℕ → ℝ) (x : ℕ → Fin n → Fin m),
    (∀ r < k, 0 ≤ w r) ∧ ((List.range k).map w).sum = 1 ∧
    (∀ r < k, ∃! a : Fin m, ∀ i, x r i ≠ a) ∧
    ∀ i j u v : Fin n, [i,j,u,v].Nodup → ∀ a b c d : Fin m,
      ((List.range k).map (fun r =>
        if x r i = a ∧ x r j = b ∧ x r u = c ∧ x r v = d
        then w r else 0)).sum * (m:ℝ)^4 = 1

/-- The proposed upper bound on the loss, with a nonnegative right hand
side before squaring the inequality involving the square root. -/
def lastArc : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m ≥ M, ∃ n : ℕ, 4 ≤ n ∧
    2 * (m:ℝ)^3 ≤ ((n:ℝ) + (5/4+ε)*m)^2 ∧ law m n

-- Supporting lemmas
theorem count_square (x : ℝ) :
    (x*(x-1))^2 = x*(x-1)*(x-2)*(x-3) + 4*x*(x-1)*(x-2) + 2*x*(x-1) := by ring

theorem empty_mass (d m : ℝ) (hd : 0 < d) (h : d^2 ≤ m*d) : d ≤ m := by
  exact le_of_mul_le_mul_right (by nlinarith : d*d ≤ m*d) hd

theorem integer_pair (x a : ℤ) : 0 ≤ (x-a)*(x-a-1) := by
  by_cases h : x ≤ a
  · exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  · exact mul_nonneg (by omega) (by omega)

theorem integer_test (x a b : ℤ) :
    0 ≤ (x-a)*(x-a-1)*((x-b)*(x-b-1)) :=
  mul_nonneg (integer_pair x a) (integer_pair x b)

def quartic (s x : ℝ) :=
  s^4-s - 4*s^2*(s-1)*x + 2*(s-1)*(3*s-1)*x*(x-1) -
    4*(s-1)*x*(x-1)*(x-2) + x*(x-1)*(x-2)*(x-3)

theorem factorial_expansion (q x : ℝ) :
    (x-(q^2-q))*(x-(q^2-q)-1)*((x-(q^2+q))*(x-(q^2+q)-1)) =
      quartic (q^2) x := by unfold quartic; ring

theorem leading_sign (h : ℝ) (ha : 0 < h) (hb : h < 1) :
    4*h*(h-1) < 0 := by
  exact mul_neg_of_pos_of_neg (by linarith) (by linarith)

theorem second_moment (t A B : ℝ) :
    (t^2)^2 + A*t^2+B*(2*t)^2 = t^4+t^2*(A+4*B) := by ring

theorem third_moment (t J : ℝ) :
    (-t^2)^3 + (t-2*J)*t^3+J*(2*t)^3 = -t^6+t^4+6*J*t^3 := by ring

theorem fourth_moment (t A B : ℝ) :
    (-t^2)^4 + A*t^4+B*(2*t)^4 = t^8+t^4*((A+4*B)+12*B) := by ring

end Reunion.Arc
end
