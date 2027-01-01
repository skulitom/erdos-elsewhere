import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-350 · A seven-tenths power law. -/

noncomputable section
namespace Probes.Hardest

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

def sevenTenths : Prop :=
  ∀ g t, valid g t = true → (total t)^10 ≤ size t ^ 7 * ways t ^ 10

-- Supporting lemmas
def both := gate false bit bit
def either := gate true bit bit
def balanced := gate false either either
def eight := gate true balanced balanced
def sixteen := gate false eight eight
theorem smallOptimal : total balanced = 42 ∧ ways balanced = 16 := by decide +kernel
theorem near : (21 : ℕ)^10 ≤ 4^7 * 8^10 := by decide +kernel
theorem residual : yes eight = 207 ∧ depth eight = 966 := by decide +kernel
theorem fourLevels : valid false sixteen = true ∧ depth sixteen = 447258 := by decide +kernel
theorem bigNear : (223629 : ℕ)^10 ≤ 16^7 * 32768^10 := by decide +kernel

end Probes.Hardest
end
