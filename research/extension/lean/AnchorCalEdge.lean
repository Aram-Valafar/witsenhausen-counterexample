import AnchorCalCurve

/-! Each physical edge is stored in increasing input order. The rate
table, mass ratio and divided differences are always evaluated from the
nearer band to the farther one. The two orders differ on the negative side. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

structure RateBox where
    cap : ℝ
    K : ℝ
    lowA : ℝ
    highA : ℝ
    lowB : ℝ
    highB : ℝ
    devA : ℝ
    devB : ℝ

def RateBox.common : Fin 4 → RateBox := ![
    ⟨1/256,0.015,0.0375,0.0395,-0.001,-0.0005,0.006,0.0003⟩,
    ⟨1/64,0.0246,0.065,0.068,-0.005,-0.0035,0.0115,0.0003⟩,
    ⟨1/16,0.0347,0.095,0.101,-0.0136,-0.009,0.017,0.00085⟩,
    ⟨5/16,0.0495,0.115,0.146,-0.037,-0.007,0.0225,0.0019⟩]

def RateBox.fixed : Fin 5 → RateBox := Fin.lastCases
    ⟨3/8,0.063,0.13,0.192,-0.063,-0.004,0.026,0.0028⟩
    (fun i => { common i with cap := min (common i).cap (1/16) })

def RateBox.moving : Fin 5 → RateBox := Fin.lastCases
    ⟨1/16,0.054,0.15,0.173,-0.043,-0.026,0.0235,0.0019⟩
    (fun i => { common i with cap := 1/256 })

structure Link where
    rev : Bool
    last : Bool
    rates : RateBox
    L : Interval
    R : Interval

namespace Link

variable (J : Link)

def A := if J.rev then J.R else J.L
def B := if J.rev then J.L else J.R
def sign : ℝ := if J.rev then -1 else 1
def c := J.sign*0.2
def t := ratio J.A.P.m J.B.P.m J.A.m J.B.m
def M := J.A.P.m/J.B.P.m
def amount := J.B.P.m * delta J.A.P.m J.B.P.m J.A.m J.B.m
def fee := loss J.A.P.m J.B.P.m J.A.m J.B.m J.rates.K
def model := fit J.A.P.m J.B.P.m J.A.P.signal J.B.P.signal

def hA := HA J.M J.c J.A.P.signal J.B.P.signal (J.sign*J.rates.lowA) J.t
def hB := HB J.M J.c J.A.P.signal J.B.P.signal (J.sign*J.rates.lowB) J.t

structure Test : Prop where
    box : Oriented J.rev J.last J.A.m J.B.m
        (J.A.P.low+J.c*J.t) (J.A.P.high+J.c*J.t)
        (J.B.P.low+ -J.c*J.t) (J.B.P.high+ -J.c*J.t)
    ratio : |J.t| ≤ J.rates.cap
    debit : Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K
    avgA : J.sign*avg J.hA ∈ Icc J.rates.lowA J.rates.highA
    avgB : J.sign*avg J.hB ∈ Icc J.rates.lowB J.rates.highB
    sdA : sd J.hA ≤ J.rates.devA
    sdB : sd J.hB ≤ J.rates.devB

theorem info (p : J.L.P.Test) (q : J.R.P.Test) :
        J.A.P.Test ∧ J.B.P.Test := by
    unfold A B
    split <;> exact ⟨by assumption,by assumption⟩

theorem moderate (p : J.L.P.Test) (q : J.R.P.Test) : Moderate J.model :=
    (J.info p q).1.arc.fit_mod (J.info p q).2.arc (J.info p q).1.pos (J.info p q).2.pos

theorem small_fields (p : J.L.P.Test) (q : J.R.P.Test) (e : 0 < J.L.m) (f : 0 < J.R.m) :
        Small J.hA ∧ Small J.hB := by
    obtain ⟨h,k⟩ := J.info p q
    have v : 0 < J.A.m ∧ 0 < J.B.m := by
        unfold A B
        split <;> exact ⟨by assumption,by assumption⟩
    have m : 0 < J.M := div_pos h.pos k.pos
    have o : 0 < 1+J.t := (masses h.pos k.pos v.1 v.2).1
    have i := h.arc.shifted (J.c*J.t)
    have j := k.arc.shifted (-J.c*J.t)
    have d := i.fit_mod j m o
    have z := h.arc.fit_mod k.arc m zero_lt_one
    unfold hA hB HA HB
    rw [GA_zero,GB_zero]
    exact ⟨small_change (small_G i.small d) (small_G h.arc.small z) _ _ _,
        small_change (small_G j.small d) (small_G k.arc.small z) _ _ _⟩

def leftH := if J.rev then J.hB else J.hA
def rightH := if J.rev then J.hA else J.hB

def leftDev := if J.rev then J.rates.devB else J.rates.devA
def rightDev := if J.rev then J.rates.devA else J.rates.devB

theorem deviations (h : J.Test) : sd J.leftH ≤ J.leftDev ∧ sd J.rightH ≤ J.rightDev := by
    unfold leftH rightH leftDev rightDev
    split
    · exact ⟨h.sdB,h.sdA⟩
    exact ⟨h.sdA,h.sdB⟩

theorem small (p : J.L.P.Test) (q : J.R.P.Test) (e : 0 < J.L.m) (f : 0 < J.R.m) :
        Small J.leftH ∧ Small J.rightH := by
    have z := J.small_fields p q e f
    unfold leftH rightH
    split
    · exact z.symm
    exact z

variable {s : ℝ → ℝ} {l r u v : ℝ}

theorem lower (cells : Cells) (h : J.Test) (a : J.A.P.Test) (b : J.B.P.Test)
        (i : J.A.Live s l r) (j : J.B.Live s u v)
        (e : Oriented J.rev J.last J.A.m J.B.m l r u v) :
        incident J.A.m J.A.P.signal (J.A.signal s) J.model J.amount J.hA +
        incident J.B.m J.B.P.signal (J.B.signal s) J.model J.amount J.hB -
        J.fee ≤ i.pop.C j.pop := by
    have z := pair_debit cells a.arc b.arc i.arc j.arc a.pos b.pos i.pos j.pos J.c
        (J.sign*J.rates.lowA) (J.sign*J.rates.lowB) (show _ = J.t from rfl) h.box e
    have p : 0 < J.B.P.m / (J.A.m / J.A.P.m) := div_pos b.pos (div_pos i.pos a.pos)
    have k := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h.debit p.le)
        (sq_nonneg (delta J.A.P.m J.B.P.m J.A.m J.B.m))
    unfold incident model amount fee hA hB Interval.Live.pop
    unfold M at *
    unfold loss at *
    linarith only [z,k]

theorem pop_eq {I K : Interval} (i : I.Live s l r) (j : K.Live s l r)
        (e : I = K) : i.pop = j.pop := by
    subst K
    rfl

theorem charge (cells : Cells) (h : J.Test) (a : J.L.P.Test) (b : J.R.P.Test)
        (i : J.L.Live s l r) (j : J.R.Live s u v)
        (e : Range J.last J.L.m J.R.m l r u v) :
        incident J.L.m J.L.P.signal (J.L.signal s) J.model J.amount J.leftH +
        incident J.R.m J.R.P.signal (J.R.signal s) J.model J.amount J.rightH -
        J.fee ≤ i.pop.C j.pop := by
    unfold leftH rightH
    split
    next rev =>
        have x : J.A.Live s u v := by rwa [A,if_pos rev]
        have y : J.B.Live s l r := by rwa [B,if_pos rev]
        obtain ⟨p,q⟩ := J.info a b
        have t := J.lower cells h p q x y
            (by rwa [Oriented,A,B,if_pos rev,if_pos rev,if_pos rev])
        have u1 : J.A = J.R := if_pos rev
        have u2 : J.B = J.L := if_pos rev
        have p1 := pop_eq x j u1
        have p2 := pop_eq y i u2
        rw [p1,p2,u1,u2,Cloud.C,Cloud.merge_comm] at t
        rw [Cloud.C]
        linarith only [t]
    next rev =>
        have x : J.A.Live s l r := by rwa [A,if_neg rev]
        have y : J.B.Live s u v := by rwa [B,if_neg rev]
        obtain ⟨p,q⟩ := J.info a b
        have t := J.lower cells h p q x y
            (by rwa [Oriented,A,B,if_neg rev,if_neg rev,if_neg rev])
        have u1 : J.A = J.L := if_neg rev
        have u2 : J.B = J.R := if_neg rev
        have p1 := pop_eq x i u1
        have p2 := pop_eq y j u2
        rwa [p1,p2,u1,u2] at t

end Link

end Cal

end

end Witsenhausen.Anchor
