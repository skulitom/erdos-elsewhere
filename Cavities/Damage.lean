import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-455 · One more cube breaks away. -/

noncomputable section
namespace Cavities.Damage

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

def strong (n : ℕ) (h : List Cell) :=
  legal n h ∧ ∀ v, solid n h v → attached n (v::h)
def density (n : ℕ) (h : List Cell) : ℝ := (h.length:ℝ)/(n:ℝ)^3
def damageLimit : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    (∃ h, strong n h ∧ 11/32-ε < density n h) ∧
    (∀ g, strong n g → density n g < 11/32+ε)

-- Supporting lemmas
theorem fraction : (22:ℝ)/4^3 = 11/32 := by norm_num
theorem gain : (1:ℝ)/3 < 11/32 := by norm_num
theorem twoWays {n : ℕ} {h : List Cell} {u a b v : Cell}
    (x : solid n (v::h) u) (y : solid n h a) (z : solid n h b)
    (ha : near u a) (hb : near u b) (pa : rim n a) (pb : rim n b)
    (d : a ≠ b) : Escape n (v::h) u := by
  by_cases c : a = v
  · have e : b ≠ v := by rw [← c]; exact Ne.symm d
    exact .step x hb (.start ⟨z.1, by simp [e,z.2]⟩ pb)
  · exact .step x ha (.start ⟨y.1, by simp [c,y.2]⟩ pa)
theorem neighbors : near (1,1,1) (1,1,0) = true ∧ near (1,1,1) (1,1,2) = true := by
  decide +kernel

end Cavities.Damage
end
