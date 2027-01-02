import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-451 · The first missing angle. -/

noncomputable section
namespace Spins.Zeros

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

def value (e : Bits) (x : ℝ) :=
  ((spins e.length).map fun s =>
    (weight e s : ℝ)*Real.cos (((ups s:ℝ)-(e.length:ℝ)/2)*x)).sum
def first (e : Bits) (t : ℝ) :=
  0 < t ∧ t ≤ Real.pi ∧ value e t = 0 ∧ ∀ x : ℝ, 0 < x → x < t → value e x ≠ 0
def angleOrder : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k+2 ≤ n → ∀ e, layout n k e →
    ∃ a b c, first (block n k) a ∧ first e b ∧ first (spread n k) c ∧ a ≤ b ∧ b ≤ c

-- Supporting lemmas
theorem reflect (x u n : ℝ) :
    Real.cos ((n-u-n/2)*x) = Real.cos ((u-n/2)*x) := by
  rw [show (n-u-n/2)*x = -((u-n/2)*x) by ring, Real.cos_neg]
theorem aligned : weight (block 6 3) (List.replicate 6 true) = 512 := by decide +kernel
theorem opposite : weight (block 6 3) (spread 6 3) = 1 := by decide +kernel
theorem origin (a : ℝ) : Real.cos (a * 0) = 1 := by simp

end Spins.Zeros
end
