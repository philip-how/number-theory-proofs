import Erdos393

namespace Erdos393

/-- The signature of OpenAI's published `abc.variants.lt_constant_mul`,
with the identical natural radical name spelled locally. The standalone
project does not import the upstream 4.34.1 build. -/
def PublishedABC393Statement : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ K : ℝ, ∀ a b c : ℕ, 0 < a → 0 < b → 0 < c →
      ({a,b,c} : Set ℕ).Pairwise Nat.Coprime → a+b=c →
      (c:ℝ) < K * (rad393 (a*b*c):ℝ)^(1+ε)

lemma pairwise_coprime_add393 {a b : ℕ} (hab : a.Coprime b) :
    ({a,b,a+b} : Set ℕ).Pairwise Nat.Coprime := by
  have hac : a.Coprime (a+b) := Nat.coprime_self_add_right.mpr hab
  have hbc : b.Coprime (a+b) := Nat.coprime_add_self_right.mpr hab.symm
  intro x hx y hy hne
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
    first | contradiction | exact hab | exact hab.symm | exact hac | exact hac.symm |
      exact hbc | exact hbc.symm

/-- Connect the exact upstream proposition to our ABC premise. -/
theorem classicalABC393_of_published_statement (h : PublishedABC393Statement) :
    ClassicalABC393 := by
  intro ε hε
  obtain ⟨K, hK⟩ := h ε hε
  have pos : 0 < K := by
    have ht := hK 1 1 2 (by decide) (by decide) (by decide)
      (pairwise_coprime_add393 (show Nat.Coprime 1 1 by decide)) (by decide)
    have hrad : 0 ≤ (rad393 (1*1*2):ℝ)^(1+ε) := Real.rpow_nonneg (by positivity) _
    by_contra! hn
    have hz := mul_nonpos_of_nonpos_of_nonneg hn hrad
    linarith
  refine ⟨K, pos, ?_⟩
  intro a b c ha hb hab hc
  exact (hK a b c ha hb (by omega) (hab ▸ pairwise_coprime_add393 hc) hab).le

theorem sharp_pointwise393_of_published_statement (h : PublishedABC393Statement) :
    Pointwise393Bound :=
  sharp_pointwise393_of_classicalABC (classicalABC393_of_published_statement h)

#print axioms sharp_pointwise393_of_published_statement
end Erdos393
