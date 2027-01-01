import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-067 · Read the stack. -/

noncomputable section
namespace Folds.Stack

abbrev Pile := List ℕ
abbrev Strip := List Pile
abbrev Move := Bool × ℕ

def orient (b : Bool) (w : Strip) := if b then w.reverse else w

def turn (k : ℕ) (w : Strip) : Strip :=
  List.zipWith (fun u v => u.reverse ++ v) (w.take k).reverse (w.drop k) ++ w.drop (2*k)

def step (w : Strip) (m : Move) := orient m.1 (turn m.2 (orient m.1 w))

def play (w : Strip) : List Move → Strip
  | [] => w
  | m :: ms => play (step w m) ms

def legal (w : Strip) : List Move → Bool
  | [] => true
  | m :: ms => decide (0 < m.2 ∧ 2*m.2 ≤ w.length) && legal (step w m) ms

def start (n : ℕ) : Strip := (List.range n).map (fun i => [i])

def threeQuarters : Prop :=
  ∀ n : ℕ, 0 < n → ∀ (ms : List Move) (p t : Pile), legal (start n) ms = true →
    play (start n) ms = [p] → t.Sublist p → t.Pairwise (· < ·) →
    4*t.length ≤ 3*n+2

-- Supporting lemmas
def block : List Move := [(false,2),(false,1),(false,1)]

theorem four_more (a : Pile) (b c d e : ℕ) (rest : Strip) :
    play (a :: [b] :: [c] :: [d] :: [e] :: rest) block =
    (d :: (a ++ [b,c,e])) :: rest := by
  simp [block, play, step, orient, turn, List.zipWith]

theorem started (n : ℕ) : (start n).length = n := by simp [start]

theorem six : play (start 6) ((false,1) :: block) = [[4,0,1,2,3,5]] := by decide +kernel

theorem ten : play (start 10) ((false,1) :: (block ++ block)) =
    [[8,4,0,1,2,3,5,6,7,9]] := by decide +kernel

end Folds.Stack
end
