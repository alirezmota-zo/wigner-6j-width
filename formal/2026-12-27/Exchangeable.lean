import WalkAverage

/-! On finite path space, exchangeability supplies all the prefix rotations. -/
set_option autoImplicit false
noncomputable section
namespace WidthWalk
open MeasureTheory Finset

variable {N : ℕ}

def stepAt (N : ℕ) (i : ℕ) (x : Fin N → ℝ) := if h : i < N then x ⟨i,h⟩ else 0

def Exchangeable (μ : Measure (Fin N → ℝ)) : Prop :=
  ∀ e : Equiv.Perm (Fin N), MeasurePreserving (fun x => x ∘ e) μ μ

def next (k : ℕ) (i : Fin N) : Fin N :=
  ⟨if i.val < k then (if i.val + 1 < N then i.val + 1 else 0)
    else if i.val = k then 0 else i.val, by split_ifs <;> omega⟩

theorem next_inj {k : ℕ} (h : k < N) : Function.Injective (next (N := N) k) := by
  intro i j he
  have hh := congrArg Fin.val he
  simp only [next] at hh
  apply Fin.ext
  split_ifs at hh <;> omega

theorem exchangeable_prefix {μ : Measure (Fin N → ℝ)} (he : Exchangeable μ) :
    CyclicPrefixes μ (stepAt N) N := by
  intro k hk
  let e : Equiv.Perm (Fin N) :=
    Equiv.ofBijective (next k) (Finite.injective_iff_bijective.mp (next_inj hk))
  refine ⟨fun x => x ∘ e, he e, ?_, ?_⟩
  · intro i hi x
    simp [stepAt, hi.trans hk, show i+1<N by omega, e, next, hi]
  · intro x
    simp [stepAt, hk, show 0<N by omega, e, next]

theorem exchangeable_max {μ : Measure (Fin N → ℝ)} (he : Exchangeable μ)
    (hi : ∀ i : Fin N, Integrable (fun x => x i) μ) :
    (∫ x, running (stepAt N) N x ∂μ) =
      ∑ k ∈ range N, (∫ x, max 0 (partialSum (stepAt N) (k+1) x) ∂μ) / ((k:ℝ)+1) := by
  apply spitzer_average _ _ (exchangeable_prefix he)
  · intro i h
    unfold stepAt
    simpa only [dite_eq_left h] using
      (measurable_pi_apply (X := fun _ : Fin N => ℝ) (⟨i,h⟩ : Fin N))
  · intro i h
    unfold stepAt
    simpa only [dite_eq_left h] using hi ⟨i,h⟩

#print axioms next_inj
#print axioms exchangeable_prefix
#print axioms exchangeable_max
end WidthWalk
