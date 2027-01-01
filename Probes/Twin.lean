import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-351 · Equal success, unequal work. -/

noncomputable section
namespace Probes.Twin

inductive T where
  | fixed (result : Bool)
  | bit
  | gate (isOr : Bool) (left right : T)
open T
-- The expected next gate alternates. No constant appears in a starting tree.
def valid (g : Bool) : T → Bool
  | fixed _ => false
  | bit => true
  | gate h a b => h == g && valid (!g) a && valid (!g) b
def size : T → ℕ
  | fixed _ => 0
  | bit => 1
  | gate _ a b => size a + size b
def ways (t : T) := 2^size t
def yes : T → ℕ
  | fixed b => if b then 1 else 0
  | bit => 1
  | gate g a b =>
    if g then ways a * ways b - (ways a - yes a)*(ways b - yes b)
    else yes a * yes b

def joinGate (g : Bool) : T → T → T
  | fixed c, b => if c == g then fixed c else b
  | a, fixed c => if c == g then fixed c else a
  | a, b => gate g a b
-- One pair of simplified residuals per possible first query.
def queries : T → List (T × T)
  | fixed _ => []
  | bit => [(fixed false, fixed true)]
  | gate g a b =>
    ((queries a).map fun p => (joinGate g p.1 b, joinGate g p.2 b)) ++
    ((queries b).map fun p => (joinGate g a p.1, joinGate g a p.2))
-- With k bits of fuel, return 2^k times the optimal expected cost.
def best : ℕ → T → ℕ
  | 0, _ => 0
  | k+1, t =>
    let costs := (queries t).map fun p => best k p.1 + best k p.2
    match costs with
    | [] => 0
    | y::ys => 2^(k+1) + ys.foldl min y
def total (t : T) := best (size t) t

def wideGap : Prop :=
  ∀ N : ℕ, ∃ a b : T, ∃ g h : Bool, valid g a = true ∧ valid h b = true ∧
    N ≤ size a ∧ size a = size b ∧ yes a = yes b ∧
    size a * (total a)^3 ≤ (total b)^3

-- Supporting lemmas
def both := gate false bit bit
def either := gate true bit bit
def balanced := gate false either either
def first := gate false either (gate true both both)
def second := gate false bit (gate true bit (gate false bit (gate true bit both)))
theorem shapes : valid false first = true ∧ valid false second = true ∧
    size first = 6 ∧ size second = 6 := by decide +kernel
theorem sameLaw : yes first = 21 ∧ yes second = 21 := by decide +kernel
theorem hard : total first = 210 := by decide +kernel
theorem easy : total second = 126 := by decide +kernel
theorem ratio : 3*total first = 5*total second := by rw [hard,easy]

end Probes.Twin
end
