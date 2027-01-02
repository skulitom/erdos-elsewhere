import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-452 · One change of leader. -/

noncomputable section
namespace Spins.Field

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

def total (e : Bits) (z : ℝ) := ((spins e.length).map fun s =>
  (weight e s : ℝ)*z^(ups s)).sum
def weighted (e : Bits) (z : ℝ) := ((spins e.length).map fun s =>
  (ups s : ℝ)*(weight e s : ℝ)*z^(ups s)).sum
def gap (n k : ℕ) (z : ℝ) :=
  weighted (block n k) z * total (spread n k) z -
    total (block n k) z * weighted (spread n k) z
def uniqueCrossing : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k+2 ≤ n → ∃ u : ℝ, 1 < u ∧ gap n k u = 0 ∧
    (∀ z : ℝ, 1 < z → z < u → 0 < gap n k z) ∧
    (∀ z : ℝ, u < z → gap n k z < 0)

-- Supporting lemmas
def atBias (e : Bits) (z : ℤ) (w : Bool) :=
  ((spins e.length).map fun s =>
    (if w then (ups s : ℤ) else 1) * (weight e s : ℤ) * z^(ups s)).sum
def four (z : ℤ) :=
  atBias (block 4 2) z true * atBias (spread 4 2) z false -
    atBias (block 4 2) z false * atBias (spread 4 2) z true
theorem untilted : atBias (block 4 2) 1 false = 234 := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem crossing : four 1 = 0 := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem small : four 2 = 20928 := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem large : four 4 = -345600 := by decide +kernel

end Spins.Field
end
