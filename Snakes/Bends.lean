import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-346 · The price of a bend. -/

noncomputable section
namespace Snakes.Bends

abbrev Cell := ℤ × ℤ
abbrev Trail := List Cell

def dist (a b : Cell) := (a.1-b.1).natAbs + (a.2-b.2).natAbs
def snake : Trail → Bool
  | [] | [_] => true
  | a::b::w => dist a b == 1 && w.all (fun z => dist a z > 1) && snake (b::w)

def diagonal (a b : Cell) : Bool :=
  (a.1-b.1).natAbs == 1 && (a.2-b.2).natAbs == 1
-- Count only corner contacts outside ordinary bends.
def gain (x : Cell) (v : Trail) := ((v.drop 2).filter (diagonal x)).length
def holes : Trail → ℕ
  | [] => 0
  | x::v => gain x v + holes v

def bends : Trail → ℕ
  | a::b::c::w =>
    (if diagonal a c then 1 else 0) + bends (b::c::w)
  | _ => 0

def bendLoss : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ H : ℕ, ∀ v : Trail, snake v = true → H ≤ holes v →
    2*(holes v : ℝ) + c*Real.sqrt (holes v) ≤ bends v

-- Supporting lemmas
def oneRoom : Trail := [(-1,1),(-1,2),(0,2),(1,2),(1,1),(1,0),(0,0)]
def pair : Trail := [(-1,1),(-2,1),(-2,2),(-2,3),(-1,3),(0,3),(0,2),(1,2),(1,1),(1,0),(0,0)]
theorem three : snake oneRoom = true ∧ holes oneRoom = 1 ∧ bends oneRoom = 3 := by
  decide +kernel
theorem six : snake pair = true ∧ holes pair = 2 ∧ bends pair = 6 := by decide +kernel
theorem contactTurn (x y : ℤ) : diagonal (x-1,y) (x,y-1) = true := by
  simp [diagonal, show x-1-x = -1 by omega, show y-(y-1) = 1 by omega]
theorem cost (h t : ℕ) (p : 2*h ≤ t+4) : 2*h-4 ≤ t := by omega

end Snakes.Bends
end
