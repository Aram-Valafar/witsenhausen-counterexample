import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z46D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929480834340⟩
def d1 : SN := ⟨false,211049677028⟩
def BA : BandData :=
    ⟨⟨true,3708749558637⟩, 129135747233,
    ![⟨⟨false,1096658550104⟩,⟨false,1097179821132⟩⟩,
      ⟨⟨true,34485172221⟩,⟨true,34302559971⟩⟩, ⟨⟨false,5165105516⟩,⟨false,5183229678⟩⟩,
      ⟨⟨true,277967360⟩,⟨true,275308806⟩⟩, ⟨⟨false,42759025⟩,⟨false,43040132⟩⟩,
      ⟨⟨true,2680219⟩,⟨true,2640136⟩⟩, ⟨⟨false,418071⟩,⟨false,422508⟩⟩,
      ⟨⟨true,28244⟩,⟨true,27564⟩⟩, ⟨⟨false,4400⟩,⟨false,4548⟩⟩, ⟨⟨true,356⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253522264⟩,⟨false,1099769793891⟩⟩,
      ⟨⟨true,34624150417⟩,⟨true,34440885390⟩⟩, ⟨⟨false,5186569260⟩,⟨false,5204770672⟩⟩,
      ⟨⟨true,279307995⟩,⟨true,276635328⟩⟩, ⟨⟨false,42968923⟩,⟨false,43251638⟩⟩,
      ⟨⟨true,2694329⟩,⟨true,2654005⟩⟩, ⟨⟨false,420298⟩,⟨false,424761⟩⟩,
      ⟨⟨true,28401⟩,⟨true,27715⟩⟩, ⟨⟨false,4424⟩,⟨false,4573⟩⟩, ⟨⟨true,359⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708749558637⟩, 130306206690,
    ![⟨⟨false,1095780375610⟩,⟨false,1096792575231⟩⟩,
      ⟨⟨true,63342493788⟩,⟨true,63129347013⟩⟩, ⟨⟨false,6422159433⟩,⟨false,6450226137⟩⟩,
      ⟨⟨true,537696199⟩,⟨true,533982430⟩⟩, ⟨⟨false,57732988⟩,⟨false,58198094⟩⟩,
      ⟨⟨true,5351430⟩,⟨true,5291453⟩⟩, ⟨⟨false,590627⟩,⟨false,598092⟩⟩,
      ⟨⟨true,57638⟩,⟨true,56644⟩⟩, ⟨⟨false,6428⟩,⟨false,6602⟩⟩, ⟨⟨true,680⟩,⟨true,604⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099006460132⟩,⟨false,1100017027624⟩⟩,
      ⟨⟨true,63611601455⟩,⟨true,63397410916⟩⟩, ⟨⟨false,6451139304⟩,⟨false,6479360575⟩⟩,
      ⟨⟨true,540375111⟩,⟨true,536639259⟩⟩, ⟨⟨false,58029534⟩,⟨false,58497534⟩⟩,
      ⟨⟨true,5380273⟩,⟨true,5319911⟩⟩, ⟨⟨false,593866⟩,⟨false,601381⟩⟩,
      ⟨⟨true,57964⟩,⟨true,56961⟩⟩, ⟨⟨false,6464⟩,⟨false,6639⟩⟩, ⟨⟨true,685⟩,⟨true,608⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11320192842024⟩,⟨false,11346552028395⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z46D
