import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-230 · Does a square remember the cube?. -/

noncomputable section
namespace Stairs.Cubes

abbrev Pt := ℕ × ℕ
abbrev Ideal := List Pt

def ok (s : Ideal) : Prop := ∀ p ∈ s, p.1 ∈ [1,2] ∧ p.2 ∈ [1,2]

def stair : Ideal → Ideal
  | [] => [(0,0)]
  | (a,b)::s => (0,b+(s.map Prod.snd).sum) ::
      (stair s).map (fun p => (p.1+a,p.2))

def smaller (p q : Pt) : Bool := p != q && p.1 ≤ q.1 && p.2 ≤ q.2

def mul (a b : Ideal) :=
  let ps := (a.flatMap fun x => b.map fun y => (x.1+y.1,x.2+y.2)).eraseDups
  ps.filter fun y => !(ps.any fun x => smaller x y)

def pow (a : Ideal) : ℕ → Ideal
  | 0 => [(0,0)]
  | k+1 => mul (pow a k) a

def size (s : Ideal) (k : ℕ) := (pow (stair s) k).length

def same (a b : Ideal) : Bool :=
  (a.all fun p => b.contains p) && (b.all fun p => a.contains p)

def cubeRigidity : Prop :=
  ∀ s t, ok s → ok t → same (pow (stair s) 2) (pow (stair t) 2) = true →
    same (pow (stair s) 3) (pow (stair t) 3) = true

-- Supporting lemmas
def a := stair [(2,2),(2,1),(1,1),(1,2),(2,2)]
def b := stair [(2,2),(2,2),(2,2),(2,2)]

theorem distinct : a.length = 6 ∧ b.length = 5 := by decide +kernel
theorem lost : same a b = false := by decide +kernel

set_option maxHeartbeats 1600000 in
theorem squared : same (pow a 2) (pow b 2) = true := by decide +kernel

set_option maxHeartbeats 2600000 in
theorem cubed : same (pow a 3) (pow b 3) = true := by decide +kernel

end Stairs.Cubes
end
