import Mathlib

open Finset

variable {α : Type} [DecidableEq α]

inductive DubinPeled.Atomic (d : ℕ) : Finset α → Finset (Finset α) → Prop where
  | leaf (V : Finset α) (size : V.card = d + 1) : DubinPeled.Atomic d V {V}
  | split {U V : Finset α} {F H : Finset (Finset α)}
      (left : DubinPeled.Atomic d U F) (right : DubinPeled.Atomic d V H)
      (overlap : (U ∩ V).card = d) : DubinPeled.Atomic d (U ∪ V) (F ∪ H)


noncomputable def coreCount (d k : ℕ) : ℕ :=
  ({F : Finset (Finset (Fin k)) | DubinPeled.Atomic d Finset.univ F ∧
    ∀ v : Fin k, 2 ≤ (F.filter (v ∈ ·)).card} : Set _).ncard

noncomputable def correction (d : ℕ) (u : ℝ) : ℝ :=
  ((d : ℝ)-1)*u/(1-u)*Real.log u - 2*Real.log (1-u)

noncomputable def etaBound (d : ℕ) (b : ℝ) : ℝ :=
  max (correction d b) (correction d (2*b))

noncomputable def entropyTerm (u : ℝ) :=
  -u*Real.log u - (1-u)*Real.log (1-u)

noncomputable def psiBound (d : ℕ) (x η u : ℝ) : ℝ :=
  -((d : ℝ)-1)*entropyTerm u - Real.log (Nat.factorial (d+1)) + u*(1+x+η) +
  (1-u)*(((d : ℝ)+1)*Real.log (d+1) - d + Real.log (Real.exp x - 1 - x) -
    ((d : ℝ)+1)*Real.log x)

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ a b x : ℝ, 0 < a → a < 1/2 → 0 < b → b < 1/2 → 0 < x →
    let ψ := psiBound d x (etaBound d b)
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ k ≥ N,
      (coreCount d k : ℝ) ≤ (k : ℝ)^(d*k) *
        Real.exp ((max (ψ a) (ψ (2*a)) + ε)*k)