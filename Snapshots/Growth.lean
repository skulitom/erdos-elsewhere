import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-495 · A polynomial cast. -/

noncomputable section
namespace Snapshots.Growth

abbrev Track := ℤ × ℤ
abbrev Scene := List Track
def view (a b : ℤ) (s : Scene) := s.map fun p => b*p.1+a*p.2
def clean (s u : Scene) (t : ℤ) :=
  (view t 1 s).Nodup ∧ (view t 1 s).Perm (view t 1 u)
def pair (n : ℕ) (s u : Scene) :=
  s.length = n ∧ u.length = n ∧ (s.map Prod.snd).Nodup ∧
    (s.map Prod.snd).Perm (u.map Prod.snd) ∧ ∀ p ∈ s, p ∉ u
def movie (n k : ℕ) (s u : Scene) :=
  pair n s u ∧ ∀ t : ℕ, t < k → clean s u t

def polynomialCast : Prop :=
  ∃ C : ℕ, 0 < C ∧ ∀ k : ℕ, 2 ≤ k → ∃ n : ℕ, 1 ≤ n ∧ n ≤ k^C ∧
    ∃ s u, movie n k s u
def move (d j : ℤ) (p : Track) := (p.1-d*j,p.2+d)
def pos (p : Track) (t : ℤ) := p.1+t*p.2

-- Supporting lemmas
theorem offset (p : Track) (j d t : ℤ) :
    pos (move d j p) t = pos p t+d*(t-j) := by unfold pos move; ring
theorem newFrame (p : Track) (j d : ℤ) :
    pos (move d j p) j = pos p j := by simp [offset]
theorem oldFrame (p q : Track) (j d t : ℤ) (h : pos p t = pos q t) :
    pos (move d j p) t = pos (move d j q) t := by rw [offset,offset,h]
theorem reserve (a b d j t : ℤ) (h : b-a < d) (hd : 0 < d) (ht : j < t) :
    b < a+d*(t-j) := by
  have h' : 1 ≤ t-j := by omega
  nlinarith [mul_nonneg (le_of_lt hd) (sub_nonneg.mpr h')]

end Snapshots.Growth
end
