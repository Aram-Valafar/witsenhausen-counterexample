import AnchorStripPrice

/-! Payment for each side at the actual sixth jump, with the same
stiffness for the phase-root and the dyadic endpoint implications. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cal

variable {s g : ℝ → ℝ} {A : Cloud} {H l d θ a p k v : ℝ} {i : Index}

structure Receipt (θ H raw : ℝ) : Prop where
    bill : Cal.Receipt Terms.final center trialCap radius θ raw
    dyadic : center + raw + finalSide < trialCap → H ∈ Icc (660477/16384:ℝ) (662428/16384)

theorem Cell.receipt (c : Cell i v p k) (h : H ∈ Ico (left i) (right i)) {raw : ℝ}
        (w : (price i v).amount Terms.final θ ≤ raw) : Receipt θ H raw := by
    have z : 0 < Terms.final.stiffness := by norm_num [Terms.final]
    refine ⟨c.payment.receive z w,fun u => ?_⟩
    have b := (Price.least z (price i v) θ).trans w
    obtain ⟨x,y⟩ := c.retained (by linarith only [u,b])
    exact ⟨x.trans h.1,h.2.le.trans y⟩

theorem Cell.pay (c : Cell i v p k) (h : H ∈ Ico (left i) (right i))
        (e : survival H*v ≤ fringe s g H A + survival H*allowance d θ A.center)
        (u : |a-reference| ≤ 3e-9 + 1.27*|θ|) (m : 7.5e-11 ≤ A.mass) :
        Receipt θ H (sideCost Endpoint.final Terms.final θ H d a s g A) := by
    have n := c.support.value.1.le
    apply c.receipt h
    apply (offer_le h v θ).trans
    apply Quote.pay (by norm_num [Terms.final]) (by norm_num [Terms.final])
        (by change 7.5e-13 ≤ _; linarith only [m])
    have j := mul_le_mul_of_nonneg_right (survival_mono h.2.le) n
    have b : 0 ≤ allowance d θ A.center := by unfold allowance debit; positivity
    have r := mul_le_mul (survival_mono h.1) (change u d A.center) b (survival_pos _).le
    dsimp only [offer]
    unfold allowance at e
    linarith only [e,j,r]

theorem Cell.apply (c : Cell i v p k) (h : H ∈ Ico (left i) (right i))
        (j : Pair s g H l A) (z : Past.AtomCells) (m : Ratios) (b : Contractions)
        (u : |a-reference| ≤ 3e-9 + 1.27*|θ|) (w : 7.5e-11 ≤ A.mass)
        (r : A.mass/survival H ∈ Icc (30000:ℝ) 7000000)
        (e : discount d θ * ideal (left i) ≤ A.mass/survival H) :
        Receipt θ H (sideCost Endpoint.final Terms.final θ H d a s g A) := by
    refine c.pay h ?_ u w
    have x := ideal_bounds m (left_range i)
    have y := Ioo_subset_Icc_self c.support.value
    rcases le_or_gt j.distance 7.55 with f|f
    · exact j.near z x e y (c.support.short h m ⟨j.distance_ge,f⟩)
    rcases le_or_gt j.distance 10 with g|g
    · exact j.intermediate b x r e ⟨f.le,g⟩ y (c.support.intermediate h ⟨f.le,g⟩)
    exact j.distant y d θ (c.support.distant h g.le)

theorem Inputs.pay {Y : ℝ} (c : Inputs) (z : Past.AtomCells) (j : Pair s g H l A)
        (y : Y ∈ Ioo (31.93512:ℝ) 32.00906) (r : H ∈ Ioo (39.125:ℝ) 42.3125)
        (e : A.mass = Shape.mass Y H)
        (x : Y ≤ 31.972098 + (|d|+1.226*|θ|))
        (u : |a-reference| ≤ 3e-9 + 1.27*|θ|) :
        Receipt θ H (sideCost Endpoint.final Terms.final θ H d a s g A) := by
    obtain ⟨i,h⟩ := cover r
    obtain ⟨v,p,k,q⟩ := c.cells i
    have o : Y ≤ H := by linarith only [y.2,r.1]
    have b : A.mass/survival H = TerminalGrid.ratio Y H := by
        rw [e,Cal.mass_tail o,sub_div,div_self (survival_pos H).ne']
        rfl
    apply q.apply h j z c.mass c.binary u
    · exact (enough c.mass y.2.le r.1.le).trans_eq e.symm
    · rw [b]
      exact bounds c.mass ⟨by linarith only [y.1],by linarith only [y.2]⟩ (Ioo_subset_Icc_self r)
    rw [b]
    exact adjusted c.mass x o (left_range i).1 h.1

end StripPrice

end

end Witsenhausen.Anchor
