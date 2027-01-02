import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-577 · How far ahead is the opening block? -/

noncomputable section
namespace Bounces.Blocks

def ends (n r j : ℕ) := (r*j % n, (r+1)*j % n)

def cross (n r i j : ℕ) : Bool :=
  let x := ends n r i
  let y := ends n r j
  let a := min x.1 x.2
  let b := max x.1 x.2
  let c := min y.1 y.2
  let d := max y.1 y.2
  decide ((a < c ∧ c < b ∧ b < d) ∨ (c < a ∧ a < d ∧ d < b))

def prime (p : ℕ) := 2 ≤ p ∧ ∀ d : ℕ, d ∣ p → d = 1 ∨ d = p

def count (p r : ℕ) :=
  ((List.range p).map fun i =>
    ((List.range i).filter (cross p r i)).length).sum

def total (p n : ℕ) := ((List.range n).map fun i => count p (i+1)).sum

def target (p : ℕ) :=
  if p%12 = 1 then (p-1)*(p+5)/72 else if p%12 = 7 then (p-3)/4 else (p-5)/6

def leastGap : Prop :=
  ∀ p : ℕ, prime p → 7 ≤ p →
    (∀ i k : ℕ, 1 ≤ i → 1 ≤ k → i+k ≤ (p-3)/2 →
      total p (i+k) + target p ≤ total p i + total p k) ∧
    ∃ i k : ℕ, 1 ≤ i ∧ 1 ≤ k ∧ i+k ≤ (p-3)/2 ∧
      total p (i+k) + target p = total p i + total p k

-- Supporting lemmas
theorem first : count 7 1 = 4 := by decide +kernel
theorem second : count 7 2 = 3 := by decide +kernel
theorem sharp : total 7 2 + target 7 = total 7 1 + total 7 1 := by decide +kernel
theorem twelve (a : ℕ) : target (12*a+1) = a*(2*a+1) := by
  unfold target
  rw [if_pos (by omega), show 12*a+1-1=12*a by omega,
    show 12*a*(12*a+1+5) = a*(2*a+1)*72 by ring, Nat.mul_div_cancel _ (by decide)]
theorem orientations : cross 7 1 2 5 = true ∧ cross 7 1 5 2 = true := by decide

end Bounces.Blocks
end
