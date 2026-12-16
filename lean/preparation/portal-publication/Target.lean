import Mathlib

open Classical in
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∀ X : Finset (EuclideanSpace ℝ (Fin 2)), X.card = n →
        (∀ x ∈ X, ∀ r : ℝ, 0 < r →
          (Metric.sphere x r ∩ (X : Set _)).ncard ≤ 2) →
        let distances := X.offDiag.image (fun pair => dist pair.1 pair.2)
        (1 + c) * (n : ℝ) / 2 ≤ (distances.card : ℝ)
