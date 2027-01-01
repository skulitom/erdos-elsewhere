import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-352 · A first query with influence. -/

noncomputable section
namespace Probes.Pivot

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

def successes (k : ℕ) (t : T) := yes t * 2^(k-size t)
def piv (k : ℕ) (p : T × T) := successes k p.2 - successes k p.1
def start (k : ℕ) (p : T × T) := 2^(k+1) + best k p.1 + best k p.2
def pivotalStart : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ g t, valid g t = true →
    let k := size t - 1
    ∃ p ∈ queries t, start k p = total t ∧
      ∀ q ∈ queries t, c * piv k q ≤ (piv k p : ℝ)

-- Supporting lemmas
def both := gate false bit bit
def either := gate true bit bit
def balanced := gate false either either
def ex := gate false either (gate true bit (gate false either (gate true bit both)))
theorem form : valid false ex = true ∧ size ex = 8 := by decide +kernel
theorem biases : yes ex = 141 := by decide +kernel
theorem influences : (queries ex).map (piv 7) = [47,47,51,15,15,27,9,9] := by decide +kernel
set_option maxHeartbeats 4500000 in
theorem costs : (queries ex).map (start 7) = [834,834,882,1002,1002,978,1042,1042] := by
  decide +kernel

end Probes.Pivot
end
