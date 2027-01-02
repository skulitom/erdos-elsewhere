import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-449 · Which edge order spreads the magnetization?. -/

noncomputable section
namespace Spins.Spread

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

def ramp (e : Bits) (t : ℕ) :=
  ((spins e.length).map fun s => weight e s * (t - ups s)).sum
def convexOrder : Prop :=
  ∀ n k t : ℕ, 2 ≤ k → k+2 ≤ n → t ≤ n → ∀ e, layout n k e →
    ramp (spread n k) t ≤ ramp e t ∧ ramp e t ≤ ramp (block n k) t

-- Supporting lemmas
theorem balanced : spread 4 2 = [false,true,false,true] := by decide +kernel
theorem first : ramp (spread 4 2) 2 = 160 := by decide +kernel
theorem second : ramp (block 4 2) 2 = 164 := by decide +kernel
theorem tie : ramp (block 4 2) 3 = ramp (spread 4 2) 3 := by decide +kernel

end Spins.Spread
end
