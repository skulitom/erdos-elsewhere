import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-512 · The price of a legal detour. -/

noncomputable section
namespace Houses.Exchange

def within (m t a u : ℕ) : Bool :=
  decide (t*a < m*(u+1) ∧ m*u < t*a+m)

def valid (v w : List ℕ) :=
  (List.range v.length).all fun i =>
    within v.sum w.length (v[i]?.getD 0) (w.count i)

def legal (v w : List ℕ) : Bool :=
  w.length == v.sum && w.all (fun i => i < v.length) &&
    (List.range (w.length+1)).all fun j => valid v (w.take j)

def swap (w : List ℕ) (i : ℕ) :=
  if i+1 < w.length then
    (w.set i (w[i+1]?.getD 0)).set (i+1) (w[i]?.getD 0)
  else w

def stays (v : List ℕ) : List ℕ → List ℕ → Bool
  | w, [] => legal v w
  | w, i::is => legal v w && stays v (swap w i) is

def shortPath : Prop :=
  ∀ v w : List ℕ, 2 ≤ v.length → (∀ a ∈ v, 0 < a) → legal v w = true →
    ∀ r : List ℕ, legal v (r.foldl swap w) = true →
      ∃ s : List ℕ, stays v w s = true ∧ s.foldl swap w = r.foldl swap w ∧
        s.length ≤ 2*r.length

-- Supporting lemmas
def v := [1,1,2,3]
def w := [2,3,0,2,3,1,3]
def dest := [2,3,1,2,3,0,3]
def detour := [3,2,3,4,3,2,3]
theorem ends : legal v w = true ∧ legal v dest = true := by decide +kernel
theorem blocked : legal v (swap w 2) = false ∧ legal v (swap w 4) = false := by decide +kernel
theorem direct : [2,3,4,3,2].foldl swap w = dest := by decide +kernel
theorem there : detour.foldl swap w = dest := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem works : stays v w detour = true := by decide +kernel

end Houses.Exchange
end
