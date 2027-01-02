import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.List.Perm.Basic

/-! EE-597 · Which rooks are hardest to spread out? -/

noncomputable section
namespace Leveling.Rooks

abbrev Cell := ℕ × ℕ

def cells (n : ℕ) := (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)
def supply (n : ℕ) := (List.range n).flatMap fun i => List.replicate n i
def ships (n : ℕ) (f : Cell → ℕ) := ((cells n).map f).Perm (supply n)

def gap (i j : ℕ) := max (i-j) (j-i)
def fare (p : List ℕ) (i : ℕ) (x : Cell) :=
  max (gap i x.1) (gap (p[i]?.getD 0) x.2)
def bill (p : List ℕ) (f : Cell → ℕ) :=
  ((cells p.length).map fun x => fare p (f x) x).sum

def straight (n : ℕ) (p : List ℕ) := p = List.range n ∨ p = (List.range n).reverse

def hardestBoard : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ p : List ℕ, p.Perm (List.range n) →
    (∃ f, ships n f ∧ bill p f ≤ n*(n*n/4)) ∧
    ((∀ f, ships n f → n*(n*n/4) ≤ bill p f) ↔ straight n p)

-- Supporting lemmas
def roof (n : ℕ) (x : Cell) :=
  min (max x.1 x.2) (max (n-1-x.1) (n-1-x.2))
def toll (n i : ℕ) := min i (n-1-i)

theorem perCell (n i : ℕ) (x : Cell) :
    roof n x ≤ max (gap i x.1) (gap i x.2) + toll n i := by
  unfold roof gap toll
  omega

def assign (x : Cell) : ℕ :=
  [0,0,1,2, 0,0,1,2, 1,1,2,3, 3,2,3,3][4*x.1+x.2]?.getD 0

theorem quota : ships 4 assign := by unfold ships; decide +kernel
theorem attainment : bill (List.range 4) assign = 16 := by decide +kernel

theorem roofTotal : ((cells 4).map (roof 4)).sum = 24 := by decide +kernel
theorem tollTotal : ((supply 4).map (toll 4)).sum = 8 := by decide +kernel

theorem lowerFour (f : Cell → ℕ) (hf : ships 4 f) :
    16 ≤ bill (List.range 4) f := by
  have edge (x : Cell) (hx : x ∈ cells 4) :
      roof 4 x ≤ fare (List.range 4) (f x) x + toll 4 (f x) := by
    have hm := hf.mem_iff.mp (List.mem_map.mpr ⟨x,hx,rfl⟩)
    have he : (supply 4).all (fun i => decide ((List.range 4)[i]?.getD 0 = i)) = true := by
      decide +kernel
    have hi := List.all_eq_true.mp he (f x) hm
    simp only [decide_eq_true_eq] at hi
    unfold fare
    rw [hi]
    exact perCell 4 (f x) x
  have aux (l : List Cell) (h : ∀ x ∈ l, x ∈ cells 4) :
      (l.map (roof 4)).sum ≤ (l.map fun x => fare (List.range 4) (f x) x).sum +
        ((l.map f).map (toll 4)).sum := by
    induction l with
    | nil => simp
    | cons x xs ih =>
      have ht := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
      have hx := edge x (h x (List.mem_cons_self ..))
      simp only [List.map_cons, List.sum_cons]
      omega
  have w := aux (cells 4) (fun _ h => h)
  rw [roofTotal, (hf.map (toll 4)).sum_eq, tollTotal] at w
  unfold bill
  rw [List.length_range]
  omega

end Leveling.Rooks
end
