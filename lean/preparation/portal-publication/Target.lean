import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.PosPart.Basic

/- Definitions follow TrureTuring's fixed-negativity result and supporting definitions at
   319003fd4fb142c40fd66dcc33ac1295944461b1 (Apache-2.0). -/

open scoped MatrixOrder ComplexOrder

abbrev GirardGour.TwoQubitMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

/-- Partial transpose on the second qubit in the computational basis. -/
def GirardGour.partialTranspose (A : GirardGour.TwoQubitMatrix) : GirardGour.TwoQubitMatrix :=
  fun (i, j) (k, l) => A (i, l) (k, j)

/-- The negativity in the normalization of Girard and Gour. -/
noncomputable def GirardGour.negativity (σ : GirardGour.TwoQubitMatrix) : ℝ :=
  2 * ((GirardGour.partialTranspose σ)⁻).trace.re

/-- The binegativity of Girard and Gour, Eq. (1). -/
noncomputable def GirardGour.binegativity (σ : GirardGour.TwoQubitMatrix) : ℝ :=
  let B := (GirardGour.partialTranspose σ)⁻
  B.trace.re + 2 * ((GirardGour.partialTranspose B)⁻).trace.re

/-- Girard and Gour, arXiv:1701.02724v3, Eq. (8), for every two-qubit state. -/
def wishpool_target_prop : Prop :=
  ∀ σ : GirardGour.TwoQubitMatrix, (σ.PosSemidef ∧ σ.trace = 1) →
    let ν := GirardGour.negativity σ
    let c := Real.sqrt (2 * ν * (ν + 1)) - ν
    ν / 2 * (1 + c / Real.sqrt ((1 - c) ^ 2 + c ^ 2)) ≤ GirardGour.binegativity σ
