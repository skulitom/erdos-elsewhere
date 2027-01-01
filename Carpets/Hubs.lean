import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-262 · A ring of best meeting places. -/

noncomputable section
namespace Carpets.Hubs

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

def edge (k x y : ℕ) : Bool :=
  let s := 3^k
  (x+1 == s || x == 2*s) && (y+1 == s || y == 2*s ||
    (s ≤ y && y < 2*s && digits k (y-s) (y-s)))

def hub (k : ℕ) (p : Pt) : Bool := edge k p.1 p.2 || edge k p.2 p.1
def scaled (k : ℕ) := 8^(k+1)*(7*3^k+1)

def carpetMedian : Prop :=
  ∀ k : ℕ, ∀ p ∈ sites (k+1), ∃ d : Pt → ℕ,
    (∀ q ∈ sites (k+1), shortest (k+1) p q (d q)) ∧
    let t := 4*((sites (k+1)).map d).sum
    scaled k ≤ t ∧ (scaled k = t ↔ hub k p = true)

-- Supporting lemmas
theorem side : ((List.range 9).filter (edge 1 2)) = [2,3,5,6] := by decide +kernel
theorem first : scaled 0 = 4*16 := by decide +kernel
theorem fourth : scaled 3 = 4*194560 := by decide +kernel
theorem nextScale (k : ℕ) : scaled (k+1)+16*8^(k+1) = 24*scaled k := by
  unfold scaled
  rw [pow_succ 8 (k+1), pow_succ 3 k]
  ring

end Carpets.Hubs
end
