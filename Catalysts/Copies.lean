import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-332 · Three copies or four?. -/

noncomputable section
namespace Catalysts.Copies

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

def copies (v : Vec) : ℕ → Vec
  | 0 => [1]
  | k+1 => tensor v (copies v k)
def passes (u : Case) (k : ℕ) := major (copies (x u) k) (copies (y u) k)

def threeOrFour : Prop :=
  ∀ u : Case, legal u.c u → passes u 3 = true ∨ passes u 4 = true

-- Supporting lemmas
def a : Case := ⟨8,5,13,3⟩
def b : Case := ⟨23,21,27,19⟩
theorem admissible : legal 13 a ∧ legal 27 b := by
  unfold legal a b
  decide
theorem failThree : passes a 3 = false := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem passFour : passes a 4 = true := by decide +kernel
theorem passThree : passes b 3 = true := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem failFour : passes b 4 = false := by decide +kernel

end Catalysts.Copies
end
