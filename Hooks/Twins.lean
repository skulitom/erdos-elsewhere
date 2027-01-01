import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-157 · Two readings of a diagram. -/

noncomputable section
namespace Hooks.Twins

abbrev Shape := List ℕ

def shape (s : Shape) : Prop := s.Pairwise (· ≥ ·) ∧ ∀ a ∈ s, 0 < a

def height (s : Shape) (j : ℕ) := (s.filter (· > j)).length

def transpose (s : Shape) := (List.range (s.headD 0)).map (height s)

def cells (s : Shape) :=
  (List.range s.length).flatMap fun i =>
    (List.range (s[i]?.getD 0)).map (fun j => (i,j))

def hook (s : Shape) (p : ℕ × ℕ) :=
  (s[p.1]?.getD 0) + height s p.2 - (p.1 + p.2 + 1)

def hooks (s : Shape) := (cells s).map (hook s)

def capped (s : Shape) : Prop := ∀ a ∈ s, s.count a ≤ 2

def legal (s : Shape) : Prop := shape s ∧ capped s ∧ capped (transpose s)

def place (x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: place x ys

def ordered (s : List ℕ) := s.foldr place []

def readings (s : Shape) :=
  (ordered (hooks s), ordered ((cells s).map fun p => p.1 + p.2))

def manyTwins : Prop :=
  ∀ k : ℕ, ∃ family : List Shape, family.Nodup ∧ k ≤ family.length ∧
    (∀ s ∈ family, legal s) ∧
    ∀ s ∈ family, ∀ t ∈ family, s ≠ t → t ≠ transpose s ∧ readings s = readings t

-- Supporting lemmas
def a : Shape := [11,9,9,8,8,6,4,3,3,2]
def b : Shape := [11,9,8,8,7,5,5,4,4,2]

theorem sizes : a.sum = 63 ∧ b.sum = 63 := by decide +kernel

theorem permitted : legal a ∧ legal b := by
  unfold legal shape capped
  decide +kernel

theorem distinct : a ≠ b ∧ a ≠ transpose b ∧ b ≠ transpose a := by decide +kernel

set_option maxHeartbeats 1800000 in
theorem collision : readings a = readings b := by decide +kernel

end Hooks.Twins
end
