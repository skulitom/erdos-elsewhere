import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-066 · A skyline in paper. -/

noncomputable section
namespace Folds.Profile

abbrev Heights := List ℕ
abbrev Move := Bool × ℕ

def orient (right : Bool) (w : Heights) := if right then w.reverse else w

def foldLeft (k : ℕ) (w : Heights) : Heights :=
  List.zipWith (· + ·) (w.take k).reverse (w.drop k) ++ w.drop (2*k)

def step (w : Heights) (m : Move) : Heights :=
  orient m.1 (foldLeft m.2 (orient m.1 w))

def play (w : Heights) : List Move → Heights
  | [] => w
  | m :: ms => play (step w m) ms

def legal (w : Heights) : List Move → Bool
  | [] => true
  | m :: ms => decide (0 < m.2 ∧ 2*m.2 ≤ w.length) && legal (step w m) ms

def scalable : Prop :=
  ∀ p : Heights, p ≠ [] → (∀ x ∈ p, 0 < x) →
    ∃ a : ℕ, 0 < a ∧ ∃ ms : List Move,
      let w := List.replicate (a*p.sum) 1
      legal w ms = true ∧ play w ms = p.map (fun x => a*x)

-- Supporting lemmas
def zigzag : Heights := [1,2,1,2,1]
def flat : Heights := List.replicate (4*zigzag.sum) 1
def plan : List Move :=
  [(true,6),(true,1),(true,2),(false,1),(false,2),(false,1),(false,6),(false,4)]

theorem twenty_eight : flat.length = 28 := by decide +kernel

theorem plan_legal : legal flat plan = true := by decide +kernel

theorem four_copies : play flat plan = zigzag.map (fun x => 4*x) := by decide +kernel

theorem length_orient (b : Bool) (w : Heights) : (orient b w).length = w.length := by
  cases b <;> simp [orient]

theorem double_step (a b c d : ℕ) :
    foldLeft 2 [a,b,c,d] = [b+c,a+d] := rfl

end Folds.Profile
end
