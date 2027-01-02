import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-450 · An odd exception ends at twenty-two. -/

noncomputable section
namespace Spins.Middle

abbrev Bits := List Bool
def spins : ℕ → List Bits
  | 0 => [[]]
  | n+1 => (spins n).map (false :: ·) ++ (spins n).map (true :: ·)
def weight (e s : Bits) :=
  (List.zipWith (fun (b : Bool) (p : Bool × Bool) =>
    if p.1 = p.2 then (if b then 4 else 2) else (1:ℕ))
    e (s.zip (s.drop 1 ++ s.take 1))).prod
def ups (s : Bits) := s.count true
def layout (n k : ℕ) (e : Bits) := e.length = n ∧ ups e = k
def block (n k : ℕ) := List.replicate k true ++ List.replicate (n-k) false
def spread (n k : ℕ) := (List.range n).map fun i =>
  decide (i*k/n < (i+1)*k/n)

def pairRun (m : ℕ) (a : Bool) := (List.replicate m [a,!a]).flatten
def twoDefects (r : ℕ) : Bits :=
  [true,true] ++ pairRun r false ++ [false,false] ++ pairRun (r-1) true
def trial (r : ℕ) := if r ≤ 5 then twoDefects r else pairRun (2*r+1) true
def middle (e : Bits) := ((spins e.length).map fun s =>
  if 2*ups s = e.length then weight e s else 0).sum
def centralPeak : Prop :=
  ∀ r : ℕ, 1 ≤ r → layout (4*r+2) (2*r+1) (trial r) ∧
    ∀ e, layout (4*r+2) (2*r+1) e → middle e ≤ middle (trial r)

-- Supporting lemmas
theorem six : trial 1 = [true,true,false,true,false,false] := by decide +kernel
theorem size (n : ℕ) (b : Bool) : (pairRun n b).length = n*2 := by
  induction n with
  | zero => simp [pairRun]
  | succ n ih =>
    unfold pairRun at *
    rw [List.replicate_succ, List.flatten_cons, List.length_append, ih]
    simp [Nat.succ_mul, Nat.add_comm]
set_option maxHeartbeats 1600000 in
theorem joined : middle (trial 1) = 554 := by decide +kernel
set_option maxHeartbeats 1600000 in
theorem regular : middle (pairRun 3 true) = 506 := by decide +kernel

end Spins.Middle
end
