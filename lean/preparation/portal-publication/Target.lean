import Mathlib

open Set
open scoped BigOperators TensorProduct Classical

def BunthCostCone.IsFiniteObservable {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (A : H →L[ℂ] H) : Prop :=
  IsSelfAdjoint A ∧ (spectrum ℝ A).Finite

noncomputable def BunthCostCone.specProj {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (A : H →L[ℂ] H) (x : ℝ) : H →L[ℂ] H :=
  cfc (fun t : ℝ => if t = x then (1 : ℝ) else 0) A

noncomputable def BunthCostCone.costElem {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (p : ℝ) (A : H →L[ℂ] H) :
    (H →L[ℂ] H) ⊗[ℂ] (H →L[ℂ] H) :=
  if h : (spectrum ℝ A).Finite then
    ∑ x ∈ h.toFinset, ∑ y ∈ h.toFinset,
      |x - y| ^ p • (BunthCostCone.specProj A x ⊗ₜ[ℂ] BunthCostCone.specProj A y)
  else 0

noncomputable def BunthCostCone.costCone {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (p : ℝ) : Set ((H →L[ℂ] H) ⊗[ℂ] (H →L[ℂ] H)) :=
  {C | ∃ L : List (H →L[ℂ] H), (∀ A ∈ L, BunthCostCone.IsFiniteObservable A) ∧
    C = (L.map (BunthCostCone.costElem p)).sum}

def wishpool_target_prop : Prop :=
  ∀ (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (p q : ℝ), 0 < p → p ≤ q → BunthCostCone.costCone (H := H) p ⊆ BunthCostCone.costCone q
