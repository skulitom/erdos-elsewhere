import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-143 · The cost of an integer ruler. -/

noncomputable section
namespace Drops.Grid

abbrev Gaps := List ℕ

def cut (u v : Gaps) : Prop :=
  ∃ l r : Gaps, ∃ x y : ℕ, 0 < x ∧ 0 < y ∧
    u = l ++ (x+y) :: r ∧ v = l ++ x :: y :: r

def cost (w : Gaps) := (w.map (fun x => x^2)).sum

def ideal (N m : ℕ) := m*(N/m)^2 + (N%m)*(2*(N/m)+1)

def gridSixteenths : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ N ≥ K, 0 < N →
    ∃ w : ℕ → Gaps, w 1 = [N] ∧ (∀ m : ℕ, 1 ≤ m → m < N → cut (w m) (w (m+1))) ∧
      ∀ m : ℕ, 1 ≤ m → m ≤ N → (cost (w m) : ℝ) ≤ (16/15+ε) * ideal N m

-- Supporting lemmas
theorem transfer (x y : ℕ) (h : y+2 ≤ x) : (x-1)^2+(y+1)^2 < x^2+y^2 := by
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le h
  rw [hz,show y+2+z-1 = y+1+z by omega]
  nlinarith

theorem parity (x y : ℕ) (h : (x+y)%2=1) : x%2=1 ∨ y%2=1 := by omega

theorem obstruction (E F k : ℕ) (h : 2*k ≤ E+F) :
    18*k ≤ 15*E ∨ 12*k ≤ 15*F := by omega

theorem thirty : ideal 30 10 = 90 ∧ ideal 30 15 = 60 := by decide

end Drops.Grid
end
