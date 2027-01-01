import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-092 · Four callers in a loop. -/

noncomputable section
namespace Calls.Squares

abbrev Round (n : ℕ) := Fin n → Fin n
abbrev Schedule (n : ℕ) := List (Round n)

def matching {n : ℕ} (p : Round n) : Prop := ∀ u, p u ≠ u ∧ p (p u) = u

def wellFormed {n : ℕ} (s : Schedule n) := ∀ p ∈ s, matching p

/-- A fact may stay with its current holder or cross the current call. -/
def path {n : ℕ} : Schedule n → Fin n → Fin n → Prop
  | [], u, v => u = v
  | p :: ps, u, v => path ps u v ∨ path ps (p u) v

def succeeds {n : ℕ} (s : Schedule n) := ∀ u v : Fin n, path s u v

def called {n : ℕ} (s : Schedule n) (u v : Fin n) := ∃ p ∈ s, p u = v

def fourCycle : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ s : Schedule (2^d), s.length = d →
    wellFormed s → succeeds s → ∃ a b c e : Fin (2^d),
      [a,b,c,e].Nodup ∧ called s a b ∧ called s b c ∧ called s c e ∧ called s e a

-- Supporting lemmas
theorem symmetric {n : ℕ} {s : Schedule n} {u v : Fin n}
    (h : wellFormed s) (e : called s u v) : called s v u := by
  obtain ⟨p,hp,rfl⟩ := e
  exact ⟨p,hp,(h p hp u).2⟩

theorem no_loop {n : ℕ} {s : Schedule n} (h : wellFormed s) (u : Fin n) :
    ¬ called s u u := by
  rintro ⟨p,hp,e⟩
  exact (h p hp u).1 e

theorem doubling (d : ℕ) : (2:ℕ)^(d+1) = 2^d + 2^d := by
  rw [pow_succ]
  omega

theorem first_call {n : ℕ} (p : Round n) (u : Fin n) : path [p] u (p u) :=
  Or.inr rfl

end Calls.Squares
end
