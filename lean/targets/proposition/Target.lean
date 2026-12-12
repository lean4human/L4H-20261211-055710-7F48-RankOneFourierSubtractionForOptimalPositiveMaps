import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) [NeZero n], 1 ≤ k → k < n → 2 ≤ Nat.gcd n k →
    let d := Nat.gcd n k
    let M := Matrix (Fin n) (Fin n) ℂ
    let diagonalPart : M →ₗ[ℂ] M :=
      Matrix.diagonalLinearMap (Fin n) ℂ ℂ ∘ₗ Matrix.diagLinearMap (Fin n) ℂ ℂ
    let shift : M := Matrix.of fun a b : Fin n => if a = b + 1 then 1 else 0
    let tau : M →ₗ[ℂ] M :=
      ((n : ℂ) - (k : ℂ)) • diagonalPart +
        (∑ i ∈ Finset.Icc 1 k, diagonalPart ∘ₗ
          (LinearMap.mulLeft ℂ (shift ^ i) ∘ₗ LinearMap.mulRight ℂ ((shift ^ i)ᴴ))) -
        LinearMap.id
    let fourier (r : Fin (d - 1)) (j : Fin n) : ℂ :=
      Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((r.val + 1 : ℕ) : ℂ) *
        (j.val : ℂ) / (d : ℂ)) / (Real.sqrt (n : ℝ) : ℂ)
    let hadamard (v : Fin n → ℂ) : M →ₗ[ℂ] M :=
      LinearMap.mulLeft ℂ (Matrix.diagonal v) ∘ₗ LinearMap.mulRight ℂ ((Matrix.diagonal v)ᴴ)
    let positive (f : M →ₗ[ℂ] M) : Prop :=
      ∀ X : M, X.PosSemidef → (f X).PosSemidef
    let blockMatrix (m : ℕ) := Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ
    let amplify (m : ℕ) (f : M →ₗ[ℂ] M) (X : blockMatrix m) : blockMatrix m :=
      Matrix.of fun a b : Fin m × Fin n =>
        f (Matrix.of fun i j : Fin n => X (a.1, i) (b.1, j)) a.2 b.2
    let completelyPositive (f : M →ₗ[ℂ] M) : Prop :=
      ∀ m : ℕ, 0 < m → ∀ X : blockMatrix m, X.PosSemidef → (amplify m f X).PosSemidef
    let optimal (f : M →ₗ[ℂ] M) : Prop :=
      positive f ∧ ∀ g : M →ₗ[ℂ] M, completelyPositive g → positive (f - g) → g = 0
    positive tau ∧ ¬ optimal tau ∧
      ∃ α : Fin (d - 1) → ℂ, (∑ r, ‖α r‖ ^ 2) = 1 ∧
        ∃ lambdaV : ℝ, 0 ≤ lambdaV ∧ lambdaV ≤ (n : ℝ) - (k : ℝ) ∧
          let v : Fin n → ℂ := fun j => ∑ r, α r * fourier r j
          let subtraction := (lambdaV : ℂ) • hadamard v
          completelyPositive subtraction ∧ optimal (tau - subtraction)
