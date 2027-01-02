import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Lattice
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.NormNum

/-! EE-404 · The last person to stop. -/

noncomputable section
namespace Voices.Time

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

def patterns : ℕ → List Pattern
  | 0 => [[]]
  | k+1 => (patterns k).flatMap fun v => [true::v,false::v]
def first (v : Pattern) := sInf {t : ℕ | quiet (atTime v t) = true}
def mean (n : ℕ) := (((patterns n).map first).sum : ℝ) / 2^n
def meanTime : Prop :=
  ∃ c C : ℝ, 0 < c ∧ ∀ n : ℕ, 1 ≤ n → |mean n - c*Real.log n| ≤ C

-- Supporting lemmas
def byTime (t : ℕ) := ((patterns 3).filter fun v => quiet (atTime v t)).length
theorem early : byTime 0 = 0 ∧ byTime 1 = 0 := by decide +kernel
theorem two : byTime 2 = 5 := by decide +kernel
theorem three : byTime 3 = 8 ∧ (patterns 3).length = 8 := by decide +kernel
theorem arithmetic : ((5:ℝ)*2+3*3)/8 = 19/8 := by norm_num

end Voices.Time
end
