import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-540 · Where to put two minus signs. -/

noncomputable section
namespace Minuses.Center

abbrev Cell := ℕ × ℕ
abbrev Picture := ℕ × List Cell

-- Rows of a monotone triangle in zero-based column labels.
def above : List ℕ → List (List ℕ)
  | [] => [[]]
  | [_] => [[]]
  | a::b::bs => (List.range (b+1-a)).flatMap fun d =>
      ((above (b::bs)).filter fun v => v.all fun i => decide (a+d < i)).map
        fun v => (a+d)::v

-- Keep the first-row column and every negative site.
def pictures : ℕ → List ℕ → List Picture
  | 0, b => [(b.headD 0, [])]
  | k+1, b => (above b).flatMap fun v =>
      let neg := (v.filter fun j => !(b.contains j)).map fun j => (k+1,j)
      (pictures k v).map fun p => (p.1,neg ++ p.2)

def allPics (n : ℕ) := pictures (n-1) (List.range n)

def same (v w : List Cell) := v.all w.contains && w.all v.contains
def completions (n : ℕ) (s : List Cell) :=
  ((allPics n).filter fun p => same p.2 s).length

def pair (n : ℕ) : List Cell := [(n/2-1,n/2),(n/2,n/2-1)]
def centerTwo : Prop :=
  ∀ n : ℕ, 4 ≤ n → 0 < completions n (pair n) ∧
    ∀ a b : Cell, a ≠ b → completions n [a,b] ≤ completions n (pair n)

-- Supporting lemmas
theorem shape : pair 4 = [(1,2),(2,1)] ∧ pair 5 = [(1,2),(2,1)] := by decide
theorem separated (n : ℕ) (h : 4 ≤ n) : (pair n).Nodup := by
  simp [pair]
  omega
theorem four : completions 4 (pair 4) = 1 := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem five : completions 5 (pair 5) = 8 := by decide +kernel
theorem reverse (a b : Cell) (v : List Cell) : same [a,b] v = same [b,a] v := by
  have h : ([a,b] : List Cell).contains = ([b,a] : List Cell).contains := by
    funext x
    simp [Bool.or_comm]
  unfold same
  rw [h]
  simp [Bool.and_comm]

end Minuses.Center
end
