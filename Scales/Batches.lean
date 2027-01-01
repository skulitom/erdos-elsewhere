import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-111 · Close the lab twice. -/

noncomputable section
namespace Scales.Batches

abbrev Pair := ℕ × ℕ
abbrev Query := ℕ × ℕ
abbrev Plan := List Query

def possible (n : ℕ) (p : Pair) : Prop := p.1 < p.2 ∧ p.2 < n

def fits (n : ℕ) (q : Query) : Prop := q.1 < q.2 ∧ q.2 ≤ n

def hit (q : Query) (i : ℕ) : ℕ := if q.1 ≤ i ∧ i < q.2 then 1 else 0

def weigh (q : Query) (p : Pair) := hit q p.1 + hit q p.2

def report (t : Plan) (p : Pair) := t.map (fun q => weigh q p)

def valid (n : ℕ) (t : Plan) : Prop := ∀ q ∈ t, fits n q

def can (n t : ℕ) : ℕ → (Pair → Prop) → Prop
  | 0, S => ∀ p q, S p → S q → p = q
  | k+1, S => ∃ b, valid n b ∧ b.length ≤ t ∧
      ∀ r : List ℕ, can n t k (fun p => S p ∧ report b p = r)

def search (n t : ℕ) := can n t 3 (possible n)

def cubicCapacity : Prop :=
  ∃ C : ℕ, ∀ t : ℕ, 1 ≤ t →
    (∀ n, search n t → 2*n ≤ 3*t^3 + C*t^2) ∧
    ∃ n, search n t ∧ 3*t^3 ≤ 2*n + C*t^2

-- Supporting lemmas
theorem padding (n t k : ℕ) (S : Pair → Prop) (h : can n t k S) :
    can n t (k+1) S := by
  induction k generalizing S with
  | zero =>
    exact ⟨[], by simp [valid], by simp, fun _ x y hx hy => h x y hx.1 hy.1⟩
  | succ k ih =>
    obtain ⟨b,v,l,w⟩ := h
    exact ⟨b,v,l,fun r => ih _ (w r)⟩

theorem together (n : ℕ) (b : Plan) (S : Pair → Prop) (h : valid n b)
    (g : ∀ x y, S x → S y → report b x = report b y → x = y) :
    can n b.length 1 S := by
  exact ⟨b,h,le_rfl,fun _ x y hx hy => g x y hx.1 hy.1 (hx.2.trans hy.2.symm)⟩

theorem even_size (m : ℕ) : 2 * (3*m * (2*m)^2) = 3 * (2*m)^3 := by ring

theorem odd_loss (m : ℕ) :
    3 * (2*m+1)^3 ≤ 2 * (3*m * (2*m)^2) + 9 * (2*m+1)^2 := by
  nlinarith

end Scales.Batches
end
