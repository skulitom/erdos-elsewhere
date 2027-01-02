import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-539 · Which minus signs must stay? -/

noncomputable section
namespace Minuses.Erase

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

def safe (n : ℕ) (s : List Cell) :=
  (s.filter fun x => decide (0 < completions n (s.erase x))).length

def edgeCost : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ s : List Cell, s.Nodup → 0 < completions n s →
    let b := safe n s
    let t := s.length - b
    0 < t → 2 ≤ b ∧ 8*t ≤ (b-2)^2 + 4

-- Supporting lemmas
theorem both : safe 4 [(1,1),(2,2)] = 2 := by decide +kernel
theorem fewer (n : ℕ) (s : List Cell) : safe n s ≤ s.length := by
  apply List.length_filter_le
theorem forced (b t : ℕ) (p : 0 < t) (h : 2 ≤ b) (e : 8*t ≤ (b-2)^2+4) :
    4 ≤ b := by
  by_contra h'
  have q : b = 2 ∨ b = 3 := by omega
  rcases q with rfl|rfl <;> norm_num at e <;> omega
theorem sharp (r : ℕ) : (4*(r+1)-2)^2+4 = 8*(2*r^2+2*r+1) := by
  rw [show 4*(r+1)-2 = 4*r+2 by omega]
  ring

end Minuses.Erase
end
