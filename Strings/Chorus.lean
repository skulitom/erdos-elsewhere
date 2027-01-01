import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-169 · Three strings, one spectrum. -/

noncomputable section
namespace Strings.Chorus

abbrev Word := List ℕ

def binary (a : Word) : Prop := ∀ x ∈ a, x ≤ 1

def nextRow (x : ℕ) (a b : List ℤ) :=
  (List.zipWith (fun u v => u-(x : ℤ)*v) (0::b) (b++[0])).zipWith (· - ·) (a++[0,0])

def rows : Word → List ℤ × List ℤ
  | [] => ([],[1])
  | x :: xs =>
    let (a,b) := rows xs
    (b,nextRow x a b)

def coeff (w : Word) := (rows w).2

def largeChorus : Prop :=
  ∀ k : ℕ, ∃ n : ℕ, ∃ s : List Word, s.Nodup ∧ k ≤ s.length ∧
    (∀ w ∈ s, w.length = n ∧ binary w) ∧
    ∀ u ∈ s, ∀ v ∈ s, u ≠ v → u ≠ v.reverse ∧ coeff u = coeff v

-- Supporting lemmas
def a : Word := [0,0,1,0,0,1,1,0,1,0,0,1,1,0,1,0,1,1]
def b : Word := [0,0,1,0,1,0,0,1,1,0,1,0,0,1,1,0,1,1]
def c : Word := [0,0,1,1,0,1,0,0,1,0,1,1,0,1,0,0,1,1]

theorem legal : ∀ w ∈ [a,b,c], w.length = 18 ∧ binary w := by
  unfold binary; decide +kernel

theorem different : [a,b,c].Nodup ∧
    ∀ u ∈ [a,b,c], ∀ v ∈ [a,b,c], u ≠ v.reverse := by decide +kernel

set_option maxHeartbeats 1600000 in
theorem chorus : coeff a = coeff b ∧ coeff b = coeff c := by decide +kernel

theorem eight : coeff [0,0,0,1,1,0,1,1] = coeff [0,0,1,0,0,1,1,1] := by decide +kernel

end Strings.Chorus
end
