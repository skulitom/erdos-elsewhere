import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-097 · Half of each color. -/

noncomputable section
namespace Reunion.Ribbon

abbrev Mask := List Bool

def base (n : ℕ) : List Mask :=
  (List.range n).map fun i =>
    List.replicate i false ++ [true] ++ List.replicate (n-1-i) false

def mirror (w : Mask) (a : ℕ) := (w.take a).reverse ++ w

def patterns : ℕ → ℕ → List Mask
  | 0, n => base n
  | k+1, n => base n ++ (List.range (n/2)).flatMap fun i =>
      (patterns k (n-(i+1))).flatMap fun w =>
        [mirror w (i+1), (mirror w.reverse (i+1)).reverse]

def hit {q : ℕ} (s : List (Fin q)) (w : Mask) (a : Fin q) : ℕ :=
  ((s.zip w).filter fun z => z.1 == a && z.2).length

def fairPunch : Prop :=
  ∀ s : List (Fin 3), 0 < s.length → (∀ a : Fin 3, s.count a % 2 = 0) →
    ∃ w ∈ patterns s.length s.length, ∀ a : Fin 3, 2 * hit s w a = s.count a

-- Supporting lemmas
def exampleMask : Mask := [true,false,false,true,true,false]

theorem two_steps : mirror (mirror [true,false] 2) 2 = exampleMask := by rfl

theorem reachable : exampleMask ∈ patterns 2 6 := by decide +kernel

theorem three_colors :
    ∀ a : Fin 3, 2 * hit [0,0,1,1,2,2] exampleMask a =
      ([0,0,1,1,2,2] : List (Fin 3)).count a := by decide +kernel

theorem third_color (a b c x y z : ℕ)
    (h : 2*(x+y+z) = a+b+c) (hx : 2*x = a) (hy : 2*y = b) :
    2*z = c := by omega

theorem mirror_size (w : Mask) (a : ℕ) (ha : a ≤ w.length) :
    (mirror w a).length = a + w.length := by simp [mirror, Nat.min_eq_left ha]

end Reunion.Ribbon
end
