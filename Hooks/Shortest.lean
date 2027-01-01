import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-159 · A square with a ledge. -/

noncomputable section
namespace Hooks.Shortest

abbrev Shape := List ℕ

def shape (s : Shape) : Prop := s.Pairwise (· ≥ ·) ∧ ∀ a ∈ s, 0 < a

def height (s : Shape) (j : ℕ) := (s.filter (· > j)).length

def transpose (s : Shape) := (List.range (s.headD 0)).map (height s)

def cells (s : Shape) :=
  (List.range s.length).flatMap fun i =>
    (List.range (s[i]?.getD 0)).map (fun j => (i,j))

def hook (s : Shape) (p : ℕ × ℕ) :=
  (s[p.1]?.getD 0) + height s p.2 - (p.1 + p.2 + 1)

def hooks (s : Shape) := (cells s).map (hook s)

def ledge (m w r : ℕ) : Shape :=
  List.replicate m w ++ if r = 0 then [] else [r]

def cost (s : Shape) (p : ℕ) := ((hooks s).map (· ^ p)).sum

def allPowers : Prop :=
  ∀ m w r p : ℕ, 0 < m → (w = m ∨ w = m+1) → r < w → 2 ≤ p →
    ∀ s : Shape, shape s → s.sum = m*w+r → cost (ledge m w r) p ≤ cost s p

-- Supporting lemmas
theorem area (m w r : ℕ) : (ledge m w r).sum = m*w+r := by
  induction m with
  | zero => by_cases h : r = 0 <;> simp [ledge,h]
  | succ m ih =>
    change (w :: ledge m w r).sum = (m+1)*w+r
    rw [List.sum_cons, ih, Nat.succ_mul]
    omega

theorem linear : cost [3,2,1] 1 = 14 ∧ cost (ledge 2 3 0) 1 = 15 := by decide +kernel

theorem quadratic : cost [3,2,1] 2 = 46 ∧ cost (ledge 2 3 0) 2 = 43 := by decide +kernel

theorem cubic : cost (ledge 3 3 1) 3 = 541 ∧ cost [4,4,2] 3 = 583 := by decide +kernel

end Hooks.Shortest
end
