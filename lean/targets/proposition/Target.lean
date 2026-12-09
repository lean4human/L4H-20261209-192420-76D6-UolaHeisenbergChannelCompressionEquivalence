import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

/-- Finite POVMs have positive semidefinite effects summing to the identity. -/
def UolaSubspaces.IsPOVM {d : ℕ} {Ω : Type} [Fintype Ω]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, (M a).PosSemidef) ∧ ∑ a, M a = 1

/-- Joint measurability is the existence of a parent POVM as in Eq. (1). -/
def UolaSubspaces.FamilyJointlyMeasurable {d : ℕ} {X : Type} [Fintype X]
    {Ω : X → Type} [∀ x, Fintype (Ω x)]
    (M : (x : X) → Ω x → Matrix (Fin d) (Fin d) ℂ) : Prop := by
  classical
  exact ∃ G : ((x : X) → Ω x) → Matrix (Fin d) (Fin d) ℂ,
    UolaSubspaces.IsPOVM G ∧ ∀ x b, (∑ a with a x = b, G a) = M x b

/-- The tensor product of a linear map with the identity on k-by-k matrices. -/
noncomputable def UolaSubspaces.amplification {d n : ℕ} {R : Type} [CommSemiring R]
    (Φ : Matrix (Fin d) (Fin d) R →ₗ[R] Matrix (Fin n) (Fin n) R) (k : ℕ) :
    Matrix (Fin d × Fin k) (Fin d × Fin k) R →ₗ[R]
      Matrix (Fin n × Fin k) (Fin n × Fin k) R :=
  let sourceBasis := Matrix.stdBasis R (Fin d) (Fin d)
  let targetBasis := Matrix.stdBasis R (Fin n) (Fin n)
  let auxiliaryBasis := Matrix.stdBasis R (Fin k) (Fin k)
  let coefficients := LinearMap.toMatrix (Module.Basis.tensorProduct sourceBasis auxiliaryBasis)
    (Module.Basis.tensorProduct targetBasis auxiliaryBasis)
    (TensorProduct.map Φ (LinearMap.id : Matrix (Fin k) (Fin k) R →ₗ[R] Matrix (Fin k) (Fin k) R))
  let rows := Equiv.prodProdProdComm (Fin n) (Fin n) (Fin k) (Fin k)
  let columns := Equiv.prodProdProdComm (Fin d) (Fin d) (Fin k) (Fin k)
  Matrix.toLin (Matrix.stdBasis R (Fin d × Fin k) (Fin d × Fin k))
    (Matrix.stdBasis R (Fin n × Fin k) (Fin n × Fin k)) (Matrix.reindex rows columns coefficients)

/-- Complete positivity requires positivity at every finite amplification. -/
def UolaSubspaces.IsCompletelyPositive {d n : ℕ} {R : Type} [RCLike R]
    (Φ : Matrix (Fin d) (Fin d) R →ₗ[R] Matrix (Fin n) (Fin n) R) : Prop :=
  ∀ (k : ℕ) ⦃A : Matrix (Fin d × Fin k) (Fin d × Fin k) R⦄,
    A.PosSemidef → (UolaSubspaces.amplification Φ k A).PosSemidef

/-- Uola et al., arXiv:2010.04048v2, §III.A, strict-subset question. -/
def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ), 2 ≤ n → n < d →
    ∀ (X : Type) [Fintype X] (Ω : X → Type) [∀ x, Fintype (Ω x)]
      (M : (x : X) → Ω x → Matrix (Fin d) (Fin d) ℂ),
      (∀ x, UolaSubspaces.IsPOVM (M x)) →
      ((∀ V : Matrix (Fin d) (Fin n) ℂ, Vᴴ * V = 1 →
        UolaSubspaces.FamilyJointlyMeasurable (fun x b => Vᴴ * M x b * V)) ↔
       (∀ Φ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ,
        UolaSubspaces.IsCompletelyPositive Φ → Φ 1 = 1 →
        UolaSubspaces.FamilyJointlyMeasurable (fun x b => Φ (M x b))))
