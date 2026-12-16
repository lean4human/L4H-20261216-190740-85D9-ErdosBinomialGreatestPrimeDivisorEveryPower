import Mathlib

/-- The greatest prime factor, with value zero when there is no prime factor. -/
def erdos683GreatestPrimeFactor (m : ℕ) : ℕ :=
  m.primeFactors.sup id

def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c →
    Set.Finite {nk : ℕ × ℕ |
      0 < nk.2 ∧ nk.2 ≤ nk.1 / 2 ∧
      (erdos683GreatestPrimeFactor (nk.1.choose nk.2) : ℝ) ≤
        min ((nk.1 - nk.2 + 1 : ℕ) : ℝ) ((nk.2 : ℝ) ^ (1 + c))}
