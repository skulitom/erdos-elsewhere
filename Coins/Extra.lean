import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-196 · One more set of disks. -/

noncomputable section
namespace Coins.Extra

abbrev Coin := ℝ × ℝ

def fits (w : ℝ) (s : List Coin) : Prop :=
  0 ≤ w ∧ (∀ p ∈ s, 0 < p.1 ∧ p.1^2 ≤ p.2 ∧ p.2 + p.1^2 ≤ w) ∧
    s.Pairwise (fun p q => p.2 + 2*p.1*q.1 ≤ q.2)

def copies (s : List ℝ) (k : ℕ) := (List.replicate k s).flatten

def possible (s : List ℝ) (k : ℕ) (w : ℝ) : Prop :=
  ∃ layout, fits w layout ∧ (layout.map Prod.fst).Perm (copies s k)

def best (s : List ℝ) (k : ℕ) (w : ℝ) : Prop :=
  possible s k w ∧ ∀ v, possible s k v → w ≤ v

def constantIncrement : Prop :=
  ∀ s : List ℝ, s ≠ [] → (∀ a ∈ s, 0 < a) →
    ∃ K : ℕ, ∃ c : ℝ, ∀ k ≥ K, ∃ w, best s k w ∧ best s (k+1) (w+c)

-- Supporting lemmas
def first : List Coin := [(2,4),(5,25),(7,95),(6,179)]
def second : List Coin := [(2,4),(6,36),(5,96),(7,166),(2,194),(5,236),(7,306),(6,390)]

theorem single : fits 215 first := by norm_num [fits,first,List.pairwise_cons]

set_option maxHeartbeats 1200000 in
theorem double : fits 426 second := by norm_num [fits,second,List.pairwise_cons]

theorem saving : (426:ℝ) < 2*215 := by norm_num

theorem unique {s : List ℝ} {k : ℕ} {a b : ℝ} (h : best s k a) (g : best s k b) :
    a = b := le_antisymm (h.2 b g.1) (g.2 a h.1)

end Coins.Extra
end
