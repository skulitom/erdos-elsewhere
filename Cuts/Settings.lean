import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! EE-007 · Cut the square indefinitely, using a fixed menu of ratios. -/

namespace Cuts.Settings

abbrev Tile := ℝ × ℝ

/-- One straight, axis-parallel cut of a single tile. Only the two side
lengths matter. The order in which the two children are stored is immaterial. -/
def step (r : ℝ) (s t : List Tile) : Prop :=
  ∃ (l m : List Tile) (a b : ℝ), s = l ++ (a,b) :: m ∧
    (t = l ++ (r*a,b) :: ((1-r)*a,b) :: m ∨
     t = l ++ (a,r*b) :: (a,(1-r)*b) :: m)

/-- With i cuts complete there are i+1 pieces. Check every tile at
every stage, starting with the uncut unit square. -/
def fits (menu : Set ℝ) (D : ℝ) : Prop :=
  ∃ s : ℕ → List Tile, s 0 = [(1,1)] ∧ ∀ i : ℕ,
    (∀ p ∈ s i, ((i : ℝ)+1)*(p.1^2+p.2^2) ≤ D) ∧
    ∃ r ∈ menu, 1/2 ≤ r ∧ r < 1 ∧ step r (s i) (s (i+1))

noncomputable def budget (x : ℝ) := 3*(1+(1-x)^2)

/-- The two ratios that make the constraints at 3, 4 and 5 pieces tight. -/
def parameters (x y : ℝ) : Prop :=
  69/100 ≤ x ∧ x ≤ 7/10 ∧ 58/100 ≤ y ∧ y ≤ 59/100 ∧
  4*(x^2+y^2) = budget x ∧ 5*(x^2+(1-y)^2) = budget x

/-- Can a menu of at most three settings attain the optimal budget? -/
def threeSuffice : Prop :=
  ∃ x y u v w : ℝ, parameters x y ∧ fits {u,v,w} (budget x)

-- Supporting lemmas

theorem step_length {r : ℝ} {s t : List Tile} (h : step r s t) :
    t.length = s.length + 1 := by
  obtain ⟨l,m,a,b,rfl,h⟩ := h
  rcases h with rfl | rfl <;> simp [Nat.add_assoc]

theorem ratio_identity {x y : ℝ} (h : parameters x y) :
    y = 1/2 + budget x / 40 := by
  obtain ⟨_,_,_,_,h₄,h₅⟩ := h
  linarith

private theorem ordered {a b : ℝ} (ha : 0 ≤ a) (h : b^2 ≤ a^2) :
    b ≤ a := by
  by_contra! hab
  linarith [mul_pos (sub_pos.mpr hab) (show 0 < b+a by linarith)]

/-- The three necessary inequalities from the first five stages force
both ratios. The geometric reduction is explained in the note. -/
theorem forced {x y a b : ℝ} (h : parameters x y)
    (h₃ : budget a ≤ budget x) (h₄ : 4*(a^2+b^2) ≤ budget x)
    (h₅ : 5*(a^2+(1-b)^2) ≤ budget x) : a = x ∧ b = y := by
  obtain ⟨hx,hx',hy,hy',e₄,e₅⟩ := h
  have hax : x ≤ a := by
    have hs : (1-a)^2 ≤ (1-x)^2 := by unfold budget at h₃; linarith
    linarith [ordered (show 0 ≤ 1-x by linarith) hs]
  have hs : x^2 ≤ a^2 := by
    linarith [mul_nonneg (sub_nonneg.mpr hax) (show 0 ≤ a+x by linarith)]
  have hby : b ≤ y := ordered (by linarith) (by linarith)
  have hyb : 1-b ≤ 1-y := ordered (by linarith) (by linarith)
  have eq : b = y := by linarith
  subst b
  exact ⟨le_antisymm (ordered (by linarith) (by linarith)) hax, rfl⟩

/-- A pair of settings fails because certain tiles would have to be cut
before six or eight pieces. These are the squared-diagonal comparisons. -/
theorem deadlines {x y : ℝ} (h : parameters x y) :
    budget x < 6*((x*x)^2+y^2) ∧ budget x < 8*(y^2+(1-x)^2) ∧
    budget x < 8*(y^2+(x*(1-y))^2) ∧ budget x < 8*x^2 := by
  obtain ⟨hx,hx',hy,hy',_,_⟩ := h
  have hy2 : (58/100 : ℝ)^2 ≤ y^2 := by nlinarith
  have hx2 : (69/100 : ℝ)^2 ≤ x*x := by nlinarith
  have hx4 : ((69/100 : ℝ)^2)^2 ≤ (x*x)^2 := by nlinarith only [hx2]
  have hxy : (69/100 : ℝ)*(41/100) ≤ x*(1-y) := by
    nlinarith [mul_nonneg (show 0 ≤ x-69/100 by linarith)
      (show 0 ≤ 59/100-y by linarith)]
  have hxy2 : ((69/100 : ℝ)*(41/100))^2 ≤ (x*(1-y))^2 := by nlinarith only [hxy]
  have hc : budget x ≤ 33/10 := by unfold budget; nlinarith
  have h₀ : (3/10 : ℝ)^2 ≤ (1-x)^2 := by nlinarith
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- At each repeat the number of pieces scales by four while squared
diagonals scale by a quarter. -/
theorem repeat_score (n a b : ℝ) :
    (4*n)*((a/2)^2+(b/2)^2) = n*(a^2+b^2) := by ring

end Cuts.Settings
