import Mathlib

open scoped BigOperators

def ShannonBranchBound.IsStrictUpper {n : ℕ} (q : Matrix (Fin n) (Fin n) (ZMod 2)) : Prop :=
  ∀ i j, ¬ i < j → q i j = 0

noncomputable def ShannonBranchBound.stabAmp {n : ℕ}
    (q : Matrix (Fin n) (Fin n) (ZMod 2)) (c x : Fin n → ZMod 2) : ℂ :=
  ((Real.sqrt (2 ^ n))⁻¹ : ℂ) * (-1) ^ (Matrix.toQuadraticForm' q x).val *
    Complex.I ^ (∑ i, (c i).val * (x i).val)

noncomputable def ShannonBranchBound.overlapProb {n : ℕ}
    (q : Matrix (Fin n) (Fin n) (ZMod 2)) (c : Fin n → ZMod 2)
    (ψ : (Fin n → ZMod 2) → ℂ) (d : Fin n → ZMod 2) : ℝ :=
  Complex.normSq (∑ x, star (ShannonBranchBound.stabAmp (Matrix.diagonal d + q) c x) * ψ x)

noncomputable def ShannonBranchBound.absProb {n : ℕ}
    (ψ : (Fin n → ZMod 2) → ℂ) (d : Fin n → ZMod 2) : ℝ :=
  Complex.normSq (∑ x, star (ShannonBranchBound.stabAmp (Matrix.diagonal d) 0 x) * (‖ψ x‖ : ℂ))

noncomputable def ShannonBranchBound.shannonEntropy {n : ℕ}
    (p : (Fin n → ZMod 2) → ℝ) : ℝ :=
  ∑ d, Real.negMulLog (p d)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ ψ : (Fin n → ZMod 2) → ℂ, (∑ x, Complex.normSq (ψ x)) = 1 →
    ∀ (q : Matrix (Fin n) (Fin n) (ZMod 2)) (c : Fin n → ZMod 2),
      ShannonBranchBound.IsStrictUpper q →
      ShannonBranchBound.shannonEntropy (ShannonBranchBound.absProb ψ) ≤
        ShannonBranchBound.shannonEntropy (ShannonBranchBound.overlapProb q c ψ)
