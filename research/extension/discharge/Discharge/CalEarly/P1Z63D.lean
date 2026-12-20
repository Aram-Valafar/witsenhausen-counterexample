import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z63D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929451993274⟩
def d1 : SN := ⟨false,211118681268⟩
def BA : BandData :=
    ⟨⟨true,3709985009984⟩, 129109714289,
    ![⟨⟨false,1096769384502⟩,⟨false,1097061166137⟩⟩,
      ⟨⟨true,34721555516⟩,⟨true,34621087222⟩⟩, ⟨⟨false,5176483132⟩,⟨false,5187408180⟩⟩,
      ⟨⟨true,279750569⟩,⟨true,278136608⟩⟩, ⟨⟨false,42896670⟩,⟨false,43080713⟩⟩,
      ⟨⟨true,2695896⟩,⟨true,2669577⟩⟩, ⟨⟨false,419717⟩,⟨false,422849⟩⟩,
      ⟨⟨true,28391⟩,⟨true,27893⟩⟩, ⟨⟨false,4419⟩,⟨false,4550⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367095530⟩,⟨false,1099656179023⟩⟩,
      ⟨⟨true,34861576043⟩,⟨true,34760681969⟩⟩, ⟨⟨false,5198002803⟩,⟨false,5208982677⟩⟩,
      ⟨⟨true,281100296⟩,⟨true,279476667⟩⟩, ⟨⟨false,43107276⟩,⟨false,43292510⟩⟩,
      ⟨⟨true,2710093⟩,⟨true,2683599⟩⟩, ⟨⟨false,421954⟩,⟨false,425104⟩⟩,
      ⟨⟨true,28548⟩,⟨true,28048⟩⟩, ⟨⟨false,4445⟩,⟨false,4577⟩⟩, ⟨⟨true,361⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709985009984⟩, 130291058897,
    ![⟨⟨false,1095921330770⟩,⟨false,1096637614875⟩⟩,
      ⟨⟨true,63522767832⟩,⟨true,63387558920⟩⟩, ⟨⟨false,6440701988⟩,⟨false,6459183360⟩⟩,
      ⟨⟨true,539292302⟩,⟨true,536806660⟩⟩, ⟨⟨false,57976513⟩,⟨false,58298078⟩⟩,
      ⟨⟨true,5366813⟩,⟨true,5324574⟩⟩, ⟨⟨false,593706⟩,⟨false,599127⟩⟩,
      ⟨⟨true,57792⟩,⟨true,57046⟩⟩, ⟨⟨false,6466⟩,⟨false,6613⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153000517⟩,⟨false,1099870372047⟩⟩,
      ⟨⟨true,63792861765⟩,⟨true,63656853166⟩⟩, ⟨⟨false,6469786764⟩,⟨false,6488385229⟩⟩,
      ⟨⟨true,541980613⟩,⟨true,539478421⟩⟩, ⟨⟨false,58274440⟩,⟨false,58598205⟩⟩,
      ⟨⟨true,5395753⟩,⟨true,5353216⟩⟩, ⟨⟨false,596966⟩,⟨false,602424⟩⟩,
      ⟨⟨true,58119⟩,⟨true,57366⟩⟩, ⟨⟨false,6504⟩,⟨false,6650⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11490293665222⟩,⟨false,11504946825773⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z63D
