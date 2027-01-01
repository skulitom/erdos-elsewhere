import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-188 · Three unavoidable ties. -/

noncomputable section
namespace Panels.Tip

abbrev Point := ℕ × ℕ
abbrev Edge := Point × Point
abbrev Field := Point → ℤ

def points (n : ℕ) := (List.range n).flatMap fun i => (List.range n).map (fun j => (i,j))

def horizontal (p : Point) : Edge := (p,(p.1+1,p.2))

def wires (n : ℕ) : List Edge :=
  ((points n).filter (fun p => p.1+1 < n)).map horizontal ++
    ((points n).filter (fun p => p.2+1 < n)).map (fun p => (p,(p.1,p.2+1)))

def current (n : ℕ) (gone : List Edge) (u : Field) (p : Point) : ℤ :=
  ((wires n).map fun e =>
    if e ∈ gone then 0 else
    if p = e.1 then u p - u e.2 else if p = e.2 then u p - u e.1 else 0).sum

def grid (a : List (List ℤ)) (p : Point) : ℤ := ((a[p.2]?.getD [])[p.1]?).getD 0

def fitted (n j : ℕ) (e : Edge) (v : ℤ) (u : Field) : Prop :=
  0 < v ∧ ∀ p ∈ points n, if p = (0,0) then u p = v else
    if p = (n-1,j) then u p = 0 else current n [e] u p = 0

def meets (e : Edge) (p : Point) := e.1 = p ∨ e.2 = p

def tied (n : ℕ) (e f : Edge) : Prop :=
  e = f ∨ ∃ p ∈ [(0,n-1),(n-1,0),(n-1,n-1)], meets e p ∧ meets f p

def threeTies : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∃ j : ℕ, 0 < j ∧ j+1 < n ∧
    ∀ e ∈ wires n, ∀ f ∈ wires n, ∀ v w u t, fitted n j e v u → fitted n j f w t →
      current n [e] u (0,0)*w = current n [f] t (0,0)*v → tied n e f

-- Supporting lemmas
def e : Edge := ((1,0),(2,0))
def f : Edge := ((2,0),(2,1))
def a := grid [[89,64,0],[58,39,0],[46,34,17]]
def b := grid [[89,64,64],[58,39,0],[46,34,17]]

theorem first : fitted 3 1 e 89 a ∧ current 3 [e] a (0,0) = 56 := by
  unfold fitted; decide +kernel

theorem second : fitted 3 1 f 89 b ∧ current 3 [f] b (0,0) = 56 := by
  unfold fitted; decide +kernel

theorem corner : e ≠ f ∧ tied 3 e f := by unfold tied meets; decide +kernel

theorem sameReading : a (2,0) ≠ b (2,0) ∧ current 3 [e] a (0,0) = current 3 [f] b (0,0) :=
  ⟨by decide +kernel,first.2.trans second.2.symm⟩

end Panels.Tip
end
