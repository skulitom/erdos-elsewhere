import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-263 · How many turns must a shortest route make?. -/

noncomputable section
namespace Carpets.Turns

abbrev Pt := ℕ × ℕ

def digits : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, x, y => !(x%3 == 1 && y%3 == 1) && digits k (x/3) (y/3)

def keep (r : ℕ) (p : Pt) : Bool :=
  p.1 < 3^r && p.2 < 3^r && digits r p.1 p.2

def sites (r : ℕ) : List Pt :=
  let s := List.range (3^r)
  (s.flatMap fun x => s.map fun y => (x,y)).filter (keep r)

def gap (x y : ℕ) := (x-y)+(y-x)
def taxicab (p q : Pt) := gap p.1 q.1 + gap p.2 q.2

def follows (r : ℕ) : Pt → List Pt → Pt → Bool
  | p, [], q => p == q
  | p, x::xs, q => keep r x && taxicab p x == 1 && follows r x xs q

def shortest (r : ℕ) (p q : Pt) (d : ℕ) : Prop :=
  (∃ w, follows r p w q = true ∧ w.length = d) ∧
  ∀ w, follows r p w q = true → d ≤ w.length

def bends : Pt → List Pt → ℕ
  | _, [] => 0
  | _, [_] => 0
  | a, b::c::w =>
    (if (a.1 == b.1) == (b.1 == c.1) then 0 else 1) + bends b (c::w)

def possible (r k : ℕ) (p q : Pt) : Prop :=
  ∃ w, follows r p w q = true ∧ shortest r p q w.length ∧ bends p w ≤ k

def bendDiameter : Prop :=
  ∀ r : ℕ, 2 ≤ r →
    (∀ p ∈ sites r, ∀ q ∈ sites r, possible r (2*r-1) p q) ∧
    (∃ p ∈ sites r, ∃ q ∈ sites r, ¬ possible r (2*r-2) p q)

-- Supporting lemmas
def zig : List Pt :=
  [(0,2),(1,2),(2,2),(3,2),(4,2),(5,2),(6,2),(6,3),(6,4),(6,5),(7,5)]
theorem valid : follows 2 (0,1) zig (7,5) = true := by decide +kernel
theorem length : zig.length = taxicab (0,1) (7,5) := by decide +kernel
theorem turns : bends (0,1) zig = 3 := by decide +kernel
theorem blocked : keep 2 (7,4) = false ∧ keep 2 (1,1) = false := by decide +kernel

end Carpets.Turns
end
