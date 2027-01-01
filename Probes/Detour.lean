import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-349 · The value of leaving a branch unfinished. -/

noncomputable section
namespace Probes.Detour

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
def need (g : Bool) (t : T) := if g then ways t - yes t else yes t
def depth : T → ℕ
  | fixed _ => 0
  | bit => 2
  | gate g a b =>
    min (depth a * ways b + need g a * depth b)
        (depth b * ways a + need g b * depth a)

def boundedRatio : Prop :=
  ∃ C : ℕ, ∀ g t, valid g t = true → depth t ≤ C*total t

-- Supporting lemmas
def both := gate false bit bit
def either := gate true bit bit
def balanced := gate false either either
def testTree := gate false either (gate true both (gate false bit either))
def leftCost := depth (gate false either both)
def rightCost := depth (gate false either (gate true both either))
theorem permitted : valid false testTree = true ∧ ways testTree = 128 := by decide +kernel
theorem finishBranch : depth testTree = 446 := by decide +kernel
theorem zeroCost : leftCost = 30 := by decide +kernel
theorem oneCost : rightCost = 186 := by decide +kernel
theorem detour : 128 + 4*leftCost + rightCost < depth testTree := by decide +kernel
set_option maxHeartbeats 3500000 in
theorem optimum : total testTree = 434 := by decide +kernel

end Probes.Detour
end
