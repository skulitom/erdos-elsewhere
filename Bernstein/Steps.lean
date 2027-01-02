import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-576 · Five steps or six between jumps? -/

noncomputable section
namespace Bernstein.Steps

-- k! times the degree-k coefficient of (1-z)^i (1+z)^(n-i).
def pair (t : ℤ) (n : ℕ) : ℕ → ℤ × ℤ
  | 0 => (1,t)
  | k+1 =>
    let P := pair t n k
    (P.2,t*P.2-((k:ℤ)+1)*((n:ℤ)-k)*P.1)

def raw (k n i : ℕ) := (pair ((n:ℤ)-2*i) n k).1

def leftmost (k n : ℕ) :=
  (List.range (n/2+1)).foldl (fun j i =>
    if raw k n i < raw k n j then i else j) 0

def site (d : ℕ) := leftmost (2*d) (6*d)

def spacing : Prop :=
  ∀ d : ℕ, 34 ≤ d → site d ≤ site (d+1) ∧
    site (d+5) ≤ site d + 1 ∧ site d + 1 ≤ site (d+6)

-- Supporting lemmas
theorem initial : site 1 = 3 := by decide +kernel
theorem second : site 2 = 3 := by decide +kernel
theorem tied : raw 6 18 3 = raw 6 18 4 := by decide +kernel
theorem firstMove : site 4 = 4 := by decide +kernel
theorem early : site 7 = 5 := by decide +kernel
theorem bracket (x : ℝ) (hx : x^2 = 2) (h : 0 ≤ x) :
    1 < 6*(3-2*x) ∧ 5*(3-2*x) < 1 := by
  constructor <;> nlinarith

end Bernstein.Steps
end
