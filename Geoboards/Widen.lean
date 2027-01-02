import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-561 · One more column of pegs. -/

noncomputable section
namespace Geoboards.Widen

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

def wider : Prop :=
  ∀ m n : ℕ, 4 ≤ m → 2 ≤ n →
    C m n * D m (n+1) < C m (n+1) * D m n

-- Supporting lemmas
theorem alternating (a b c d : Point) :
    area b c d - area a c d + area a b d - area a b c = 0 := by unfold area; ring
theorem inside : convex (minors (0,0) (5,0) (0,5) (1,1)) = false := by decide
theorem square : C 2 2 = 1 ∧ D 2 2 = 1 := by decide +kernel
theorem narrow : 750*495 < 276*1365 := by decide
theorem widerExample : 1038*495 > 276*1820 := by decide

end Geoboards.Widen
end
