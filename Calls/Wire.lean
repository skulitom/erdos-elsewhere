import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.FinRange

/-! EE-094 · Pay by distance. -/

noncomputable section
namespace Calls.Wire

abbrev Round (n : ℕ) := Fin n → Fin n
abbrev Schedule (n : ℕ) := List (Round n)

def matching {n : ℕ} (p : Round n) : Prop := ∀ u, p u ≠ u ∧ p (p u) = u

def wellFormed {n : ℕ} (s : Schedule n) := ∀ p ∈ s, matching p

/-- A fact may stay with its current holder or cross the current call. -/
def path {n : ℕ} : Schedule n → Fin n → Fin n → Prop
  | [], u, v => u = v
  | p :: ps, u, v => path ps u v ∨ path ps (p u) v

def succeeds {n : ℕ} (s : Schedule n) := ∀ u v : Fin n, path s u v

def gap (i j : ℕ) := (i-j)+(j-i)

def bothEnds {n : ℕ} (p : Round n) :=
  ((List.finRange n).map fun i => gap i.val (p i).val).sum

def bill {n : ℕ} (s : Schedule n) := (s.map bothEnds).sum

def lineCost : Prop :=
  ∀ d : ℕ, let n := 2^d
    ∀ s : Schedule n, s.length = d → wellFormed s → succeeds s → n*(n-1) ≤ bill s

-- Supporting lemmas
theorem gap_symm (i j : ℕ) : gap i j = gap j i := by unfold gap; omega

theorem triangle (i j k : ℕ) : gap i k ≤ gap i j + gap j k := by unfold gap; omega

theorem payment {n : ℕ} {p : Round n} (h : matching p) (u : Fin n) :
    gap (p u).val (p (p u)).val = gap u.val (p u).val := by
  rw [(h u).2, gap_symm]

theorem bill_append {n : ℕ} (s t : Schedule n) : bill (s ++ t) = bill s + bill t := by
  induction s with
  | nil => simp [bill]
  | cons p s ih =>
    simp only [bill, List.cons_append, List.map_cons, List.sum_cons] at *
    rw [ih, Nat.add_assoc]

theorem paths_per_call (i j : ℕ) :
    2^i * 2^j + 2^i * 2^j = (2:ℕ)^(i+j+1) := by
  rw [pow_succ, pow_add]
  omega

end Calls.Wire
end
