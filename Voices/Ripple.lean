import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-403 · One extra listener moves the boundaries. -/

noncomputable section
namespace Voices.Ripple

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

def single (n : ℕ) := List.replicate n false
def extra (n : ℕ) := (List.range n).map fun i => i == 3
def borders (s : State) := List.zipWith (· != ·) s.pos s.pos.tail
def changed (n t : ℕ) :=
  (List.zipWith (· != ·) (borders (atTime (single n) t))
    (borders (atTime (extra n) t))).count true
def ready (n t : ℕ) : Prop :=
  quiet (atTime (single n) t) = true ∧ quiet (atTime (extra n) t) = true
def sixMore : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∀ t u, ready n t → ready (n+6) u →
    changed (n+6) u = changed n t + 2

-- Supporting lemmas
theorem original : borders (atTime (single 7) 6) = [false,false,true,true,false,false] := by
  decide +kernel
theorem doubled : borders (atTime (extra 7) 6) = [false,true,false,false,true,false] := by
  decide +kernel
theorem done : ready 7 6 := by unfold ready; decide +kernel
theorem four : changed 7 6 = 4 := by
  rw [changed,original,doubled]
  decide +kernel

end Voices.Ripple
end
