import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-399 · Two neighborhoods or a checkerboard?. -/

noncomputable section
namespace Confluence.Habitats

abbrev Habitat := List Bool
-- false represents a two, true a three.
def offspring (kind : Bool) (x : ℝ) :=
  if kind then x-x^2+x^3/3 else x-x^2/2
def survival (v : Habitat) : ℕ → ℕ → ℝ
  | 0, _ => 1
  | t+1, i =>
    let n := v.length
    let x := (survival v t ((i+n-1)%n) + survival v t ((i+1)%n))/2
    offspring (v.getD i false) x
def average (v : Habitat) (t : ℕ) :=
  ((List.range v.length).map (survival v t)).sum / v.length
def blocks (m : ℕ) := List.replicate m false ++ List.replicate m true
def striped (m : ℕ) := (List.replicate m [false,true]).flatten
def twoPatterns : Prop :=
  ∀ m t : ℕ, 2 ≤ m → 2 ≤ t → ∀ v : Habitat, v.count false = m → v.count true = m →
    average (striped m) t ≤ average v t ∧ average v t ≤ average (blocks m) t

-- Supporting lemmas
theorem two (x : ℝ) : offspring false x = (1-(1-x)^2)/2 := by
  simp [offspring]; ring
theorem three (x : ℝ) : offspring true x = (1-(1-x)^3)/3 := by
  simp [offspring]; ring
theorem neighbors : average (blocks 2) 2 = 3095/10368 := by
  change ((survival [false,false,true,true] 2 0 + (survival [false,false,true,true] 2 1 +
    (survival [false,false,true,true] 2 2 + (survival [false,false,true,true] 2 3 + 0)))) /
    (↑(4 : ℕ) : ℝ)) = _
  norm_num [survival,offspring,List.getD]
theorem alternating : average (striped 2) 2 = 41/144 := by
  change ((survival [false,true,false,true] 2 0 + (survival [false,true,false,true] 2 1 +
    (survival [false,true,false,true] 2 2 + (survival [false,true,false,true] 2 3 + 0)))) /
    (↑(4 : ℕ) : ℝ)) = _
  norm_num [survival,offspring,List.getD]

end Confluence.Habitats
end
