import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-128 · The value of seeing the line. -/

noncomputable section
namespace Tickets.Advice

abbrev Till := List ℕ

def step (t : Till) (b : ℕ) (u : Till) : Prop :=
  ∃ paid kept : Till, t.Perm (paid ++ kept) ∧ paid.sum + 1 = b ∧ u = b :: kept

def serve : Till → List ℕ → Prop
  | _, [] => True
  | t, b::w => ∃ u, step t b u ∧ serve u w

def win : ℕ → List ℕ → Till → Prop
  | 0, _, _ => True
  | d+1, w, t => ∀ b : ℕ, 1 ≤ b → b ≤ 5 → serve [] (w ++ [b]) →
      ∃ u, step t b u ∧ win d (w ++ [b]) u

def priceOfForesight : Prop :=
  ∃ C : ℕ, ∀ N : ℕ, win N [] (List.replicate ((3*N+43)/44+C) 1)

-- Supporting lemmas
theorem revenue {t u : Till} {b : ℕ} (h : step t b u) : u.sum = t.sum+1 := by
  obtain ⟨p,k,hp,hb,rfl⟩ := h
  rw [hp.sum_eq,List.sum_append,List.sum_cons]
  omega

theorem forced (k z r : ℕ) (one : k ≤ r+z) (two : 3*z ≤ r) :
    (3*k+3)/4 ≤ r := by omega

theorem rounding (k : ℕ) : (3*(11*k)+43)/44 = (3*k+3)/4 := by omega

theorem first_bill (b : ℕ) (h : serve [] [b]) : b = 1 := by
  obtain ⟨u,hs,_⟩ := h
  obtain ⟨p,k,hp,hb,_⟩ := hs
  have ht := hp.length_eq
  simp at ht
  have ep : p = [] := List.length_eq_zero_iff.mp (by omega)
  simp [ep] at hb
  omega

end Tickets.Advice
end
