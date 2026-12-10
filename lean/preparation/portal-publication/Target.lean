import Mathlib.Analysis.InnerProductSpace.Adjoint

open scoped BigOperators

noncomputable def ABGQuestion6.beta {H : Type} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H]
    (m : ℕ) (T : H →L[ℂ] H) : H →L[ℂ] H :=
  ∑ k ∈ Finset.range (m + 1),
    (((-1 : ℂ) ^ (m - k)) * (Nat.choose m k : ℂ)) •
      ((ContinuousLinearMap.adjoint T) ^ k * T ^ k)

noncomputable def ABGQuestion6.IsMPartialIsometry {H : Type} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H]
    (m : ℕ) (T : H →L[ℂ] H) : Prop :=
  1 ≤ m ∧ T * ABGQuestion6.beta m T = 0

noncomputable def ABGQuestion6.candidateInverse {H : Type} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H]
    (T : H →L[ℂ] H) : H →L[ℂ] H :=
  (2 : ℂ) • ContinuousLinearMap.adjoint T -
    (ContinuousLinearMap.adjoint T) ^ 2 * T

def ABGQuestion6.penroseIn {H : Type} [NormedAddCommGroup H] [NormedSpace ℂ H]
    (g : InnerProductSpace.Core ℂ H) (T S : H →L[ℂ] H) : Prop :=
  T * S * T = T ∧ S * T * S = S ∧
    (∀ x y : H, g.inner ((T * S) x) y = g.inner x ((T * S) y)) ∧
    (∀ x y : H, g.inner ((S * T) x) y = g.inner x ((S * T) y))

def wishpool_target_prop : Prop :=
  ∀ (H : Type) [_originalNorm : NormedAddCommGroup H]
    [_originalInner : InnerProductSpace ℂ H] [_originalComplete : CompleteSpace H],
    ∀ T : H →L[ℂ] H, ABGQuestion6.IsMPartialIsometry 2 T →
      ∃ g : InnerProductSpace.Core ℂ H, ABGQuestion6.penroseIn g T (ABGQuestion6.candidateInverse T)
