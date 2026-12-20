import Discharge.CalEarly.Band
import Discharge.CalEarly.Short

namespace Witsenhausen.Anchor.Discharge.CalEarly

open Set Cal CalLinksCore CalLinksKernel CalLinksDriver CalSheetNumeric.Short

/-- Every bin has the prescribed center and radius, including the bin at zero. -/
def Aligned (d : Bands) (neg : Bool) (r : ℕ) : ℕ → List Bin → Prop
    | _, [] => True
    | j, x :: xs =>
        Bin.Holds d x ∧ x.mid = ⟨neg,(2*j+1)*r⟩ ∧ x.radius = r ∧ Aligned d neg r (j+1) xs

theorem Aligned.atIndex {d : Bands} {neg : Bool} {r n : ℕ} {xs : List Bin}
        (h : Aligned d neg r n xs) {j : ℕ} (hj : j < xs.length) :
        Bin.Holds d xs[j] ∧ xs[j].mid = ⟨neg,(2*(n+j)+1)*r⟩ ∧ xs[j].radius = r := by
    induction xs generalizing j n with
    | nil => simp at hj
    | cons x xs ih =>
        obtain ⟨hx,hm,hr,t⟩ := h
        cases j with
        | zero => exact ⟨hx,hm,hr⟩
        | succ j =>
            rw [List.getElem_cons_succ,show n+j.succ = (n+1)+j by omega]
            exact ih t (Nat.lt_of_succ_lt_succ hj)

theorem Aligned.sound {d : Bands} {neg : Bool} {r : ℕ} {xs : List Bin}
        (h : Aligned d neg r 0 xs) {a b : ℝ → ℝ} {m : ℝ}
        (ha : d.a.Has a) (hb : d.b.Has b) (hm : d.ratio.Has m)
        (j : ℕ) (hj : j < (xs.map Bin.result).length) (u : ℝ)
        (hu : let step := (SN.pos (2*r)).toReal
              if neg then -(((j : ℝ) + 1)*step) ≤ u ∧ u ≤ -((j : ℝ)*step)
              else (j : ℝ)*step ≤ u ∧ u ≤ ((j : ℝ)+1)*step) :
        ((xs.map Bin.result).getD j default).Holds m a b u := by
    have hj' : j < xs.length := by simpa using hj
    obtain ⟨hx,mid,rad⟩ := h.atIndex hj'
    simp only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hj,
        List.getElem_map,Option.getD_some]
    apply hx ha hb hm
    rw [mid,rad,abs_le]
    cases neg <;> norm_num [SN.pos,SN.toReal,S] at hu ⊢ <;>
        constructor <;> linarith only [hu]

structure Limits where
    K : SN
    lowA : SN
    highA : SN
    lowB : SN
    highB : SN
    devA2 : SN
    devB2 : SN

def limits : Fin 4 → Limits :=
    ![⟨⟨false,16492674416⟩,⟨false,41231686042⟩,⟨false,43430709297⟩,
       ⟨true,1099511627⟩,⟨true,549755814⟩,⟨false,39582418⟩,⟨false,98956⟩⟩,
      ⟨⟨false,27047986043⟩,⟨false,71468255806⟩,⟨false,74766790688⟩,
       ⟨true,5497558138⟩,⟨true,3848290698⟩,⟨false,145410412⟩,⟨false,98956⟩⟩,
      ⟨⟨false,38153053483⟩,⟨false,104453604639⟩,⟨false,111050674405⟩,
       ⟨true,14953358137⟩,⟨true,9895604650⟩,⟨false,317758860⟩,⟨false,794397⟩⟩,
      ⟨⟨false,54425825574⟩,⟨false,126443837195⟩,⟨false,160528697655⟩,
       ⟨true,40681930227⟩,⟨true,7696581395⟩,⟨false,556627761⟩,⟨false,3969236⟩⟩]

theorem inward (p : Fin 4) :
        let l := limits p
        let b := RateBox.common p
        0 < tiltLimit p ∧ 0 ≤ b.K ∧ b.lowA ≤ b.highA ∧ b.lowB ≤ b.highB ∧
        0 ≤ b.devA ∧ 0 ≤ b.devB ∧ l.K.toReal ≤ b.K ∧
        b.lowA ≤ l.lowA.toReal ∧ l.highA.toReal ≤ b.highA ∧
        b.lowB ≤ l.lowB.toReal ∧ l.highB.toReal ≤ b.highB ∧
        l.devA2.toReal ≤ b.devA^2 ∧ l.devB2.toReal ≤ b.devB^2 := by
    fin_cases p <;> norm_num [limits,RateBox.common,tiltLimit,units,Matrix.cons_val,SN.toReal,S]

def side (p : Fin 4) (neg : Bool) (r : ℕ) (xs : List Bin) : Bool :=
    let l := limits p
    checkSideOk neg (SN.pos (2*r)) l.K l.lowA l.highA l.lowB l.highB l.devA2 l.devB2
        (xs.map Bin.result)

def Target (p : Fin 4) (θ t : ℝ) : Prop :=
    let a := (Nine.atPhase θ).row false p.castSucc
    let b := (Nine.atPhase θ).row false p.succ
    let r := RateBox.common p
    let f := HA (a.m / b.m) 0.2 a.signal b.signal r.lowA t
    let g := HB (a.m / b.m) 0.2 a.signal b.signal r.lowB t
    a.a < a.b ∧ b.a < b.b ∧
    Cal.debit (a.m / b.m) 0.2 a.signal b.signal t ≤ r.K ∧
    avg f ∈ Icc r.lowA r.highA ∧ avg g ∈ Icc r.lowB r.highB ∧
    sd f ≤ r.devA ∧ sd g ≤ r.devB

def Block (p : Fin 4) (lo hi : SN) : Prop :=
    ∀ {θ t : ℝ}, lo.toReal ≤ 16 * θ / 3 → 16 * θ / 3 ≤ hi.toReal →
        |t| ≤ tiltLimit p → Target p θ t

theorem Block.join {p : Fin 4} {a b c : SN} (l : Block p a b) (r : Block p b c) :
        Block p a c := by
    intro θ t x y h
    rcases le_total (16 * θ / 3) b.toReal with m | m
    · exact l x m h
    exact r m y h

theorem block {p : Fin 4} {d : Bands} {d0 d1 lo mid hi : SN}
        {pos neg : List Bin} {rp rn : ℕ}
        (left : ∀ {θ : ℝ}, (Iv.mk lo mid).Has (16 * θ / 3) → Enclosed p d d0 d1 θ)
        (right : ∀ {θ : ℝ}, (Iv.mk mid hi).Has (16 * θ / 3) → Enclosed p d d0 d1 θ)
        (hp : Aligned d false rp 0 pos) (hn : Aligned d true rn 0 neg)
        (wp : 2*rp*pos.length*256 = (units p).toNat*S)
        (wn : 2*rn*neg.length*256 = (units p).toNat*S)
        (sp : side p false rp pos = true) (sn : side p true rn neg = true) :
        Block p lo hi := by
    intro θ t hlo hhi ht
    have bands : Enclosed p d d0 d1 θ := by
        rcases le_total (16 * θ / 3) mid.toReal with m | m
        · exact left ⟨hlo,m⟩
        exact right ⟨m,hhi⟩
    obtain ⟨a,b,hA,hB,ba,bb,m,h⟩ := bands
    obtain ⟨c,k,oa,ob,da,db,bk,la,ua,lb,ub,va,vb⟩ := inward p
    have width {r : ℕ} {xs : List Bin} (w : 2*r*xs.length*256 = (units p).toNat*S) :
            (SN.pos (2*r)).toReal = tiltLimit p / (xs.map Bin.result).length := by
        have e : 0 < units p := by fin_cases p <;> decide
        have l : 0 < xs.length := by
            have z : 0 < 2*r*xs.length*256 := w.symm ▸ Nat.mul_pos (by omega)
                (show 0 < S by decide)
            by_contra! n
            simp [Nat.eq_zero_of_le_zero n] at z
        rw [List.length_map,SN.toReal_pos,tiltLimit]
        have eq : (↑(2*r*xs.length*256) : ℝ) = ↑((units p).toNat*S) := by exact_mod_cast w
        push_cast at eq ⊢
        rw [show ((units p).toNat : ℝ) = (units p : ℝ) by
            exact_mod_cast Int.toNat_of_nonneg e.le] at eq
        have s := S_pos
        field_simp
        linarith only [eq]
    refine ⟨a,b,?_⟩
    let l := limits p
    refine pair_bounds_of_sides (rb_box := {RateBox.common p with cap := tiltLimit p})
        (δ := d0.toReal + d1.toReal * (16 * θ / 3))
        (binsP := pos.map Bin.result) (binsN := neg.map Bin.result)
        (stepP := SN.pos (2*rp)) (stepN := SN.pos (2*rn))
        (K := l.K) (lowA := l.lowA) (highA := l.highA) (lowB := l.lowB) (highB := l.highB)
        (devA2 := l.devA2) (devB2 := l.devB2) hA hB h c k oa ob da db bk la ua lb ub va vb
        (width wp) (width wn) ?_ ?_ sp sn ht
    · intro j hj u hu
      apply hp.sound ba bb m j hj u
      simpa only [width wp,Bool.false_eq_true,if_false] using hu
    intro j hj u hu
    apply hn.sound ba bb m j hj u
    simpa only [width wn,if_true] using hu

end Witsenhausen.Anchor.Discharge.CalEarly
