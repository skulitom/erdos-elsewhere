import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-580 · A period with two extra chords? -/

noncomputable section
namespace Bounces.Period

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

def eventual : Prop :=
  ∀ r : ℕ, 1 ≤ r → ∃ N : ℕ, 3 ≤ N ∧ ∀ n : ℕ, N ≤ n →
    width (n+4*r+2) r = width n r + 2

-- Supporting lemmas
theorem before : good 41 3 [11,29,12,30,13,14,21] = true := by decide +kernel
theorem after : good 55 3 [15,39,16,40,17,18,19,38] = true := by decide +kernel
theorem threshold : 41+4*3+2 = 55 := by decide
theorem period (n r : ℕ) : (n+4*r+2)/(2*r+1) = n/(2*r+1)+2 := by
  rw [show n+4*r+2=n+2*(2*r+1) by ring, Nat.add_mul_div_right n 2 (by omega)]
theorem shared : cross 6 2 1 4 = false := by decide

end Bounces.Period
end
