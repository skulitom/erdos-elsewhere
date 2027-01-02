import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-578 · Which two frames have exceptionally large crossing families? -/

noncomputable section
namespace Bounces.Crowds

def ends (n r j : ℕ) := (r*j % n, (r+1)*j % n)

def cross (n r i j : ℕ) : Bool :=
  let x := ends n r i
  let y := ends n r j
  let a := min x.1 x.2
  let b := max x.1 x.2
  let c := min y.1 y.2
  let d := max y.1 y.2
  decide ((a < c ∧ c < b ∧ b < d) ∨ (c < a ∧ a < d ∧ d < b))

def good (n r : ℕ) (J : List ℕ) :=
  J.all (fun i => decide (0 < i ∧ i < n)) && J.all (fun i =>
    J.all (fun j => i == j || cross n r i j))

def fits (n r k : ℕ) :=
  ∃ J : List ℕ, J.Nodup ∧ J.length = k ∧ good n r J = true

def width (n r : ℕ) :=
  ((List.range (n+1)).filter fun k => by
    classical
    exact decide (fits n r k)).foldl max 0

def prime (p : ℕ) := 2 ≤ p ∧ ∀ d : ℕ, d ∣ p → d = 1 ∨ d = p

def onlyTwo : Prop :=
  ∀ p r : ℕ, prime p → 29 ≤ p → 1 ≤ r → r ≤ (p-3)/2 →
    (2*((p+8)/10) < width p r ↔ r = 1 ∨ r = (p-3)/2)

-- Supporting lemmas
theorem opening : good 29 1 [10,11,12,13,14,15,16,17,18,19] = true := by decide +kernel
theorem finalFrame : good 29 13 [7,19,17,15,14,11,9] = true := by decide +kernel
theorem boundary : good 29 2 [11,18,13,14,15,16] = true := by decide +kernel
theorem oneWitness : fits 29 2 6 :=
  ⟨[11,18,13,14,15,16], by decide, rfl, boundary⟩
theorem small : good 23 1 [8,9,10,11,12,13,14,15] = true := by decide +kernel
theorem threshold : 2*((29+8)/10) = 6 := by decide

end Bounces.Crowds
end
