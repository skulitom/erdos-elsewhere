import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-402 · Nine sites agree. -/

noncomputable section
namespace Voices.Span

abbrev Pattern := List Bool
structure State where
  scale : ℕ
  pos : List ℕ
-- One list entry per starting site. True gives that entry double weight.
def start (v : Pattern) : State := ⟨1,List.range v.length⟩
def expanded (v : Pattern) (s : State) :=
  (v.zip s.pos).flatMap fun p => if p.1 then [p.2,p.2] else [p.2]
def step (v : Pattern) (s : State) : State :=
  let a := expanded v s
  let u := a.length.factorial
  ⟨u*s.scale, s.pos.map fun x =>
    let b := a.filter fun y => decide (x ≤ y+s.scale ∧ y ≤ x+s.scale)
    b.sum * (u/b.length)⟩
def atTime (v : Pattern) : ℕ → State
  | 0 => start v
  | k+1 => step v (atTime v k)
def quiet (s : State) :=
  s.pos.all fun x => s.pos.all fun y => x == y || decide (x+s.scale < y ∨ y+s.scale < x)
def camps (s : State) := s.pos.eraseDups.length

def nine : Prop :=
  ∀ v : Pattern, ∀ t x : ℕ, (atTime v t).pos.count x ≤ 9

-- Supporting lemmas
def together : Pattern := [false,false,true,true,true,true,true,false,false]
theorem population : (expanded together (start together)).length = 14 := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem before : 1 < camps (atTime together 12) := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem center :
    let s := atTime together 13
    s.pos = List.replicate 9 (4*s.scale) := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem sharp :
    let s := atTime together 13
    s.pos.count (4*s.scale) = 9 := by decide +kernel

end Voices.Span
end
