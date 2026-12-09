import Mathlib

open scoped BigOperators Topology

/-- The radical of a positive integer is the product of its distinct prime divisors. -/
def zelinskyRadical (n : ℕ) : ℕ :=
  ∏ p ∈ n.primeFactors, p

/-- The set B in §3 of arXiv:2005.12115v5. -/
def zelinskyComponentSet : Set ℕ :=
  {n | 2 ≤ n ∧ ∀ p ∈ n.primeFactors,
    (p : ℝ) ^ (n.factorization p + 1) < 2 * zelinskyRadical n}

/-- Non-deficiency and deficiency of every positive proper divisor. -/
def zelinskyPrimitiveNonDeficient (n : ℕ) : Prop :=
  ¬ ((ArithmeticFunction.sigma 1 n : ℝ) < 2 * n) ∧
    ∀ d ∈ n.divisors, d < n → (ArithmeticFunction.sigma 1 d : ℝ) < 2 * d

/-- The inclusive counting function on positive integers. -/
noncomputable def zelinskyCount (S : Set ℕ) (X : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 X).filter (fun n => n ∈ S)).card

def zelinskyRelativeDensityZero (S : Set ℕ) : Prop :=
  Filter.Tendsto (fun X : ℕ =>
    (zelinskyCount (zelinskyComponentSet ∩ S) X : ℝ) / zelinskyCount S X)
    Filter.atTop (𝓝 0)

/-- Zelinsky's Conjecture 15, with its fixed nonempty finite prime-set quantifier. -/
def wishpool_target_prop : Prop :=
  ∀ M : Finset ℕ, M.Nonempty → (∀ p ∈ M, p.Prime) →
    zelinskyRelativeDensityZero
      {n | zelinskyPrimitiveNonDeficient n ∧ ∀ p ∈ M, ¬ p ∣ n}
