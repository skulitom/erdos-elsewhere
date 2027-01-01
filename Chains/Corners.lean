import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-072 · Unit turns. -/

noncomputable section
namespace Chains.Corners

abbrev Vec := ℕ × ℕ
abbrev Path := List Vec

def det (u v : Vec) : ℤ := (u.1 : ℤ)*v.2 - (u.2 : ℤ)*v.1

def valid (n : ℕ) (p : Path) : Prop :=
  (p.map Prod.fst).sum = n ∧ (p.map Prod.snd).sum = n ∧
  (∀ u ∈ p, 0 < u.1 ∧ 0 < u.2) ∧ p.Pairwise (fun u v => 0 < det u v)

def longest (n : ℕ) (p : Path) : Prop :=
  valid n p ∧ ∀ q : Path, valid n q → q.length ≤ p.length

def tight (u : Vec) : Path → Bool
  | [] => decide (det u (0,1) = 1)
  | v :: vs => decide (det u v = 1) && tight v vs

def unitTurns : Prop :=
  ∀ n : ℕ, 17 ≤ n → ∃ p : Path, longest n p ∧ tight (1,0) p = true

-- Supporting lemmas
theorem split_left (u v : Vec) : det u (u.1+v.1,u.2+v.2) = det u v := by
  simp [det]
  ring

theorem split_right (u v : Vec) : det (u.1+v.1,u.2+v.2) v = det u v := by
  simp [det]
  ring

def nine : Path := [(2,1),(3,2),(1,1),(2,3),(1,2)]

theorem valid_nine : valid 9 nine := by
  simp [valid, nine, det, List.pairwise_cons]

theorem tight_nine : tight (1,0) nine = true := by decide +kernel

theorem loose_sixteen : det (5,1) (3,1) = 2 := by decide

end Chains.Corners
end
