import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-579 · Can a short relation predict the crossing width? -/

noncomputable section
namespace Bounces.Slope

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

def relation (p r s : ℕ) := ∃ b : ℕ, 0 < b ∧ b < s ∧ p ∣ s*r+b

def tight : Prop :=
  ∃ C : ℕ, 1 ≤ C ∧ ∀ p r s : ℕ, prime p → 1 ≤ r → r ≤ (p-3)/2 →
    relation p r s → (∀ h : ℕ, relation p r h → s ≤ h) →
    C*s*s < p → width p r = s

-- Supporting lemmas
theorem exampleRel : relation 23 7 3 := ⟨2,by decide,by decide,by decide⟩
theorem triple : fits 23 7 3 :=
  ⟨[4,18,11], by decide, rfl, by decide +kernel⟩
theorem shortRel : relation 17 4 4 := ⟨1,by decide,by decide,by decide⟩
theorem near : good 17 4 [3,6,12] = true := by decide +kernel
theorem endpoint (a b r j : ℕ) :
    a*(r*j)+b*((r+1)*j) = ((a+b)*r+b)*j := by ring
theorem increasing (a b x y u v : ℕ) (ha : 0 < a) (hx : x < u) (hy : y ≤ v) :
    a*x+b*y < a*u+b*v := by
  exact Nat.add_lt_add_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hx ha) (Nat.mul_le_mul_left b hy)

end Bounces.Slope
end
