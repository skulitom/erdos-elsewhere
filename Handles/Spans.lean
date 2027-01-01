import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-265 · How far can the glue reach?. -/

noncomputable section
namespace Handles.Spans

abbrev Pairing := List ℕ
def mate (p : Pairing) (i : ℕ) := p[i]?.getD 0
def valid (n : ℕ) (p : Pairing) : Prop :=
  p.length = 2*n ∧ ∀ i < 2*n, mate p i < 2*n ∧ mate p i ≠ i ∧ mate p (mate p i) = i

-- One representative for each cycle of "go to the mate, then advance".
def leader (p : Pairing) (s : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k+1, i =>
    let j := (mate p i + 1)%p.length
    if j = s then true else if j < s then false else leader p s k j

def genus (p : Pairing) :=
  let v := ((List.range p.length).filter fun i => leader p i p.length i).length
  (p.length/2+1-v)/2

def spanAt (p : Pairing) (i : ℕ) :=
  let j := mate p i
  let d := (j-i)+(i-j)
  min d (p.length-d)

def total (p : Pairing) := ((List.range p.length).map (spanAt p)).sum / 2

def loss (n g : ℕ) :=
  let b := 2*g+1
  let a := n/b
  let r := n%b
  (b-r)*(a^2/2)+r*((a+1)^2/2)

def spanBudget : Prop :=
  ∀ n g : ℕ, 1 ≤ n → 2*g ≤ n →
    (∀ p, valid n p → genus p = g → total p + loss n g ≤ n^2) ∧
    ∃ p, valid n p ∧ genus p = g ∧ total p + loss n g = n^2

-- Supporting lemmas
def sample : Pairing := [6,5,8,7,9,1,0,3,2,4]
theorem handle : genus sample = 1 := by decide +kernel
theorem sumSpans : total sample = 21 := by decide +kernel
theorem penalty : loss 5 1 = 4 := by decide +kernel
theorem attains : total sample + loss 5 1 = 5^2 := by rw [sumSpans, penalty]; decide

end Handles.Spans
end
