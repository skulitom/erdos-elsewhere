import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-093 · Only forward and backward. -/

noncomputable section
namespace Calls.Orders

abbrev Round (n : ℕ) := Fin n → Fin n
abbrev Schedule (n : ℕ) := List (Round n)

def matching {n : ℕ} (p : Round n) : Prop := ∀ u, p u ≠ u ∧ p (p u) = u

def wellFormed {n : ℕ} (s : Schedule n) := ∀ p ∈ s, matching p

/-- A fact may stay with its current holder or cross the current call. -/
def path {n : ℕ} : Schedule n → Fin n → Fin n → Prop
  | [], u, v => u = v
  | p :: ps, u, v => path ps u v ∨ path ps (p u) v

def succeeds {n : ℕ} (s : Schedule n) := ∀ u v : Fin n, path s u v

def onlyTwo : Prop :=
  ∀ N : ℕ, ∃ d : ℕ, N+2 ≤ d ∧ ∃ s : Schedule (2^d),
    s.length = d ∧ wellFormed s ∧ s.Nodup ∧ succeeds s ∧
    ∀ t : Schedule (2^d), t.Perm s → succeeds t → t = s ∨ t = s.reverse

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

theorem reverse_path {n : ℕ} {s : Schedule n} (h : wellFormed s) (u v : Fin n)
    (e : path s u v) : path s.reverse v u := by
  induction s generalizing u v with
  | nil =>
    change u = v at e
    exact e.symm
  | cons p s ih =>
    have hp := h p (by simp)
    have hs : wellFormed s := fun a ha => h a (List.mem_cons_of_mem _ ha)
    rw [List.reverse_cons, split_path]
    rcases e with e | e
    · exact ⟨u,ih hs u v e,Or.inl rfl⟩
    · exact ⟨p u,ih hs (p u) v e,Or.inr (hp u).2⟩

theorem reverse_works {n : ℕ} {s : Schedule n} (h : wellFormed s)
    (g : succeeds s) : succeeds s.reverse := fun u v => reverse_path h v u (g v u)

end Calls.Orders
end
