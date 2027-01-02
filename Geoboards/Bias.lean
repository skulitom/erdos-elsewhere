import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-563 · When the square loses. -/

noncomputable section
namespace Geoboards.Bias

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

def prob (m n : ℕ) := (C m n : ℝ) / D m n
def phi (d : ℕ) := ((List.range d).filter fun i => Nat.gcd i d == 1).length
def correction (n : ℕ) : ℝ :=
  (((List.range n).map fun i =>
    if i+1 ∣ n then (phi (i+1) : ℝ)/(i+1:ℕ) else 0)).sum

def stable : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 3 ≤ n →
    |(n:ℝ)^4*(prob (n-1) (n+1) - prob n n) +
      12*correction n - (36/Real.pi^2)*Real.log n - c| < ε

-- Supporting lemmas
theorem phiExample : phi 1 = 1 ∧ phi 6 = 2 ∧ phi 7 = 6 := by decide +kernel
theorem divisorsSix :
    (List.range 6).map (fun i => if i+1 ∣ 6 then phi (i+1) else 0) =
      [1,1,2,0,0,2] := by decide +kernel
theorem sumSix : (1:ℝ)+1/2+2/3+2/6 = 5/2 := by norm_num
theorem shift (x q : ℤ) :
    (x-(2*q+1))*(x+(2*q+1))-x^2+1 = -4*q*(q+1) := by ring
theorem divisible (n q : ℤ) :
    (n*q-(2*q-1))*(n*q+(2*q+1))-(n*q)^2+1 =
      -4*q*(q+1)+2*(n*q+2*q+1) := by ring
theorem seventh : 120106*211876 > 130768*194580 := by decide

end Geoboards.Bias
end
