import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-456 · Stitching layers together. -/

noncomputable section
namespace Cavities.Torus

abbrev Cell := ℕ × ℕ × ℕ
def inside (n : ℕ) (u : Cell) :=
  u.1 < n ∧ u.2.1 < n ∧ u.2.2 < n
def diff (a b : ℕ) := a-b+(b-a)

def cyclic (n a b : ℕ) := min (diff a b) (n - diff a b)
def near (n : ℕ) (u v : Cell) : Bool :=
  decide (cyclic n u.1 v.1 + cyclic n u.2.1 v.2.1 + cyclic n u.2.2 v.2.2 = 1)
def connected (n : ℕ) (h : List Cell) :=
  let keep := fun u => inside n u ∧ u ∉ h
  ∀ P : Cell → Prop, (∃ a, keep a ∧ P a) →
    (∀ a b, keep a → keep b → P a → near n a b → P b) →
    ∀ u, keep u → P u
def good (n : ℕ) (h : List Cell) :=
  h.Nodup ∧ (∀ u ∈ h, inside n u) ∧ (∀ u ∈ h, ∀ v ∈ h, near n u v = false) ∧
    ∀ d : List Cell, d.length ≤ 2 → connected n (d ++ h)
def target (m : ℕ) := 9*m^3 - (2*m-1)
def seamCost : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    (∃ h, good (3*m) h ∧ h.length = target m) ∧
    ∀ g, good (3*m) g → g.length ≤ target m

-- Supporting lemmas
theorem incidences (m h : ℤ) (a : 6*h ≤ 3*((3*m)^3-h)) : h ≤ 9*m^3 := by linarith
theorem joinCount (m : ℕ) (h : 1 ≤ m) : 2*(m-1)+1 = 2*m-1 := by omega
theorem examples : target 2 = 69 ∧ target 3 = 238 := by decide +kernel
theorem wrap : near 6 (0,2,3) (5,2,3) = true := by decide +kernel

end Cavities.Torus
end
