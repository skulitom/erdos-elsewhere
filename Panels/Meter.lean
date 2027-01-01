import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-185 · One break, one reading. -/

noncomputable section
namespace Panels.Meter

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

def solved (n : ℕ) (cuts : List Point) (v : ℤ) (u : Field) : Prop :=
  0 < v ∧ ∀ p ∈ points n,
    if p.1 = 0 then u p = v else if p.1+1 = n then u p = 0
    else current n (cuts.map horizontal) u p = 0

def flow (n : ℕ) (cuts : List Point) (u : Field) :=
  ((List.range n).map fun j => current n (cuts.map horizontal) u (0,j)).sum

def valid (n : ℕ) (p : Point) : Prop := p.1+1 < n ∧ p.2 < n

def similar (n : ℕ) (p q : Point) : Prop :=
  (p.1 = q.1 ∨ p.1+q.1+2 = n) ∧ (p.2 = q.2 ∨ p.2+q.2+1 = n)

def identify : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ p q, valid n p → valid n q →
    ∀ v w u t, solved n [p] v u → solved n [q] w t →
      flow n [p] u*w = flow n [q] t*v → similar n p q

-- Supporting lemmas
def top := grid [[19,4,0],[19,8,0],[19,9,0]]
def mid := grid [[7,3,0],[7,2,0],[7,3,0]]

theorem upper : solved 3 [(0,0)] 19 top ∧ flow 3 [(0,0)] top = 21 := by
  unfold solved; decide +kernel

theorem center : solved 3 [(0,1)] 7 mid ∧ flow 3 [(0,1)] mid = 8 := by
  unfold solved; decide +kernel

theorem distinct : flow 3 [(0,0)] top * 7 < flow 3 [(0,1)] mid * 19 := by
  rw [upper.2,center.2]; norm_num

end Panels.Meter
end
