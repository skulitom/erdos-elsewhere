import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-564 · Half credit for a straight line. -/

noncomputable section
namespace Geoboards.Credit

abbrev Point := ℤ × ℤ

def area (a b c : Point) :=
  (b.1-a.1)*(c.2-a.2)-(c.1-a.1)*(b.2-a.2)

def minors (a b c d : Point) : List ℤ :=
  [area b c d, -area a c d, area a b d, -area a b c]

def general (v : List ℤ) := !(v.contains 0)
def convex (v : List ℤ) := general v && (v.filter fun x => decide (x < 0)).length == 2

def samples (m n : ℕ) :=
  let p : ℕ → Point := fun i => (((i/n:ℕ):ℤ),((i%n:ℕ):ℤ))
  (List.range (m*n)).flatMap fun d =>
    (List.range d).flatMap fun c =>
      (List.range c).flatMap fun b =>
        (List.range b).map fun a => minors (p a) (p b) (p c) (p d)

def C (m n : ℕ) := ((samples m n).filter convex).length
def G (m n : ℕ) := ((samples m n).filter general).length
def D (m n : ℕ) := (samples m n).length

def half (m n : ℕ) : ℝ :=
  (2*(C m n:ℝ) + D m n - G m n) / (2*(D m n:ℝ))
def gain (n : ℕ) : ℝ := (n:ℝ)^4 * (half (n-1) (n+1) - half n n)
def between : Prop :=
  (∀ n : ℕ, 3 ≤ n → 0 < gain n ∧ gain n < 1) ∧
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |gain n - 1| < ε

-- Supporting lemmas
theorem balances (N T Q U A d : ℝ) :
    2*(d + (U-A-(N-2)*T)/2 + Q) + d - (d-(N-3)*T+3*Q) =
    2*d+U-A-T-Q := by ring
theorem halfTwo : half 2 2 = 1 := by
  have h : C 2 2 = 1 ∧ G 2 2 = 1 ∧ D 2 2 = 1 := by decide +kernel
  norm_num [half,h.1,h.2.1,h.2.2]
theorem first : (3:ℝ)^4*(53/70-47/63) = 9/10 := by norm_num
theorem sharp (a : ℝ) (k : a < 1) : |a-1| = 1-a := by
  rw [abs_of_neg (by linarith : a-1 < 0)]
  ring

end Geoboards.Credit
end
