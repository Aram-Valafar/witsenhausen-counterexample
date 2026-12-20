import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z17D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526590399181⟩
def d1 : SN := ⟨false,221006505628⟩
def BA : BandData :=
    ⟨⟨true,3885384085940⟩, 130248887829,
    ![⟨⟨false,1096071752215⟩,⟨false,1096540553786⟩⟩,
      ⟨⟨true,62657679158⟩,⟨true,62492733984⟩⟩, ⟨⟨false,6386606226⟩,⟨false,6406549639⟩⟩,
      ⟨⟨true,530773155⟩,⟨true,528104440⟩⟩, ⟨⟨false,57339931⟩,⟨false,57653204⟩⟩,
      ⟨⟨true,5274679⟩,⟨true,5234732⟩⟩, ⟨⟨false,586749⟩,⟨false,591505⟩⟩,
      ⟨⟨true,56769⟩,⟨true,56072⟩⟩, ⟨⟨false,6368⟩,⟨false,6558⟩⟩, ⟨⟨true,702⟩,⟨true,565⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279987810⟩,⟨false,1099743316553⟩⟩,
      ⟨⟨true,62923371008⟩,⟨true,62757796391⟩⟩, ⟨⟨false,6415382707⟩,⟨false,6435417184⟩⟩,
      ⟨⟨true,533414333⟩,⟨true,530732087⟩⟩, ⟨⟨false,57634459⟩,⟨false,57949415⟩⟩,
      ⟨⟨true,5303083⟩,⟨true,5262911⟩⟩, ⟨⟨false,589973⟩,⟨false,594752⟩⟩,
      ⟨⟨true,57088⟩,⟨true,56389⟩⟩, ⟨⟨false,6403⟩,⟨false,6593⟩⟩, ⟨⟨true,706⟩,⟨true,569⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885384085940⟩, 133143269766,
    ![⟨⟨false,1094990015051⟩,⟨false,1095797527378⟩⟩,
      ⟨⟨true,84917597892⟩,⟨true,84719380847⟩⟩, ⟨⟨false,8201231153⟩,⟨false,8229513404⟩⟩,
      ⟨⟨true,793568298⟩,⟨true,789763424⟩⟩, ⟨⟨false,81772174⟩,⟨false,82260603⟩⟩,
      ⟨⟨true,8444683⟩,⟨true,8382509⟩⟩, ⟨⟨false,897967⟩,⟨false,905775⟩⟩,
      ⟨⟨true,96022⟩,⟨true,94993⟩⟩, ⟨⟨false,10366⟩,⟨false,10549⟩⟩,
      ⟨⟨true,1169⟩,⟨true,1088⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110501790⟩,⟨false,1099912900155⟩⟩,
      ⟨⟨true,85314937798⟩,⟨true,85115812759⟩⟩, ⟨⟨false,8242279142⟩,⟨false,8270707513⟩⟩,
      ⟨⟨true,797797571⟩,⟨true,793971648⟩⟩, ⟨⟨false,82223004⟩,⟨false,82714259⟩⟩,
      ⟨⟨true,8492764⟩,⟨true,8430217⟩⟩, ⟨⟨false,903186⟩,⟨false,911042⟩⟩,
      ⟨⟨true,96591⟩,⟨true,95555⟩⟩, ⟨⟨false,10429⟩,⟨false,10613⟩⟩,
      ⟨⟨true,1176⟩,⟨true,1094⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65319386741838⟩,⟨false,65434744953778⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z17D
