import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Data.Finset.SDiff

/-! EE-542 · A lost edge and a longer walk. -/

noncomputable section
namespace Torsion.Survive

abbrev Site := ℤ × ℤ

def side (n : ℕ) := (Finset.range n).image (fun i : ℕ => (i : ℤ))
def box (n : ℕ) := (side n) ×ˢ (side n)

def flap (n : ℕ) : Finset Site :=
  let c : ℤ := ((n-1)/2 : ℕ)
  let h : ℤ := (n:ℤ)-1
  ((box n) \ {(0,0),(0,h),(h,0),(h,h)}) ∪
    {(c-1,(n:ℤ)),(c,(n:ℤ)),(c+1,(n:ℤ)),(c+2,(n:ℤ))}

def paths (S : Finset Site) : ℕ → Site → ℕ
  | 0, p => if p ∈ S then 1 else 0
  | k+1, p => if p ∈ S then
    paths S k (p.1-1,p.2) + paths S k (p.1+1,p.2) +
    paths S k (p.1,p.2-1) + paths S k (p.1,p.2+1) else 0

def walks (S : Finset Site) (k : ℕ) := ∑ p ∈ S, paths S k p

def crossing : Prop :=
  ∀ n k : ℕ, 7 ≤ n →
    (walks (box n) k < walks (flap n) k ↔ (if n = 7 then 7 else 4) ≤ k)

-- Supporting lemmas
theorem zero (S : Finset Site) : walks S 0 = S.card := by
  calc
    walks S 0 = ∑ _ ∈ S, (1 : ℕ) := by
      apply Finset.sum_congr rfl
      intro i hi
      simp [paths, hi]
    _ = S.card := by simp
theorem outside (S : Finset Site) (p : Site) (k : ℕ) (h : p ∉ S) :
    paths S k p = 0 := by cases k <;> simp [paths, h]
theorem corner : paths (box 7) 1 (0,0) = 2 := by decide +kernel
theorem moved : paths (flap 7) 1 (2,7) = 2 := by decide +kernel
theorem middle : paths (flap 7) 1 (3,7) = 3 := by decide +kernel

end Torsion.Survive
end
