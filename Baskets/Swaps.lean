import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-162 · Can we trade our way there?. -/

noncomputable section
namespace Baskets.Swaps

abbrev Row := List ℕ

def ranking (m : ℕ) (p : Row) : Prop :=
  p.length = 3*m ∧ p.Nodup ∧ ∀ g ∈ p, g < 3*m

def equalSize (m : ℕ) (a : Row) : Prop :=
  a.length = 3*m ∧ (∀ x ∈ a, x < 3) ∧ ∀ i ∈ List.range 3, a.count i = m

def owners (a p : Row) := p.map fun g => a[g]?.getD 3

def accepts (a p : Row) (i : ℕ) : Prop :=
  ∀ k ∈ List.range (p.length+1), ∀ j ∈ List.range 3,
    ((owners a p).take k).count j ≤ ((owners a p).take k).count i + 1

def fair (m : ℕ) (p q r a : Row) : Prop :=
  equalSize m a ∧ accepts a p 0 ∧ accepts a q 1 ∧ accepts a r 2

def exchange (a : Row) (i j : ℕ) :=
  (a.set i (a[j]?.getD 3)).set j (a[i]?.getD 3)

def route (ok : Row → Prop) : ℕ → Row → Row → Prop
  | 0, a, b => a = b
  | d+1, a, b => a = b ∨ ∃ i < a.length, ∃ j < a.length,
      ok (exchange a i j) ∧ route ok d (exchange a i j) b

def shortTrades : Prop :=
  ∀ m : ℕ, ∀ p q r, ranking m p → ranking m q → ranking m r →
    ∀ a b, fair m p q r a → fair m p q r b → route (fair m p q r) (2*m) a b

-- Supporting lemmas
def p : Row := List.range 6
def ok := fair 2 p p p
def a : Row := [0,1,2,0,1,2]
def b := exchange a 0 1
def c := exchange b 1 2
def d := exchange c 3 4
def e := exchange d 4 5

theorem tips : ok a ∧ e = [1,2,0,1,2,0] := by
  unfold ok fair equalSize accepts; decide +kernel

theorem steps : ok b ∧ ok c ∧ ok d ∧ ok e := by
  unfold ok fair equalSize accepts; decide +kernel

theorem path : route ok 4 a e := by
  exact Or.inr ⟨0,by decide,1,by decide,steps.1,
    Or.inr ⟨1,by decide,2,by decide,steps.2.1,
    Or.inr ⟨3,by decide,4,by decide,steps.2.2.1,
    Or.inr ⟨4,by decide,5,by decide,steps.2.2.2,rfl⟩⟩⟩⟩

theorem badTrade : ¬ok (exchange a 0 4) := by
  unfold ok fair equalSize accepts; decide +kernel

end Baskets.Swaps
end
