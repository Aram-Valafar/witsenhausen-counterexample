import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z90D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929390149697⟩
def d1 : SN := ⟨false,211200926497⟩
def BA : BandData :=
    ⟨⟨true,3711466367666⟩, 129100252396,
    ![⟨⟨false,1096821868448⟩,⟨false,1096999294035⟩⟩,
      ⟨⟨true,35031121248⟩,⟨true,34972048527⟩⟩, ⟨⟨false,5187659968⟩,⟨false,5194945293⟩⟩,
      ⟨⟨true,282234673⟩,⟨true,281147454⟩⟩, ⟨⟨false,43028504⟩,⟨false,43163485⟩⟩,
      ⟨⟨true,2719332⟩,⟨true,2699955⟩⟩, ⟨⟨false,421248⟩,⟨false,423715⟩⟩,
      ⟨⟨true,28629⟩,⟨true,28226⟩⟩, ⟨⟨false,4438⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423668161⟩,⟨false,1099599594428⟩⟩,
      ⟨⟨true,35172463057⟩,⟨true,35113076337⟩⟩, ⟨⟨false,5209239009⟩,⟨false,5216568049⟩⟩,
      ⟨⟨true,283596781⟩,⟨true,282502113⟩⟩, ⟨⟨false,43239813⟩,⟨false,43375780⟩⟩,
      ⟨⟨true,2733656⟩,⟨true,2714135⟩⟩, ⟨⟨false,423493⟩,⟨false,425977⟩⟩,
      ⟨⟨true,28789⟩,⟨true,28383⟩⟩, ⟨⟨false,4463⟩,⟨false,4585⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711466367666⟩, 130295193474,
    ![⟨⟨false,1095985502339⟩,⟨false,1096556859374⟩⟩,
      ⟨⟨true,63764087741⟩,⟨true,63667647391⟩⟩, ⟨⟨false,6459538277⟩,⟨false,6473247402⟩⟩,
      ⟨⟨true,541622349⟩,⟨true,539748146⟩⟩, ⟨⟨false,58218023⟩,⟨false,58468165⟩⟩,
      ⟨⟨true,5391383⟩,⟨true,5357961⟩⟩, ⟨⟨false,596683⟩,⟨false,601088⟩⟩,
      ⟨⟨true,58065⟩,⟨true,57443⟩⟩, ⟨⟨false,6505⟩,⟨false,6636⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224743127⟩,⟨false,1099798587298⟩⟩,
      ⟨⟨true,64035443313⟩,⟨true,63938323089⟩⟩, ⟨⟨false,6488735509⟩,⟨false,6502543249⟩⟩,
      ⟨⟨true,544323820⟩,⟨true,542435808⟩⟩, ⟨⟨false,58517358⟩,⟨false,58769361⟩⟩,
      ⟨⟨true,5420466⟩,⟨true,5386795⟩⟩, ⟨⟨false,599959⟩,⟨false,604399⟩⟩,
      ⟨⟨true,58393⟩,⟨true,57767⟩⟩, ⟨⟨false,6541⟩,⟨false,6672⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11692452925998⟩,⟨false,11701225034379⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z90D
