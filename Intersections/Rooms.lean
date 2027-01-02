import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-497 · The first half of the list. -/

noncomputable section
namespace Intersections.Rooms

abbrev Profile := List (List ℕ)
abbrev Prices := List ℕ
def choices : List (List (List ℕ)) → List Profile
  | [] => [[]]
  | ws::rest => ws.flatMap fun w => (choices rest).map (w :: ·)
def profiles (n : ℕ) := choices ((List.range n).map fun i =>
  ((List.range n).erase i).permutations')
def lists (n : ℕ) : ℕ → List Prices
  | 0 => [[]]
  | k+1 => (List.range n).flatMap fun i => (lists n k).map (i :: ·)
def accepts (v : Profile) (p : Prices) : Bool :=
  p.contains 0 && (List.range v.length).all fun i =>
    let w := v[i]?.getD []
    (List.range w.length).all fun j =>
      decide (p[i]?.getD 0 ≤ p[w[j]?.getD 0]?.getD 0 + (j+1))
def prices (n : ℕ) (v : Profile) := (lists n n).filter (accepts v)
def count (n : ℕ) (v : Profile) := (prices n v).length
def balanced (n : ℕ) (v : Profile) : Prop :=
  v ∈ profiles n ∧ ∀ t < n-1,
    ((List.range n).map fun i => (v[i]?.getD [])[t]?.getD 0).Nodup

def twoGroups (h : ℕ) (v : Profile) : Prop :=
  ∃ side : ℕ → Bool, ((List.range (2*h)).filter side).length = h ∧
    ∀ i < 2*h, ∀ j ∈ (v[i]?.getD []).take (h-1), side i = side j

def earlyGroups : Prop :=
  ∀ h : ℕ, 2 ≤ h → ∀ v, balanced (2*h) v →
    (∀ u, balanced (2*h) u → count (2*h) u ≤ count (2*h) v) → twoGroups h v

-- Supporting lemmas
def grouped : Profile := [[1,2,3],[0,3,2],[3,0,1],[2,1,0]]
def cyclic : Profile := [[1,2,3],[2,3,0],[3,0,1],[0,1,2]]

set_option maxHeartbeats 4000000 in
theorem admissible : balanced 4 grouped ∧ balanced 4 cyclic := by
  have h : grouped ∈ profiles 4 ∧ cyclic ∈ profiles 4 := by decide +kernel
  constructor
  · refine ⟨h.1, ?_⟩
    intro t ht
    have : t = 0 ∨ t = 1 ∨ t = 2 := by omega
    rcases this with rfl | rfl | rfl <;> decide +kernel
  · refine ⟨h.2, ?_⟩
    intro t ht
    have : t = 0 ∨ t = 1 ∨ t = 2 := by omega
    rcases this with rfl | rfl | rfl <;> decide +kernel

theorem paired : twoGroups 2 grouped := by
  refine ⟨fun i => decide (i < 2), by decide +kernel, ?_⟩
  intro i hi
  have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> decide +kernel

theorem notPaired : ¬twoGroups 2 cyclic := by
  rintro ⟨f,h,hf⟩
  have h₁ := hf 0 (by decide) 1 (by decide +kernel)
  have h₂ := hf 1 (by decide) 2 (by decide +kernel)
  have h₃ := hf 2 (by decide) 3 (by decide +kernel)
  rw [show List.range (2*2) = [0,1,2,3] by decide] at h
  cases h₀ : f 0 <;> simp [← h₃, ← h₂, ← h₁, h₀] at h

set_option maxHeartbeats 5000000 in
theorem rents : count 4 grouped = 37 ∧ count 4 cyclic = 35 := by decide +kernel

end Intersections.Rooms
end
