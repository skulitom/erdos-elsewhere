import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-444 · How many noise regimes?. -/

noncomputable section
namespace Switches.Crossings

abbrev Design := List ℤ
def moment (v : Design) (d : ℕ) : ℤ :=
  ((List.range v.length).map fun i : ℕ => v[i]?.getD 0 * (i:ℤ)^d).sum
def balanced (n d : ℕ) (v : Design) : Prop :=
  v.length = n ∧ (∀ x ∈ v, x = 1 ∨ x = -1) ∧ ∀ j : ℕ, j ≤ d → moment v j = 0
def lag (v : Design) (d : ℕ) := (List.zipWith (· * ·) v (v.drop d)).sum
def curve (v : Design) := (List.range v.length).map (lag v)
-- The loss is (V+n)/2 since lag zero contributes n.
def loss (v : Design) (q : ℝ) :=
  ((List.range v.length).map fun d => (lag v d : ℝ)*q^d).sum

def winner (n : ℕ) (c : List ℤ) :=
  ∃ v, balanced n 3 v ∧ curve v = c ∧ ∃ q : ℝ, 0 < q ∧ q < 1 ∧
    ∀ w, balanced n 3 w → curve w ≠ c → loss v q < loss w q
def unboundedWinners : Prop :=
  ∀ k : ℕ, ∃ n : ℕ, ∃ cs : List (List ℤ), cs.Nodup ∧ k ≤ cs.length ∧
    ∀ c ∈ cs, winner n c

-- Supporting lemmas
def a : Design := [1,-1,1,-1,1,-1,1,-1,-1,1,-1,-1,1,-1,1,1,-1,1,-1,1,1,-1,1,-1,1,1,-1,1,-1,-1,1,-1,-1,1,-1,1,-1,1,-1,1]
def b : Design := [1,-1,1,-1,-1,1,-1,1,-1,1,-1,1,-1,1,1,-1,1,-1,1,-1,1,-1,1,-1,-1,1,1,-1,-1,1,-1,1,-1,1,1,-1,-1,1,1,-1]
def c : Design := [1,-1,1,-1,-1,1,1,-1,-1,1,-1,1,-1,1,-1,1,-1,1,1,-1,-1,1,1,-1,1,-1,1,-1,1,-1,1,-1,-1,1,1,-1,-1,1,-1,1]
def drift (v : Design) := [0,1,2,3].map (moment v)
set_option maxHeartbeats 1200000 in
theorem aFree : drift a = [0,0,0,0] := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem bFree : drift b = [0,0,0,0] := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem cFree : drift c = [0,0,0,0] := by decide +kernel
theorem different : [a,b,c].map (fun t => lag t 1) = [-25,-23,-21] := by decide +kernel

end Switches.Crossings
end
