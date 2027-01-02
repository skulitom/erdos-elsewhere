import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-401 · How many opinions survive?. -/

noncomputable section
namespace Voices.Camps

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

def mostCamps : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    (∀ v : Pattern, v.length = n → ∀ t, quiet (atTime v t) = true →
      camps (atTime v t) ≤ (2*n-1)/3) ∧
    (∃ v : Pattern, v.length = n ∧ ∃ t, quiet (atTime v t) = true ∧
      camps (atTime v t) = (2*n-1)/3)

-- Supporting lemmas
def sample : Pattern := [true,true,false,true,true,false,true,true]
theorem people : (expanded sample (start sample)).length = 14 := by decide +kernel
theorem gap :
    let s := atTime sample 1
    s.pos.getD 1 0 + s.scale < s.pos.getD 2 0 := by decide +kernel
theorem stopped : quiet (atTime sample 2) = true := by decide +kernel
theorem count : camps (atTime sample 2) = 5 := by decide +kernel

end Voices.Camps
end
