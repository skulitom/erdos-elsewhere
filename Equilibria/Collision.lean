import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-295 · The chance of choosing alike. -/

noncomputable section
namespace Equilibria.Collision

abbrev Game := ℕ → ℕ → ℤ
def game (n : ℕ) (a : Game) : Prop :=
  (∀ i < n, a i i = 0) ∧
    ∀ i < n, ∀ j < n, i ≠ j → a i j = -(a j i) ∧ (a i j = 1 ∨ a i j = -1)
def secure (n : ℕ) (a : Game) (p : ℕ → ℝ) : Prop :=
  (∀ i < n, 0 ≤ p i) ∧ ((List.range n).map p).sum = 1 ∧
  ∀ i < n, ((List.range n).map fun j => (a i j : ℝ)*p j).sum ≤ 0
-- Each entry in pairs contributes an independent sign above the diagonal.
def pairs (n : ℕ) := (List.range n).flatMap fun i =>
  ((List.range i).map fun j => (j,i))
def gamesOn : List (ℕ × ℕ) → List Game
  | [] => [fun _ _ => 0]
  | (i,j)::ps => (gamesOn ps).flatMap fun a =>
    [fun r s => if r = i ∧ s = j then 1 else if r = j ∧ s = i then -1 else a r s,
     fun r s => if r = i ∧ s = j then -1 else if r = j ∧ s = i then 1 else a r s]
def average (n : ℕ) (f : Game → ℝ) : ℝ :=
  let xs := gamesOn (pairs n)
  (xs.map f).sum / xs.length

def collision (n : ℕ) (p : ℕ → ℝ) := ((List.range n).map fun i => (p i)^2).sum

def collisionLimit : Prop :=
  ∀ P : ℕ → Game → ℕ → ℝ, (∀ n, 0 < n → ∀ a, game n a → secure n a (P n a)) →
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      |(n : ℝ) * average n (fun a => collision n (P n a)) - Real.pi| < ε

-- Supporting lemmas
def champion (a : Game) : Bool :=
  (List.range 3).any fun i => ((List.range 3).map (a i)).sum == 2

theorem sampleSpace : (gamesOn (pairs 3)).length = 8 := by decide +kernel
theorem six : ((gamesOn (pairs 3)).filter champion).length = 6 := by decide +kernel
theorem pureRate : collision 3 (fun i => if i = 0 then 1 else 0) = 1 := by
  norm_num [collision, List.range_succ]
theorem cycleRate : collision 3 (fun _ => 1/3) = 1/3 := by
  norm_num [collision, List.range_succ]
theorem mixedRate : (3 : ℝ) * ((6*1+2*(1/3))/8) = 5/2 := by norm_num

end Equilibria.Collision
end
