import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-231 · When do the corners settle?. -/

noncomputable section
namespace Stairs.Settle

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

def settling : Prop :=
  ∀ s, ok s → 2 ≤ s.length → ∀ k : ℕ, 2*(s.length+1) ≤ k+5 →
    size s (k+2) + size s k = 2*size s (k+1)

-- Supporting lemmas
def slow : Ideal := [(2,1),(1,2),(2,2)]

theorem one : size slow 1 = 4 := by decide +kernel
theorem two : size slow 2 = 7 := by decide +kernel
theorem three : size slow 3 = 11 := by decide +kernel

set_option maxHeartbeats 2200000 in
theorem four : size slow 4 = 16 := by decide +kernel

theorem stillChanging : size slow 4 + size slow 2 ≠ 2*size slow 3 := by
  rw [four, two, three]
  decide

end Stairs.Settle
end
