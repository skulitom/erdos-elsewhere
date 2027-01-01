import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-170 · Two readings outside the spectrum. -/

noncomputable section
namespace Strings.Samples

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

def evaluate (p : List ℤ) (z : ℤ) := p.foldr (fun c y => c+z*y) 0

def reading (w : Word) := (evaluate (coeff w) 3, evaluate (coeff w) 4)

def twoReadings : Prop :=
  ∀ u v : Word, binary u → binary v → u.length = v.length →
    reading u = reading v → coeff u = coeff v

-- Supporting lemmas
def a : Word := [0,0,0,0,1,1,1]
def b : Word := [0,1,0,0,1,1,0]

theorem oneMisses : reading a = (157,3941) ∧ reading b = (157,3881) := by decide +kernel

theorem distinct : coeff a ≠ coeff b := by decide +kernel

theorem grows (a b x : ℤ) (ha : 0 ≤ a) (hab : a < b) (hx : 3 ≤ x) :
    b < x*b-a := by nlinarith

theorem identify (a b : ℤ) (ha : 0 ≤ a) (hab : a < b) :
    3*b-a ≤ 3*b ∧ 3*b < 4*b-a := by omega

end Strings.Samples
end
