import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-261 · Does one hole explain every detour?. -/

noncomputable section
namespace Carpets.Detour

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

def extra (a b c d x y s : ℕ) :=
  if min a b < x ∧ x+s ≤ max a b then
    2 * min (min c d+1-y) (y+s-max c d)
  else 0

def charge (p q : Pt) (k : ℕ) (u : Pt) :=
  let s := 3^k
  let x := s*(3*u.1+1)
  let y := s*(3*u.2+1)
  max (extra p.1 q.1 p.2 q.2 x y s) (extra p.2 q.2 p.1 q.1 y x s)

def predicted (r : ℕ) (p q : Pt) :=
  taxicab p q + ((List.range r).flatMap fun k =>
    (sites (r-k-1)).map (charge p q k)).foldl max 0

def oneObstacle : Prop :=
  ∀ (r : ℕ) (p q : Pt), keep r p = true → keep r q = true →
    shortest r p q (predicted r p q)

-- Supporting lemmas
theorem small : predicted 1 (0,1) (2,1) = 4 := by decide +kernel
theorem across : predicted 2 (2,4) (6,4) = 8 := by decide +kernel
theorem straight : predicted 2 (2,2) (6,2) = 4 := by decide +kernel
theorem route : follows 2 (2,4)
    [(2,3),(2,2),(3,2),(4,2),(5,2),(6,2),(6,3),(6,4)] (6,4) = true := by decide +kernel

end Carpets.Detour
end
