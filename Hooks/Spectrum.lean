import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-158 · Every length in the square. -/

noncomputable section
namespace Hooks.Spectrum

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

def full (s : Shape) (m : ℕ) : Prop :=
  shape s ∧ s.length = m ∧ s.headD 0 = m ∧
    ∀ k ∈ List.range (2*m-1), k+1 ∈ hooks s

def beatStair : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ N : ℕ, ∃ m ≥ N, ∃ s, full s m ∧
    (s.sum : ℝ)^2 ≤ (2-ε)*(m : ℝ)^3

-- Supporting lemmas
def seven : Shape := [7,7,3,3,3,2,1]

theorem noGap : full seven 7 := by unfold full shape; decide +kernel

theorem area : seven.sum = 26 ∧ seven.sum^2 < 2*7^3 := by decide +kernel

theorem endpoints (m j r a b : ℕ) (h : a ≤ b + (r-1)) (hr : 1 ≤ r) :
    m-j+a-r ≤ m-(j+1)+b := by omega

theorem outside (s : Shape) (p : ℕ × ℕ) (hh : height s p.2 ≤ s.length)
    (hw : s[p.1]?.getD 0 ≤ s.headD 0) :
    hook s p ≤ s.length + s.headD 0 - 1 := by unfold hook; omega

end Hooks.Spectrum
end
