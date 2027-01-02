import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum

/-! EE-541 · The last winning square. -/

noncomputable section
namespace Torsion.Square

abbrev Site := ℤ × ℤ

def side (n : ℕ) := (Finset.range n).image (fun i : ℕ => (i : ℤ))
def box (n : ℕ) := (side n) ×ˢ (side n)

def val (S : Finset Site) (u : Site → ℝ) (p : Site) :=
  if p ∈ S then u p else 0

def solution (S : Finset Site) (u : Site → ℝ) : Prop :=
  ∀ p ∈ S, 4*u p = 4 + val S u (p.1-1,p.2) + val S u (p.1+1,p.2)
      + val S u (p.1,p.2-1) + val S u (p.1,p.2+1)

def total (S : Finset Site) (t : ℝ) : Prop :=
  ∃ u, solution S u ∧ t = ∑ p ∈ S, u p

def lastSquare : Prop :=
  ∀ m : ℕ, 1 ≤ m →
    (∀ S : Finset Site, S.card = m^2 →
      ∀ a b : ℝ, total (box m) a → total S b → b ≤ a) ↔ m ≤ 6

-- Supporting lemmas
theorem size (m : ℕ) : (box m).card = m^2 := by
  simp [box, side, Finset.card_image_of_injective _ Nat.cast_injective, pow_two]
theorem lone (p : Site) : total {p} 1 := by
  refine ⟨fun _ => 1, ?_, by simp⟩
  intro q h
  simp only [Finset.mem_singleton] at h
  subst q
  rcases p with ⟨i,j⟩
  simp [val]
theorem four (a b c d : ℝ)
    (h₁ : 4*a = 4+b+c) (h₂ : 4*b = 4+a+d) (h₃ : 4*c = 4+a+d)
    (h₄ : 4*d = 4+b+c) : a+b+c+d = 8 := by linarith
theorem nine (corner edge center : ℝ)
    (h : 4*corner = 4+2*edge) (g : 4*edge = 4+2*corner+center)
    (k : 4*center = 4+4*edge) : 4*corner+4*edge+center = 59/2 := by linarith

end Torsion.Square
end
