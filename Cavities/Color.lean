import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-453 · One color of cavities. -/

noncomputable section
namespace Cavities.Color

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

def parity (u : Cell) := (u.1+u.2.1+u.2.2)%2
def oneColor : Prop :=
  ∀ n : ℕ, 0 < n → ∃ h, legal n h ∧
    (∀ u ∈ h, ∀ v ∈ h, parity u = parity v) ∧
    ∀ g, legal n g → g.length ≤ h.length

-- Supporting lemmas
theorem face : near (1,2,1) (0,2,1) = true := by decide +kernel
theorem diagonal : near (1,2,1) (0,2,2) = false := by decide +kernel
theorem connectors : [(1,2,1),(1,2,3),(3,1,2),(3,3,2)].map parity =
    [0,0,0,0] := by decide +kernel
theorem bridge {h : List Cell} (a : solid 5 h (1,2,1)) (b : solid 5 h (0,2,1)) :
    Escape 5 h (1,2,1) :=
  .step a face (.start b (Or.inl (Or.inl rfl)))

end Cavities.Color
end
