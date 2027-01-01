import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-186 · A slit from the top. -/

noncomputable section
namespace Panels.Slit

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

def slit (n k : ℕ) := (List.range k).map (fun j => ((n-1)/2,j))

def worstCut : Prop :=
  ∀ n k : ℕ, 1 ≤ k → k < n → ∀ s : List Point, s.Nodup → s.length = k →
    (∀ p ∈ s, valid n p) → ∀ v w u t,
    solved n (slit n k) v u → solved n s w t → flow n (slit n k) u*w ≤ flow n s t*v

-- Supporting lemmas
def grouped := grid [[87,82,5,0],[87,77,10,0],[87,62,25,0],[87,59,28,0]]
def spread := grid [[91,64,27,0],[91,74,17,0],[91,67,24,0],[91,79,12,0]]
def apart : List Point := [(1,1),(1,3)]

set_option maxHeartbeats 1200000 in
theorem slitMeter : solved 4 (slit 4 2) 87 grouped ∧ flow 4 (slit 4 2) grouped = 68 := by
  unfold solved; decide +kernel

set_option maxHeartbeats 1200000 in
theorem spreadMeter : solved 4 apart 91 spread ∧ flow 4 apart spread = 80 := by
  unfold solved; decide +kernel

theorem lower : flow 4 (slit 4 2) grouped * 91 < flow 4 apart spread * 87 := by
  rw [slitMeter.2,spreadMeter.2]; norm_num

end Panels.Slit
end
