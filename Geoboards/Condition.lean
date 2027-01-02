import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-562 · Redraw every collinear sample. -/

noncomputable section
namespace Geoboards.Condition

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

def opposite : Prop :=
  ∀ m n : ℕ, 3 ≤ m → 2 ≤ n →
    C m (n+1) * G m n < C m n * G m (n+1)

-- Supporting lemmas
theorem rejects (v : List ℤ) (h : v.contains 0 = true) : convex v = false := by
  unfold convex general
  rw [h]
  rfl
theorem degenerate : general (minors (0,0) (1,0) (2,0) (0,1)) = false := by decide
theorem twoRows : C 2 3 = 9 ∧ G 2 3 = 9 := by decide +kernel
theorem reverseStep : 276*78 < 70*324 ∧ 276*126 > 70*495 := by decide

end Geoboards.Condition
end
