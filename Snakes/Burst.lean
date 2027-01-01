import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-347 · A hole at every step. -/

noncomputable section
namespace Snakes.Burst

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

-- Newest square first. Peel off the last successful addition.
def burst : ℕ → Trail → Bool
  | 0, _ => true
  | _+1, [] => false
  | k+1, x::v => gain x v > 0 && burst k v

def shortest : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    (∃ v, snake v = true ∧ burst k v = true ∧ v.length = 3*k+10) ∧
    (∀ v, snake v = true → burst k v = true → 3*k+10 ≤ v.length)

-- Supporting lemmas
def oddBase : Trail := [(0,2),(-1,2),(-1,1),(-2,1),(-3,1),(-3,2),(-3,3),(-2,3),(-2,4),(-1,4),(0,4),(1,4),(1,3),(2,3),(2,2),(2,1),(1,1),(1,0),(0,0)]
def evenBase : Trail := [(0,3),(0,2),(-1,2),(-1,1),(-2,1),(-3,1),(-3,2),(-3,3),(-2,3),(-2,4),(-1,4),(-1,5),(0,5),(1,5),(1,4),(2,4),(2,3),(2,2),(2,1),(1,1),(1,0),(0,0)]
theorem oddShape : snake oddBase = true ∧ oddBase.length = 19 := by decide +kernel
theorem oddEnd : burst 3 oddBase = true ∧ holes oddBase = 4 := by decide +kernel
theorem evenShape : snake evenBase = true ∧ evenBase.length = 22 := by decide +kernel
theorem evenEnd : burst 4 evenBase = true ∧ holes evenBase = 5 := by decide +kernel
theorem extendCount (k : ℕ) : 3*(k+2)+10 = (3*k+10)+6 := by omega

end Snakes.Burst
end
