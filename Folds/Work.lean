import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-064 · Moving paper. -/

noncomputable section
namespace Folds.Work

abbrev Profile := List ℕ
abbrev Move := Bool × ℕ

def orient (right : Bool) (w : Profile) := if right then w.reverse else w

def foldLeft (k : ℕ) (w : Profile) : Profile :=
  List.zipWith (· + ·) (w.take k).reverse (w.drop k) ++ w.drop (2*k)

def step (w : Profile) (m : Move) : Profile :=
  orient m.1 (foldLeft m.2 (orient m.1 w))

def play (w : Profile) : List Move → Profile
  | [] => w
  | m :: ms => play (step w m) ms

def legal (w : Profile) : List Move → Bool
  | [] => true
  | m :: ms => decide (0 < m.2 ∧ 2*m.2 ≤ w.length) && legal (step w m) ms

def work (w : Profile) : List Move → ℕ
  | [] => 0
  | m :: ms => ((orient m.1 w).take m.2).sum + work (step w m) ms

def linearWork : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 0 < n →
    let w := List.replicate n 1
    ∃ ms : List Move, legal w ms = true ∧ play w ms = [n] ∧ work w ms ≤ C*n

-- Supporting lemmas
def seven := List.replicate 7 (1:ℕ)
def moves : List Move := [(false,2),(false,1),(true,2),(true,1)]

theorem valid_seven : legal seven moves = true := by decide +kernel

theorem final_seven : play seven moves = [7] := by decide +kernel

theorem cost_seven : work seven moves = 8 := by decide +kernel

theorem orientation (b : Bool) (w : Profile) : orient b (orient b w) = w := by
  cases b <;> simp [orient]

end Folds.Work
end
