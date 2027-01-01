import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-198 · One flash per tick. -/

noncomputable section
namespace Homecoming.Beacon

def hit (n : ℕ) (f : List ℕ) (a v : ℕ) : Prop :=
  ∃ t ∈ List.range f.length, f[t]? = some ((a+v*t)%n)

def covers (n : ℕ) (f : List ℕ) : Prop :=
  (∀ x ∈ f, x < n) ∧ ∀ a ∈ List.range n, ∀ v ∈ List.range n, hit n f a v

def shortFilm : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ f, f.length ≤ 2*n-1 ∧ covers n f

-- Supporting lemmas
def six := [0,0,0,1,0,2,3,4,3,5]

theorem success : covers 6 six := by unfold covers hit; decide +kernel

theorem miss : ¬hit 6 [0,0,0,0,0,0,1,2,3,4,5] 2 3 := by unfold hit; decide +kernel

theorem five : covers 5 [0,0,0,0,0,1,2,3,4] := by unfold covers hit; decide +kernel

theorem stationary (n : ℕ) (f : List ℕ) (h : covers n f) (a : ℕ) (ha : a < n) :
    ∃ t < f.length, f[t]? = some a := by
  obtain ⟨t,u,v⟩ := h.2 a (List.mem_range.mpr ha) 0 (List.mem_range.mpr (by omega))
  exact ⟨t,List.mem_range.mp u,by simpa [Nat.mod_eq_of_lt ha] using v⟩

end Homecoming.Beacon
end
