import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-348 · How long can the closing loops be?. -/

noncomputable section
namespace Snakes.Span

abbrev Cell := ℤ × ℤ
abbrev Trail := List Cell

def dist (a b : Cell) := (a.1-b.1).natAbs + (a.2-b.2).natAbs
def snake : Trail → Bool
  | [] | [_] => true
  | a::b::w => dist a b == 1 && w.all (fun z => dist a z > 1) && snake (b::w)

def diagonal (a b : Cell) : Bool :=
  (a.1-b.1).natAbs == 1 && (a.2-b.2).natAbs == 1

def gaps (x : Cell) : ℕ → Trail → ℕ
  | _, [] => 0
  | i, y::v => (if diagonal x y then i else 0) + gaps x (i+1) v
def span : Trail → ℕ
  | [] => 0
  | x::v => gaps x 3 (v.drop 2) + span v
def totalBound : Prop := ∀ v : Trail, snake v = true → 6*span v ≤ v.length^2

-- Supporting lemmas
theorem double : span [(-1,1),(-2,1),(-2,2),(-2,3),(-1,3),(0,3),(0,2),(1,2),(1,1),(1,0),(0,0)] = 16 := by decide +kernel
theorem firstOdd : span [(0,2),(-1,2),(-1,1),(-2,1),(-3,1),(-3,2),(-3,3),(-2,3),(-2,4),(-1,4),(0,4),(1,4),(1,3),(2,3),(2,2),(2,1),(1,1),(1,0),(0,0)] = 50 := by decide +kernel
theorem firstEven : span [(0,3),(0,2),(-1,2),(-1,1),(-2,1),(-3,1),(-3,2),(-3,3),(-2,3),(-2,4),(-1,4),(-1,5),(0,5),(1,5),(1,4),(2,4),(2,3),(2,2),(2,1),(1,1),(1,0),(0,0)] = 66 := by decide +kernel
theorem oddDeficit (k : ℤ) : (3*k+10)^2-3*(3*k^2+18*k+19) = 6*k+43 := by ring
theorem evenDeficit (k : ℤ) : (3*k+10)^2-3*(3*k^2+18*k+12) = 6*k+64 := by ring

end Snakes.Span
end
