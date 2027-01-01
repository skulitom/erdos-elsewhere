import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-095 · Start anywhere. -/

noncomputable section
namespace Calls.Backup

abbrev Round (n : ℕ) := Fin n → Fin n
abbrev Schedule (n : ℕ) := List (Round n)

def matching {n : ℕ} (p : Round n) : Prop := ∀ u, p u ≠ u ∧ p (p u) = u

def wellFormed {n : ℕ} (s : Schedule n) := ∀ p ∈ s, matching p

/-- A fact may stay with its current holder or cross the current call. -/
def path {n : ℕ} : Schedule n → Fin n → Fin n → Prop
  | [], u, v => u = v
  | p :: ps, u, v => path ps u v ∨ path ps (p u) v

def succeeds {n : ℕ} (s : Schedule n) := ∀ u v : Fin n, path s u v

def spare {n : ℕ} (s : Schedule n) :=
  ∀ (a b : Schedule n) (p : Round n), s = a ++ p :: b → succeeds (a ++ b)

def cyclicStart : Prop :=
  ∀ d : ℕ, 0 < d → ∀ s : Schedule (2^d), s.length = d+1 →
    wellFormed s → spare s →
    ∀ a b : Schedule (2^d), s = a ++ b → succeeds (b ++ a)

-- Supporting lemmas
theorem stay {n : ℕ} (s : Schedule n) (u : Fin n) : path s u u := by
  induction s with
  | nil => rfl
  | cons p ps ih => exact Or.inl ih

theorem split_path {n : ℕ} (s t : Schedule n) (u v : Fin n) :
    path (s ++ t) u v ↔ ∃ w, path s u w ∧ path t w v := by
  induction s generalizing u with
  | nil => simp [path]
  | cons a s ih =>
    simp only [List.cons_append, path, ih]
    constructor
    · rintro (⟨w,h,g⟩ | ⟨w,h,g⟩)
      · exact ⟨w,Or.inl h,g⟩
      · exact ⟨w,Or.inr h,g⟩
    · rintro ⟨w,(h | h),g⟩
      · exact Or.inl ⟨w,h,g⟩
      · exact Or.inr ⟨w,h,g⟩

theorem insert_round {n : ℕ} (a b : Schedule n) (p : Round n)
    (h : succeeds (a ++ b)) : succeeds (a ++ p :: b) := by
  intro u v
  obtain ⟨w,h₁,h₂⟩ := (split_path a b u v).mp (h u v)
  exact (split_path a (p :: b) u v).mpr ⟨w,h₁,Or.inl h₂⟩

theorem move_first {n : ℕ} {s : Schedule n} {p : Round n} (h : spare (p :: s)) :
    succeeds (s ++ [p]) := by
  have g : succeeds s := h [] s p rfl
  exact insert_round s [] p (by simpa using g)

end Calls.Backup
end
