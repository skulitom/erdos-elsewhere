import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-331 · One helper for everyone. -/

noncomputable section
namespace Catalysts.Common

structure Case where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ

def legal (n : ℕ) (u : Case) : Prop :=
  0 < u.d ∧ u.d+2 ≤ u.b ∧ u.b+2 ≤ u.a ∧ u.a ≤ 2*u.b ∧
  u.a+4 ≤ u.c ∧ u.c ≤ n ∧ u.a^2 ≤ u.b*u.c ∧ u.a*u.d ≤ u.b^2

def x (u : Case) := [u.c-2,u.a+2,u.b-1,u.d+1]
def y (u : Case) := [u.c,u.a-1,u.b+1,u.d]
abbrev Vec := List ℕ
def tensor (s t : Vec) := s.flatMap fun i => t.map (i * ·)
def place (u : ℕ) : Vec → Vec
  | [] => [u]
  | r::s => if r ≤ u then u::r::s else r :: place u s
def sortDesc (v : Vec) := v.foldr place []
def test : Vec → Vec → ℕ → ℕ → Bool
  | [], [], a, b => a == b
  | r::rs, t::ts, a, b => a+r ≤ b+t && test rs ts (a+r) (b+t)
  | _, _, _, _ => false
def major (v w : Vec) := test (sortDesc v) (sortDesc w) 0 0

def helps (u : Case) (z : Vec) := major (tensor (x u) z) (tensor (y u) z)

def oneHelper : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 2 ≤ n → ∃ z : Vec, z ≠ [] ∧ z.length ≤ n^C ∧
    (∀ t ∈ z, 0 < t) ∧ ∀ u : Case, legal n u → helps u z = true

-- Supporting lemmas
def first : Case := ⟨5,3,9,1⟩
def second : Case := ⟨6,3,12,1⟩
theorem failure : major (x first) (y first) = false := by decide +kernel
theorem conflict : helps first [2,1] = false ∧ helps second [5,3] = false := by decide +kernel
theorem corrected : helps first [2,3,4,6] = true := by decide +kernel
theorem both : helps second [2,3,4,6] = true := by decide +kernel

end Catalysts.Common
end
