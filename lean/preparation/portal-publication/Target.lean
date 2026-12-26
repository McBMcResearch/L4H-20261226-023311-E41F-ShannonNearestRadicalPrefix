import Mathlib.Data.Nat.PrimeFin
import Mathlib.Data.Nat.Dist
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

def edgeRad (u v : ℕ) : ℕ := ∏ p ∈ (u * v).primeFactors, p

def radicalOption (a : ℕ → ℕ) (n x : ℕ) : Prop :=
  0 < x ∧ (∀ j : ℕ, 1 ≤ j → j < n → a j ≠ x) ∧
  1 < Nat.gcd x (a (n - 1)) ∧
  ∀ j : ℕ, 1 ≤ j → j + 1 < n → edgeRad x (a (n - 1)) ≠ edgeRad (a j) (a (j + 1))

def nearestRadicalPrefix (a : ℕ → ℕ) (N : ℕ) : Prop :=
  a 1 = 1 ∧ a 2 = 2 ∧
  ∀ n : ℕ, 3 ≤ n → n ≤ N →
    radicalOption a n (a n) ∧
    ∀ x : ℕ, radicalOption a n x →
      Nat.dist (a n) (a (n - 1)) < Nat.dist x (a (n - 1)) ∨
      (Nat.dist (a n) (a (n - 1)) = Nat.dist x (a (n - 1)) ∧ a n ≤ x)

def radicalTerms : List ℕ :=
  [1,2,6,10,8,14,12,22,20,26,24,34,32,38,36,46,44,42,40,35,25,15,21,27,
   33,30,39,45,51,57,60,58,56,52,62,64,74,72,82,80,76,78,84,86,88,94,92,
   90,93,96,87,81,69,66,68,70,65,55,75,95,85,100,102,104,106,108]

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, nearestRadicalPrefix a radicalTerms.length ∧
    ∀ i : Fin radicalTerms.length, a (i.val + 1) = radicalTerms.get i
