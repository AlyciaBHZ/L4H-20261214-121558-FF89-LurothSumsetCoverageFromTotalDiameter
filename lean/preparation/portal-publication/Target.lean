import Mathlib

open scoped BigOperators

private noncomputable def lurothTerm (digits : ℕ → ℕ) (i : ℕ) : ℝ :=
  1 / ((digits i : ℝ) * (Finset.range i).prod (fun j =>
    (digits j : ℝ) * ((digits j : ℝ) - 1)))

private def memLurothAtLeast (k : ℕ) (x : ℝ) : Prop :=
  x ∈ Set.Ioc (0 : ℝ) 1 ∧
    ∃ digits : ℕ → ℕ, (∀ i, k ≤ digits i) ∧ HasSum (lurothTerm digits) x

/-- The diameter-only covering question following Theorem 2.3 of arXiv:2506.12513v2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → ∀ k : Fin n → ℕ, (∀ i, 2 ≤ k i) →
    1 < (∑ i : Fin n, ((k i : ℝ) - 1) /
      ((k i : ℝ) * ((k i : ℝ) - 1) - 1)) →
    ∀ r : ℝ, ∃ x : Fin n → ℝ, (∀ i, memLurothAtLeast (k i) (x i)) ∧
      ∃ m : ℤ, (∑ i : Fin n, x i) = r + (m : ℝ)
