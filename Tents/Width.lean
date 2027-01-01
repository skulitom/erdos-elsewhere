import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-239 · One step short of a power of two. -/

noncomputable section
namespace Tents.Width

def bound (n : ℕ) (D : ℕ → Prop) (f : ℕ → ℝ) : Prop :=
  f 0 = 0 ∧ f n = 0 ∧ ∀ i d : ℕ, D d → d ≤ i → i+d ≤ n →
    2*f i ≤ 2+f (i-d)+f (i+d)

def dyadic (d : ℕ) : Prop := ∃ j : ℕ, d = 2^j


def uniformSlack : Prop :=
  ∀ r n : ℕ, 1 ≤ r → 2^(r-1) < n → n ≤ 2^r →
    ∀ f, bound n dyadic f → ∀ i ≤ n, 3*f i ≤ 2*(r : ℝ)+12

-- Supporting lemmas
def quad (n x : ℝ) := x*(n-x)

theorem secondDiff (n x d : ℝ) :
    2*quad n x - quad n (x-d) - quad n (x+d) = 2*d^2 := by unfold quad; ring

theorem step (x y z : ℝ) (h : 2*y ≤ x+z) (hx : x ≤ y) (hz : z ≤ y) :
    x = y ∧ z = y := by constructor <;> linarith

theorem propagate (x y z a b : ℝ) (h : 2*y ≤ 2+x+z) (hx : x ≤ a) (hz : z ≤ b) :
    y ≤ 1+(a+b)/2 := by linarith

theorem centerSeven (a b c : ℝ) (ha : a ≤ 12/5) (hb : b ≤ 14/5)
    (h : 2*c ≤ 2+a+b) : c ≤ 18/5 := by linarith

end Tents.Width
end
