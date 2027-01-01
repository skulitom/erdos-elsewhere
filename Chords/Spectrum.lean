import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-037 · Every length once. -/

noncomputable section
namespace Chords.Spectrum

abbrev Chord := ℕ × ℕ

def cross (a b : Chord) : Bool := decide
  ((a.1 < b.1 ∧ b.1 < a.2 ∧ a.2 < b.2) ∨
   (b.1 < a.1 ∧ a.1 < b.2 ∧ b.2 < a.2))

abbrev perfect (n : ℕ) (M : List Chord) : Prop :=
  M.length = n ∧ M.all (fun a => decide (a.1 < a.2 ∧ a.2 < 2*n)) = true ∧
    (M.flatMap fun a => [a.1, a.2]).Nodup

def span (n : ℕ) (a : Chord) := min (a.2-a.1) (2*n-(a.2-a.1))

abbrev fullSpectrum (n : ℕ) (M : List Chord) : Prop :=
  perfect n M ∧ (List.range n).all (fun i =>
    M.any (fun a => span n a == i+1)) = true

def incidences (M : List Chord) : ℕ :=
  (M.map fun a => (M.filter (cross a)).length).sum

def linearLoss : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 4 ≤ n → (n % 4 = 0 ∨ n % 4 = 1) →
    ∃ M : List Chord, fullSpectrum n M ∧ n*(n-1) ≤ 2 * incidences M + 4*C*n

-- Supporting lemmas
def high : List Chord := [(0,5), (2,6), (4,7), (1,3), (8,9)]
def low : List Chord := [(0,5), (2,6), (1,8), (7,9), (3,4)]

theorem high_legal : fullSpectrum 5 high := by decide +kernel

theorem low_legal : fullSpectrum 5 low := by decide +kernel

theorem crossing_gap : incidences high = 8 ∧ incidences low = 6 := by decide +kernel

theorem symmetric_cross (a b : Chord) : cross a b = cross b a := by
  simp [cross, or_comm]

end Chords.Spectrum
end
