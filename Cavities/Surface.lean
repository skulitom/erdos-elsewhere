import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-454 · What is the shell worth?. -/

noncomputable section
namespace Cavities.Surface

abbrev Cell := ℕ × ℕ × ℕ
def inside (n : ℕ) (u : Cell) :=
  u.1 < n ∧ u.2.1 < n ∧ u.2.2 < n
def diff (a b : ℕ) := a-b+(b-a)
def near (u v : Cell) : Bool :=
  decide (diff u.1 v.1 + diff u.2.1 v.2.1 + diff u.2.2 v.2.2 = 1)
def edge (n i : ℕ) := i = 0 ∨ i+1 = n
def rim (n : ℕ) (u : Cell) := edge n u.1 ∨ edge n u.2.1 ∨ edge n u.2.2
def solid (n : ℕ) (h : List Cell) (u : Cell) := inside n u ∧ u ∉ h
inductive Escape (n : ℕ) (h : List Cell) : Cell → Prop where
  | start {u} : solid n h u → rim n u → Escape n h u
  | step {u v} : solid n h u → near u v → Escape n h v → Escape n h u
def attached (n : ℕ) (h : List Cell) :=
  ∀ u, solid n h u → Escape n h u
def isolated (n : ℕ) (h : List Cell) :=
  h.Nodup ∧ (∀ u ∈ h, inside n u) ∧ ∀ u ∈ h, ∀ v ∈ h, near u v = false
def legal (n : ℕ) (h : List Cell) := isolated n h ∧ attached n h

def scaled (n : ℕ) (h : List Cell) : ℝ :=
  (5*(h.length:ℝ)-2*(n:ℝ)^3)/(n:ℝ)^2
def surfaceTerm : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    (∃ h, legal n h ∧ c-ε < scaled n h) ∧ (∀ g, legal n g → scaled n g < c+ε)

-- Supporting lemmas
theorem counted (n : ℤ) : 3*n^2*(n-1)+6*n^2 = 3*n^3+3*n^2 := by ring
theorem upper (n h : ℤ) (a : n^3-h ≤ 3*n^3+3*n^2-6*h) :
    5*h ≤ 2*n^3+3*n^2 := by linarith
theorem directions : ([0,1,4,2,3] : List ℕ).Nodup := by decide +kernel
theorem correction (n h : ℤ) : 5*(h+1)-2*n^3 = (5*h-2*n^3)+5 := by ring

end Cavities.Surface
end
