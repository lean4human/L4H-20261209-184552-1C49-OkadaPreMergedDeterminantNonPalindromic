import Mathlib

open Polynomial
open scoped BigOperators

/-- The Gaussian binomial polynomial, given by the q-Pascal recurrence. -/
noncomputable def OkadaPreMergedTarget.gauss : ℕ → ℕ → ℤ[X]
  | _, 0 => 1
  | 0, _ + 1 => 0
  | a + 1, b + 1 =>
      OkadaPreMergedTarget.gauss a (b + 1) + X ^ (a - b) * OkadaPreMergedTarget.gauss a b

/-- The pre-merged determinant with unit weights, unit base shifts and zero degree shift. -/
noncomputable def OkadaPreMergedTarget.preMerged {μ : ℕ} (a b : Fin μ → ℕ) : ℤ[X] :=
  (∏ i, OkadaPreMergedTarget.gauss (b i) (a i)) -
    ∏ i, OkadaPreMergedTarget.gauss (b i) (a (Fin.rev i))

/-- Palindromicity of the list of nonzero coefficients in increasing degree. -/
def OkadaPreMergedTarget.IsAlmostPalindromic (f : ℤ[X]) : Prop :=
  ((f.support.sort (· ≤ ·)).map f.coeff).Palindrome

/-- So Okada's Conjecture 9.63 in arXiv:2003.02112v2. -/
def wishpool_target_prop : Prop :=
  ∀ (μ : ℕ) (a b : Fin μ → ℕ),
    3 ≤ μ → StrictMono a → StrictMono b → (∀ i j, a i ≤ b j) →
      ¬ OkadaPreMergedTarget.IsAlmostPalindromic (OkadaPreMergedTarget.preMerged a b)
