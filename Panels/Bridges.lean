import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-187 · Which bridges to keep?. -/

noncomputable section
namespace Panels.Bridges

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

def cuts (m : ℕ) (kept : List ℕ) :=
  ((List.range (2*m)).filter (fun j => !kept.contains j)).map (fun j => (m-1,j))

def allowed (m k : ℕ) (a : List ℕ) : Prop :=
  a.length = k ∧ a.Nodup ∧ ∀ j ∈ a, j < 2*m

def near (m k : ℕ) (a : List ℕ) : Prop :=
  ∀ j ∈ List.range k,
    let x := (2*(a[j]?.getD (2*m))+1)*k
    let y := (2*j+1)*(2*m)
    x ≤ y+k ∧ y ≤ x+k

def rounded : Prop :=
  ∀ m k : ℕ, 1 ≤ k → k < 2*m →
    ∃ a, allowed m k a ∧ near m k a ∧ ∀ b, allowed m k b →
      ∀ v w u t, solved (2*m) (cuts m a) v u → solved (2*m) (cuts m b) w t →
        flow (2*m) (cuts m b) t*v ≤ flow (2*m) (cuts m a) u*w

-- Supporting lemmas
def inner := grid [[91,64,27,0],[91,74,17,0],[91,67,24,0],[91,79,12,0]]
def outer := grid [[7,5,2,0],[7,6,1,0],[7,6,1,0],[7,5,2,0]]

theorem ties : near 2 2 [0,2] ∧ near 2 2 [0,3] := by unfold near; decide +kernel

theorem one : solved 4 (cuts 2 [0,2]) 91 inner ∧ flow 4 (cuts 2 [0,2]) inner = 80 := by
  unfold solved; decide +kernel

theorem two : solved 4 (cuts 2 [0,3]) 7 outer ∧ flow 4 (cuts 2 [0,3]) outer = 6 := by
  unfold solved; decide +kernel

theorem better : flow 4 (cuts 2 [0,3]) outer * 91 < flow 4 (cuts 2 [0,2]) inner * 7 := by
  rw [one.2,two.2]; norm_num

end Panels.Bridges
end
