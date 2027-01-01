import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-232 · How many staircases square to a full line?. -/

noncomputable section
namespace Stairs.Roots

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

def full (s : Ideal) (d : ℕ) : Bool :=
  let a := pow (stair s) 2
  let b := (List.range (2*d+1)).map fun i => (i,2*d-i)
  (a.all fun p => b.contains p) && (b.all fun p => a.contains p)

def manyRoots : Prop :=
  ∃ c m₀ : ℕ, ∀ m ≥ m₀, ∃ (k : ℕ) (ss : List Ideal),
    k^2 ≤ c*m ∧ ss.Nodup ∧ (∀ s ∈ ss, s.length = m ∧ ok s ∧
    ∃ d, full s d = true) ∧ 4^m ≤ ss.length*2^k

-- Supporting lemmas
def excursion : Ideal := [(1,1),(1,1),(2,1),(1,2),(1,1),(1,1)]
theorem high : (4,4) ∈ stair excursion := by decide +kernel
theorem height : (0,7) ∈ stair excursion := by decide +kernel
set_option maxHeartbeats 1600000 in
theorem fills : full excursion 7 = true := by decide +kernel
theorem hole : full [(2,2),(1,1),(2,2)] 5 = false := by decide +kernel

end Stairs.Roots
end
