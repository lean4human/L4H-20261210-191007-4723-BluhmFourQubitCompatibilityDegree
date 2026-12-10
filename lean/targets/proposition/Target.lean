import Mathlib

open scoped BigOperators ComplexOrder

abbrev FourQubitEffect := Matrix (Fin 2) (Fin 2) ℂ

abbrev FourQubitMeasurements := Fin 4 → Bool → FourQubitEffect

/-- A finite POVM on the complex qubit space. -/
def fourQubitIsPOVM {Ω : Type} [Fintype Ω] (M : Ω → FourQubitEffect) : Prop :=
  (∀ a, (M a).PosSemidef) ∧ ∑ a, M a = 1

/-- Compatibility means that all four POVMs are marginals of one parent POVM. -/
def fourQubitCompatible (E : FourQubitMeasurements) : Prop :=
  (∀ i, fourQubitIsPOVM (E i)) ∧
    ∃ J : (Fin 4 → Bool) → FourQubitEffect, fourQubitIsPOVM J ∧
      ∀ i b, E i b = ∑ ε with ε i = b, J ε

noncomputable def fourQubitNoisy (s : ℝ) (E : FourQubitMeasurements) : FourQubitMeasurements :=
  fun i b => s • E i b + (1 - s) • ((1 / 2 : ℂ) • (1 : FourQubitEffect))

noncomputable def fourQubitFeasible (E : FourQubitMeasurements) : Set ℝ :=
  {s | s ∈ Set.Icc 0 1 ∧ fourQubitCompatible (fourQubitNoisy s E)}

noncomputable def fourQubitCompatibilityDegree (E : FourQubitMeasurements) : ℝ :=
  sSup (fourQubitFeasible E)

def fourQubitPOVMTuples : Set FourQubitMeasurements :=
  {E | ∀ i, fourQubitIsPOVM (E i)}

noncomputable def fourQubitMinimumCompatibilityDegree : ℝ :=
  sInf (fourQubitCompatibilityDegree '' fourQubitPOVMTuples)

/-- Bluhm, Evert, Klep, Magron and Nechita, Conjecture 6.10. -/
def wishpool_target_prop : Prop :=
  fourQubitMinimumCompatibilityDegree = 2 / Real.sqrt 13
