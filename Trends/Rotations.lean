import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-243 · Can most starting points suggest a climb?. -/

noncomputable section
namespace Trends.Rotations

abbrev Steps := List Bool

def bridge (n : ℕ) (w : Steps) : Prop := w.length = 2*n ∧ w.count true = n

def h (w : Steps) (i : ℕ) : ℤ := 2*((w.take i).count true : ℤ) - i

def pairs (w : Steps) :=
  (List.range (w.length+1)).flatMap fun j => (List.range j).map fun i => (i,j)

def hits (w : Steps) (a b : ℤ) : ℕ :=
  ((pairs w).filter fun p =>
    a * ((p.2 : ℤ) - p.1) ≤ b * (h w p.2 - h w p.1)).length


def up (w : Steps) : Bool := (pairs w).length < 2*hits w 1 (w.length : ℤ)

def cuts (w : Steps) := (List.range w.length).map fun i => w.drop i ++ w.take i

def manyCuts : Prop :=
  ∃ (n : ℕ) (w : Steps), 1 ≤ n ∧ bridge n w ∧
    3*w.length ≤ 4*((cuts w).filter up).length

-- Supporting lemmas
def short : Steps := [false,false,true,true,true,true,false,false]
theorem total : (pairs short).length = 36 := by decide +kernel
theorem first : up short = true := by decide +kernel
theorem counts : (cuts short).map (fun w => hits w 1 8) =
    [23,21,16,10,8,10,16,21] := by decide +kernel
theorem wins : ((cuts short).filter up).length = 3 := by decide +kernel

end Trends.Rotations
end
