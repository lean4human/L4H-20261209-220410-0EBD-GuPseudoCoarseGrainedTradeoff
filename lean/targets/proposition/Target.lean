import Mathlib

open scoped BigOperators

/-- The generator uses destination-row, source-column indices. -/
private noncomputable def guTradeoffGenerator {N : ℕ} (a : Fin N → Fin N → ℝ) :
    Matrix (Fin N) (Fin N) ℝ :=
  fun i j => if i = j then -(∑ k, if k = j then 0 else a k j) else a i j

/-- Relative entropy on a finite state space, using natural logarithms. -/
private noncomputable def guTradeoffKLDivergence {ι : Type*} [Fintype ι]
    (a b : ι → ℝ) : ℝ :=
  ∑ i, a i * Real.log (a i / b i)

/-- The first stationary mass of the endpoint-matched binary process. -/
private noncomputable def guTradeoffBinarySteadyState (x y k τ : ℝ) : ℝ :=
  x + (y - x) / (1 - Real.exp (-(k * τ)))

/-- Gu (arXiv:2304.08752v2, Eq. (13)), with strictly positive rates and endpoints
and an interior fitted binary steady state. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (a : Fin n → Fin n → ℝ) (u : Fin n → ℝ)
    (p : ℝ → Fin n → ℝ) (τ : ℝ) (ω : Finset (Fin n)),
    (∀ i j, i ≠ j → 0 < a i j) →
    (∀ i, 0 < u i) → (∑ i, u i) = 1 → (guTradeoffGenerator a).mulVec u = 0 →
    (∀ t, HasDerivAt p ((guTradeoffGenerator a).mulVec (p t)) t) → 0 < τ →
    (∀ i, 0 < p 0 i) → (∑ i, p 0 i) = 1 → (∀ i, 0 < p τ i) →
    ω.Nonempty → ωᶜ.Nonempty →
    let x := ∑ i ∈ ω, p 0 i
    let y := ∑ i ∈ ω, p τ i
    let k := -(guTradeoffGenerator a).trace
    let s := guTradeoffBinarySteadyState x y k τ
    0 < s → s < 1 →
    guTradeoffKLDivergence ![x, 1 - x] ![s, 1 - s] -
        guTradeoffKLDivergence ![y, 1 - y] ![s, 1 - s] ≤
      guTradeoffKLDivergence (p 0) u - guTradeoffKLDivergence (p τ) u
