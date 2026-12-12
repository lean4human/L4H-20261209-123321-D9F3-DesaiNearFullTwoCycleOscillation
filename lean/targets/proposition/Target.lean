import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Nat.Choose.Basic

open Filter
open scoped BigOperators Topology

/-- The hypergeometric probability that the two supports overlap in exactly `m` points. -/
noncomputable def desaiOverlapProbability (n k m : ℕ) : ℝ :=
  (Nat.choose k m : ℝ) * (Nat.choose (n - k) (k - m) : ℝ) / (Nat.choose n k : ℝ)

/-- The coefficient of `P₂(m)` in Desai's expression for the conditional count. -/
noncomputable def desaiParityCoefficient (k m : ℕ) : ℝ :=
  let x : ℝ := m
  let a : ℝ := (k - m : ℕ)
  x * (x - 1) + 2 * a * (a - 1) * (x - 1) / (x + 1) +
    2 * a * (x + (k : ℝ)) * (x - 1) / x

/-- The signed overlap expectation in Proposition 17.2, scaled by `n(n - 1)`. -/
noncomputable def desaiScaledOscillation (n k : ℕ) : ℝ :=
  ∑ m ∈ Finset.range (k + 1),
    if 2 ≤ m then
      desaiOverlapProbability n k m * (-1 : ℝ) ^ m *
        (desaiParityCoefficient k m / (((m : ℝ) - 1) * ((m : ℝ) + 2)))
    else 0

/-- The squared deficit divided by the size of the ground set. -/
noncomputable def desaiDeficitScale (n k : ℕ) : ℝ :=
  ((n - k : ℕ) : ℝ) ^ 2 / (n : ℝ)

/-- The near-full formulation of Desai's Question 17.4, with both limiting regimes. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ → ℕ,
    (∀ᶠ n in atTop, 2 ≤ k n ∧ k n ≤ n ∧ n ≤ 2 * k n) →
    (∀ lambda : ℝ, 0 ≤ lambda →
      Tendsto (fun n => desaiDeficitScale n (k n)) atTop (𝓝 lambda) →
      Tendsto (fun n => (-1 : ℝ) ^ n * desaiScaledOscillation n (k n))
        atTop (𝓝 (Real.exp (-2 * lambda)))) ∧
    (Tendsto (fun n => desaiDeficitScale n (k n)) atTop atTop →
      Tendsto (fun n => desaiScaledOscillation n (k n)) atTop (𝓝 0))
