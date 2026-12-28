import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Trace

open scoped ComplexOrder

abbrev QubitEffect := Matrix (Fin 2) (Fin 2) ℂ

def qubitMeasurement {m : ℕ} (M : Fin m → QubitEffect) : Prop :=
  (∀ a, (M a).PosSemidef) ∧ (∑ a, M a) = 1

noncomputable def noisyQubitEffect (r : ℝ) (E : QubitEffect) : QubitEffect :=
  r • E + ((1 - r) * E.trace.re / 2) • (1 : QubitEffect)

def simulatesAt {n m : ℕ} (r : ℝ) (G : Fin n → QubitEffect)
    (M : Fin m → QubitEffect) : Prop :=
  ∃ p : Fin n → Fin m → ℝ,
    (∀ j a, 0 ≤ p j a) ∧
    (∀ j, (∑ a, p j a) = 1) ∧
    ∀ a, noisyQubitEffect r (M a) = ∑ j, p j a • G j

def spinPair (M : Fin 2 → QubitEffect) : Prop :=
  qubitMeasurement M ∧ ∀ a, M a * M a = M a ∧ (M a).trace = 1

def spinBudget (r : ℝ) (n : ℕ) : Prop :=
  ∃ G : Fin n → QubitEffect, qubitMeasurement G ∧
    ∀ M : Fin 2 → QubitEffect, spinPair M → simulatesAt r G M

def measurementBudget (r : ℝ) (n : ℕ) : Prop :=
  ∃ G : Fin n → QubitEffect, qubitMeasurement G ∧
    ∀ m : ℕ, 0 < m → ∀ M : Fin m → QubitEffect,
      qubitMeasurement M → simulatesAt r G M

def wishpool_target_prop : Prop :=
  ∃ (r : ℝ) (n : ℕ), 0 ≤ r ∧ r ≤ 1 / 2 ∧ 0 < n ∧
    spinBudget r n ∧ ¬ measurementBudget r n
