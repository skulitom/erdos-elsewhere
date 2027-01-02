import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-537 · What fails at order four? -/

noncomputable section
namespace Minuses.Minors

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

def freq (n i k : ℕ) :=
  ((allPics n).filter fun p => p.1 == i && p.2.length == k).length

def det (a b c d e f g h i : ℤ) := a*e*i+b*f*g+c*d*h-c*e*g-b*d*i-a*f*h

def firstThree : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    let F := freq n
    (∀ i j u v : ℕ, i < j → 2*j < n → u < v →
      F i v * F j u ≤ F i u * F j v) ∧
    (∀ i j k u v w : ℕ, i < j → j < k → 2*k < n → u < v → v < w →
      0 ≤ det (F i u) (F i v) (F i w) (F j u) (F j v) (F j w) (F k u) (F k v) (F k w))

-- Supporting lemmas
theorem options : above [0,1,2] = [[0,1],[0,2],[1,2]] := by decide +kernel
theorem small : (allPics 3).length = 7 ∧ (allPics 4).length = 42 := by decide +kernel
theorem preference : freq 4 0 1 = 1 ∧ freq 4 1 1 = 7 := by decide +kernel
theorem failedOrderFour :
    328*det 1010 79 3 9088 1067 81 23641 3853 414 -
    26*det 8308 79 3 48571 1067 81 98577 3853 414 +
    det 8308 1010 3 48571 9088 81 98577 23641 414 = -923457975 := by decide +kernel

end Minuses.Minors
end
