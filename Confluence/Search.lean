import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-398 · How much is the freedom to change your mind worth?. -/

noncomputable section
namespace Confluence.Search

abbrev Cells := List ℕ
def nextTo (n i j : ℕ) : Bool :=
  let a := i/n
  let b := i%n
  let c := j/n
  let d := j%n
  (a == c && (b+1 == d || d+1 == b)) || (b == d && (a+1 == c || c+1 == a))
def miss (S : Cells) (v : ℕ) := S.filter (· != v)
def hit (n : ℕ) (S : Cells) (v : ℕ) :=
  S.filter fun w => w != v && !(nextTo n v w)
def ways (n : ℕ) : ℕ → Cells → ℕ
  | 0, _ => 1
  | _+1, [] => 1
  | k+1, x::xs => ways n k xs + ways n k (hit n xs x)
def count (n : ℕ) (S : Cells) := ways n S.length S
def best : List ℕ → ℕ
  | [] => 0
  | x::xs => xs.foldl min x
def adaptive (n : ℕ) : ℕ → Cells → ℕ
  | 0, _ => 0
  | _+1, [] => 0
  | k+1, S => count n S + best (S.map fun v =>
    adaptive n k (miss S v) + adaptive n k (hit n S v))
def board (n : ℕ) := List.range (n*n)
def fixedCost (n : ℕ) : ℕ → Cells → ℕ
  | 0, _ => 0
  | k+1, S => best (S.map fun v =>
    fixedCost n k (miss S v) +
    count n ((board n).filter fun u => !(S.contains u && nextTo n u v)))
def extensiveSaving : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n ≥ N,
    (adaptive n (n*n) (board n) : ℝ) + c * (n : ℝ)^2 * count n (board n) ≤
      fixedCost n (n*n) (board n)

-- Supporting lemmas
theorem states : count 2 (board 2) = 7 ∧ count 3 (board 3) = 63 := by decide +kernel
theorem corner : count 3 (miss (board 3) 0) = 42 ∧ count 3 (hit 3 (board 3) 0) = 21 := by
  decide +kernel
theorem twoAdaptive : adaptive 2 4 (board 2) = 21 := by decide +kernel
theorem twoFixed : fixedCost 2 4 (board 2) = 21 := by decide +kernel
theorem saving : (399 : ℚ)/63 - (63+240+95)/63 = 1/63 := by norm_num

end Confluence.Search
end
