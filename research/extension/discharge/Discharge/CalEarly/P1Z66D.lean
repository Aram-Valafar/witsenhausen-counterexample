import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z66D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929445691157⟩
def d1 : SN := ⟨false,211129295363⟩
def BA : BandData :=
    ⟨⟨true,3710175644787⟩, 129110625131,
    ![⟨⟨false,1096768684013⟩,⟨false,1097060660048⟩⟩,
      ⟨⟨true,34764305761⟩,⟨true,34663635744⟩⟩, ⟨⟨false,5177672648⟩,⟨false,5188624043⟩⟩,
      ⟨⟨true,280106805⟩,⟨true,278489671⟩⟩, ⟨⟨false,42910262⟩,⟨false,43094704⟩⟩,
      ⟨⟨true,2699391⟩,⟨true,2673026⟩⟩, ⟨⟨false,419870⟩,⟨false,423006⟩⟩,
      ⟨⟨true,28429⟩,⟨true,27930⟩⟩, ⟨⟨false,4421⟩,⟨false,4552⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367000567⟩,⟨false,1099656274011⟩⟩,
      ⟨⟨true,34904504167⟩,⟨true,34803408132⟩⟩, ⟨⟨false,5199199194⟩,⟨false,5210205497⟩⟩,
      ⟨⟨true,281458280⟩,⟨true,279831467⟩⟩, ⟨⟨false,43120944⟩,⟨false,43306576⟩⟩,
      ⟨⟨true,2713609⟩,⟨true,2687069⟩⟩, ⟨⟨false,422106⟩,⟨false,425262⟩⟩,
      ⟨⟨true,28585⟩,⟨true,28085⟩⟩, ⟨⟨false,4447⟩,⟨false,4577⟩⟩, ⟨⟨true,361⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710175644787⟩, 130293671827,
    ![⟨⟨false,1095919832088⟩,⟨false,1096636987967⟩⟩,
      ⟨⟨true,63556524359⟩,⟨true,63421164761⟩⟩, ⟨⟨false,6442810765⟩,⟨false,6461313226⟩⟩,
      ⟨⟨true,539633811⟩,⟨true,537145360⟩⟩, ⟨⟨false,58002831⟩,⟨false,58324763⟩⟩,
      ⟨⟨true,5370574⟩,⟨true,5328285⟩⟩, ⟨⟨false,594020⟩,⟨false,599451⟩⟩,
      ⟨⟨true,57836⟩,⟨true,57090⟩⟩, ⟨⟨false,6470⟩,⟨false,6616⟩⟩, ⟨⟨true,683⟩,⟨true,610⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099152564252⟩,⟨false,1099870808597⟩⟩,
      ⟨⟨true,63826789231⟩,⟨true,63690629106⟩⟩, ⟨⟨false,6471908765⟩,⟨false,6490528453⟩⟩,
      ⟨⟨true,542324002⟩,⟨true,539818988⟩⟩, ⟨⟨false,58300916⟩,⟨false,58625050⟩⟩,
      ⟨⟨true,5399533⟩,⟨true,5356953⟩⟩, ⟨⟨false,597282⟩,⟨false,602748⟩⟩,
      ⟨⟨true,58163⟩,⟨true,57411⟩⟩, ⟨⟨false,6508⟩,⟨false,6654⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11515771694496⟩,⟨false,11530464733842⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z66D
