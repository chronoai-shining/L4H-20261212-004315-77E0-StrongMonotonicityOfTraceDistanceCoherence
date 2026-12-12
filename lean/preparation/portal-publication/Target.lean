import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  let diagonalState := fun (n : ℕ) (D : Matrix (Fin n) (Fin n) ℂ) =>
    D.PosSemidef ∧ D.trace = 1 ∧ ∀ i j : Fin n, i ≠ j → D i j = 0
  let coherence := fun (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) =>
    sInf {v : ℝ | ∃ D P N : Matrix (Fin n) (Fin n) ℂ,
      diagonalState n D ∧ P.PosSemidef ∧ N.PosSemidef ∧
      P - N = A - D ∧ v = (Matrix.trace (P + N)).re}
  ∀ (d m : ℕ) (outDim : Fin m → ℕ)
    (ρ : Matrix (Fin d) (Fin d) ℂ)
    (K : (k : Fin m) → Matrix (Fin (outDim k)) (Fin d) ℂ),
    0 < d →
    (∀ k : Fin m, 0 < outDim k) →
    ρ.PosSemidef →
    ρ.trace = 1 →
    (∀ (k : Fin m) (i : Fin d) (a b : Fin (outDim k)),
      a ≠ b → K k a i = 0 ∨ K k b i = 0) →
    (∑ k : Fin m, (K k).conjTranspose * K k) = (1 : Matrix (Fin d) (Fin d) ℂ) →
    let branch := fun k : Fin m => K k * ρ * (K k).conjTranspose
    let probability := fun k : Fin m => (Matrix.trace (branch k)).re
    (∑ k : Fin m, if 0 < probability k then
      probability k * coherence (outDim k) (((probability k : ℂ)⁻¹) • branch k)
      else 0) ≤ coherence d ρ
