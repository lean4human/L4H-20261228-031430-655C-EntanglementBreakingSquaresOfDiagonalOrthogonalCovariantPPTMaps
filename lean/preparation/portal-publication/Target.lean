import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.Complex.Basic

open scoped ComplexOrder

abbrev LocalMatrix (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

def outputChoi {d : ℕ} (Φ : LocalMatrix d →ₗ[ℂ] LocalMatrix d) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  fun a b => Φ (Matrix.single a.2 b.2 1) a.1 b.1

def isPPTEndomap {d : ℕ} (Φ : LocalMatrix d →ₗ[ℂ] LocalMatrix d) : Prop :=
  (outputChoi Φ).PosSemidef ∧
  (show Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ from
    fun a b => outputChoi Φ (a.1, b.2) (b.1, a.2)).PosSemidef

def diagonalSignCovariant {d : ℕ} (Φ : LocalMatrix d →ₗ[ℂ] LocalMatrix d) : Prop :=
  ∀ ε : Fin d → ℂ, (∀ i, ε i = 1 ∨ ε i = -1) →
    ∀ X : LocalMatrix d,
      Φ (Matrix.diagonal ε * X * Matrix.diagonal ε) =
        Matrix.diagonal ε * Φ X * Matrix.diagonal ε

def separableChoi {d : ℕ} (Φ : LocalMatrix d →ₗ[ℂ] LocalMatrix d) : Prop :=
  ∃ (r : ℕ) (A B : Fin r → LocalMatrix d),
    (∀ k, (A k).PosSemidef ∧ (B k).PosSemidef) ∧
    ∀ a b, outputChoi Φ a b = ∑ k, A k a.1 b.1 * B k a.2 b.2

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    ∀ Φ : LocalMatrix d →ₗ[ℂ] LocalMatrix d,
      isPPTEndomap Φ → diagonalSignCovariant Φ → separableChoi (Φ.comp Φ)
