import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-248 · Connecting two landscapes by reversals. -/

noncomputable section
namespace Valleys.Reverse

abbrev Line := List ℕ
abbrev Diagram := List (ℕ × ℕ)

-- Stop at the first lower vertex. An empty side costs the sentinel n.
def seek (n x : ℕ) : ℕ → Line → ℕ
  | _, [] => n
  | z, y::ys => if y < x then z else seek n x (max y z) ys

def death (p : Line) (x : ℕ) : ℕ :=
  let i := p.idxOf x
  min (seek p.length x x (p.take i).reverse)
      (seek p.length x x (p.drop (i+1)))

def bars (p : Line) : Diagram :=
  (List.range p.length).filterMap fun x =>
    let d := death p x
    if 0 < x ∧ x < d then some (x,d) else none


def same (p q : Line) : Prop :=
  bars p = bars q ∧
  bars (p.map fun i => p.length-1-i) = bars (q.map fun i => q.length-1-i)

def flip (p : Line) (i k : ℕ) :=
  p.take i ++ ((p.drop i).take k).reverse ++ p.drop (i+k)

inductive Reach (p : Line) : Line → Prop
  | start : Reach p p
  | step {q : Line} (i k : ℕ) : Reach p q → 0 < i → 2 ≤ k → i+k < q.length →
      same q (flip q i k) → Reach p (flip q i k)

def connected : Prop :=
  ∀ (n : ℕ) (p q : Line), p.Perm (List.range n) → q.Perm (List.range n) →
    p.head? = q.head? → p.getLast? = q.getLast? → same p q → Reach p q

-- Supporting lemmas
def demo : Line := [0,4,3,5,2,1]
def middle := flip demo 1 4

theorem first : same demo middle := by unfold same; decide +kernel
theorem second : same middle (flip middle 2 3) := by unfold same; decide +kernel
theorem finish : flip middle 2 3 = [0,2,4,3,5,1] := by decide +kernel

theorem examplePath : Reach demo [0,2,4,3,5,1] := by
  rw [← finish]
  have hm : Reach demo middle :=
    Reach.step 1 4 Reach.start (by decide) (by decide) (by decide) first
  exact Reach.step 2 3 hm (by decide) (by decide) (by decide) second

end Valleys.Reverse
end
