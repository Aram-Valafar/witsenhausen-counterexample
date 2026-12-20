import Discharge.ShapeCert.Reduction

/-! Finite domains for the scalar tests of the six passes. The bounds include the
unfolded fourth band and both choices at the third-band switch. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape

noncomputable section

abbrev Node := Tag × ℤ × ℤ

@[irreducible] def ticks : Finset ℤ := Finset.Icc (-262144) 262144

private theorem domain_bounds {g k e a b} (h : Domain g k e a b) :
        a ∈ Icc (-31.5 : ℝ) 31.5 ∧ b ∈ Icc (-31.5 : ℝ) 31.5 := by
    have fr : ∀ x ∈ firstRange g, x ∈ Icc (-5 : ℝ) 5 := by
        intro x hx
        unfold firstRange at hx
        split at hx <;> constructor <;> linarith only [hx.1, hx.2]
    have u := h.limits
    cases k <;> simp only [bounds] at u
    · obtain ⟨p, q⟩ := fr _ u.2.1
      obtain ⟨r, s⟩ := fr _ u.2.2.1
      exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    · obtain ⟨p, q⟩ := fr _ u.1
      exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith [u.2.1.1], by linarith [u.2.1.2]⟩⟩
    all_goals
        try split at u
        all_goals
            exact ⟨⟨by linarith only [u.1.1], by linarith only [u.1.2]⟩,
                ⟨by linarith only [u.2.1.1], by linarith only [u.2.1.2]⟩⟩

private theorem in_ticks {x : ℝ} {n : ℤ} (p : 0 < n) (q : n ≤ 128)
        (hx : x ∈ Icc (-31.5 : ℝ) 31.5) (i : Bool) : (Draw.grid n x).tick i ∈ ticks := by
    obtain ⟨l, r⟩ := abs_le.mp (Draw.near p x i)
    have h : (n : ℝ) ≤ 128 := by exact_mod_cast q
    rw [ticks, Finset.mem_Icc]
    constructor
    · have z : (-262144 : ℝ) ≤ (Draw.grid n x).tick i := by linarith only [r, hx.1, h]
      exact_mod_cast z
    · have z : ((Draw.grid n x).tick i : ℝ) ≤ 262144 := by linarith only [l, hx.2, h]
      exact_mod_cast z

theorem edge_ticks {g t a b} (ha : Tag.admits t g a b) (i j : Bool) :
        (t.X g a).tick i ∈ ticks ∧ (t.Y g b).tick j ∈ ticks := by
    have h : a ∈ Icc (-31.5 : ℝ) 31.5 ∧ b ∈ Icc (-31.5 : ℝ) 31.5 := by
        unfold Tag.admits at ha
        split at ha
        · obtain ⟨⟨p, q⟩, ⟨r, s⟩⟩ := domain_bounds ha
          exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
        exact domain_bounds ha
    obtain ⟨p, q, r, s⟩ := t.regular g
    exact ⟨in_ticks p q h.1 i, in_ticks r s h.2 j⟩

def Corner (g : Pass) (x : Node) (a b : ℝ) : Prop :=
    x.1.admits g a b ∧ (∃ i, (x.1.X g a).tick i = x.2.1) ∧
        ∃ j, (x.1.Y g b).tick j = x.2.2

def Contact (g : Pass) (x y : Node) (h : Grade) : Prop :=
    Neighbors g x.1 y.1 ∧ x.2.2 = y.2.1 ∧
    ∃ a b c, Corner g x a b ∧ Corner g y b c ∧ Grade.Both (mass a b) (mass b c) h.ratio

theorem contact_of_cut {g t u a b c h} (hn : Neighbors g t u) (ha : t.admits g a b)
        (hb : u.admits g b c) (hr : Grade.Both (mass a b) (mass b c) (Grade.ratio h))
        (i j k : Bool) :
        Contact g (t, (t.X g a).tick i, (t.Y g b).tick j)
            (u, (t.Y g b).tick j, (u.Y g c).tick k) h :=
    ⟨hn, rfl, a, b, c, ⟨ha, ⟨i, rfl⟩, ⟨j, rfl⟩⟩,
        ⟨hb, ⟨j, by dsimp only; rw [hn.same b]⟩, ⟨k, rfl⟩⟩, hr⟩

theorem nodes_finite (g : Pass) : {x : Node | ∃ a b, Corner g x a b}.Finite := by
    letI : Finite Layer := by
        let f : Layer → Fin 5
            | .central => 0
            | .first => 1
            | .second => 2
            | .third => 3
            | .fourth => 4
        exact Finite.of_injective f (by intro x y; cases x <;> cases y <;> decide +revert)
    letI : Finite Tag := Finite.of_injective (fun t : Tag => (t.layer, t.neg, t.last))
        (by rintro ⟨_, _, _⟩ ⟨_, _, _⟩; simp)
    apply (finite_univ.prod (ticks.finite_toSet.prod ticks.finite_toSet)).subset
    rintro ⟨t, i, j⟩ ⟨a, b, ha, ⟨p, hp⟩, ⟨q, hq⟩⟩
    exact ⟨mem_univ _, hp ▸ (edge_ticks ha p q).1, hq ▸ (edge_ticks ha p q).2⟩

/-- Number the bands in path order, contracting the absent central band on split passes. -/
def position (g : Pass) (t : Tag) : ℕ :=
    let i := match t.layer with
        | .central => 0
        | .first => 1
        | .second => 2
        | .third => 3
        | .fourth => 4
    if t.neg then 4 - i else 4 + i - (if single g then 1 else 0)

theorem position_step {g t u} (h : Neighbors g t u) :
        position g u = position g t + 1 ∧ position g u ≤ 8 := by
    cases h <;> cases g <;> first | contradiction | decide +revert

end
end Witsenhausen.Anchor.Discharge.ShapeCert
