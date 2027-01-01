import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-229 · How small can a square be with short steps?. -/

noncomputable section
namespace Stairs.Short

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

def squareFloor : Prop :=
  ∀ s, ok s → 2 ≤ s.length → 4*(s.length+1)+3 ≤ 3*size s 2

-- Supporting lemmas
theorem base : size [(2,2),(2,2)] 2 = 5 := by decide +kernel

theorem first : size [(2,2),(2,1),(1,1),(1,2),(2,2)] 2 = 9 := by decide +kernel

theorem exact (k : ℕ) : 4*(3*k+3)+3 = 3*(4*(k+1)+1) := by ring

theorem shortGap (x y d : ℕ) (h : d+d ≤ x+y) :
    2*(x/2) ≤ x ∧ 2*d ≤ 2*(x/2)+y+1 := by omega

end Stairs.Short
end
