-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Permutations.DesaiOscillationThreshold
import Mathlib.Tactic

open Filter
open scoped BigOperators Topology

private theorem desai_scaled_oscillation_eq (n k : ℕ) (hn : 2 ≤ n) :
    (n : ℝ) * ((n : ℝ) - 1) * DesaiOscillationThreshold.oscillation n k =
      desaiScaledOscillation n k := by
  change
    (n : ℝ) * ((n : ℝ) - 1) *
        ((∑ m ∈ Finset.range (k + 1),
          (if 2 ≤ m then
            let x : ℝ := m
            let a : ℝ := (k : ℝ) - m
            (-1 : ℝ) ^ m *
              ((x * (x - 1) + 2 * a * (a - 1) * (x - 1) / (x + 1) +
                2 * a * (x + (k : ℝ)) * (x - 1) / x) / ((x - 1) * (x + 2)))
          else 0) * desaiOverlapProbability n k m) /
          ((n : ℝ) * ((n : ℝ) - 1))) = desaiScaledOscillation n k
  have hnReal : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hDen : (n : ℝ) * ((n : ℝ) - 1) ≠ 0 :=
    mul_ne_zero (by linarith) (by linarith)
  rw [mul_div_cancel₀ _ hDen]
  unfold desaiScaledOscillation
  apply Finset.sum_congr rfl
  intro m hm
  have hmk : m ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
  by_cases hCutoff : 2 ≤ m
  · have hCast : ((k - m : ℕ) : ℝ) = (k : ℝ) - m := Nat.cast_sub hmk
    simp only [if_pos hCutoff, desaiParityCoefficient, hCast]
    ring
  · simp only [if_neg hCutoff, zero_mul]

theorem wishpool_solution : wishpool_target_prop := by
  intro k hRange
  constructor
  · intro lambda _ hScale
    have hSupport : ∀ᶠ n in atTop, k n ≤ n := hRange.mono fun _ hn => hn.2.1
    have hCritical := DesaiOscillationThreshold.critical_limit k hSupport
      (lam := lambda) hScale
    apply hCritical.congr'
    exact hRange.mono fun n hn =>
      congrArg (fun x : ℝ => (-1 : ℝ) ^ n * x)
        (desai_scaled_oscillation_eq n (k n) (hn.1.trans hn.2.1))
  · intro hScale
    have hMidpoint : ∀ᶠ n in atTop, n ≤ 2 * k n := hRange.mono fun _ hn => hn.2.2
    have hSupercritical := DesaiOscillationThreshold.supercritical_limit k hMidpoint hScale
    apply hSupercritical.congr'
    exact hRange.mono fun n hn =>
      desai_scaled_oscillation_eq n (k n) (hn.1.trans hn.2.1)
