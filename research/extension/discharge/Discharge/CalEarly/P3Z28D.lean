import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z28D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553607539137⟩
def d1 : SN := ⟨false,233123897102⟩
def BA : BandData :=
    ⟨⟨true,4134609902970⟩, 133150548955,
    ![⟨⟨false,1095112717660⟩,⟨false,1095663771715⟩⟩,
      ⟨⟨true,84996595160⟩,⟨true,84837858014⟩⟩, ⟨⟨false,8215097961⟩,⟨false,8237376171⟩⟩,
      ⟨⟨true,794660769⟩,⟨true,791673546⟩⟩, ⟨⟨false,81996480⟩,⟨false,82373622⟩⟩,
      ⟨⟨true,8458641⟩,⟨true,8411041⟩⟩, ⟨⟨false,901330⟩,⟨false,907281⟩⟩,
      ⟨⟨true,96230⟩,⟨true,95384⟩⟩, ⟨⟨false,10388⟩,⟨false,10608⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239142334⟩,⟨false,1099784180764⟩⟩,
      ⟨⟨true,85394583826⟩,⟨true,85235148638⟩⟩, ⟨⟨false,8256248509⟩,⟨false,8278637091⟩⟩,
      ⟨⟨true,798898081⟩,⟨true,795895062⟩⟩, ⟨⟨false,82448899⟩,⟨false,82828133⟩⟩,
      ⟨⟨true,8506821⟩,⟨true,8458953⟩⟩, ⟨⟨false,906574⟩,⟨false,912559⟩⟩,
      ⟨⟨true,96801⟩,⟨true,95951⟩⟩, ⟨⟨false,10451⟩,⟨false,10671⟩⟩,
      ⟨⟨true,1211⟩,⟨true,1064⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134609902970⟩, 133755993961,
    ![⟨⟨false,1093598435738⟩,⟨false,1095761806890⟩⟩,
      ⟨⟨true,97926155767⟩,⟨true,97552696163⟩⟩, ⟨⟨false,9612600707⟩,⟨false,9664432571⟩⟩,
      ⟨⟨true,979001459⟩,⟨true,972208664⟩⟩, ⟨⟨false,101342517⟩,⟨false,102205350⟩⟩,
      ⟨⟨true,10805852⟩,⟨true,10697960⟩⟩, ⟨⟨false,1148122⟩,⟨false,1161501⟩⟩,
      ⟨⟨true,125777⟩,⟨true,124087⟩⟩, ⟨⟨false,13541⟩,⟨false,13797⟩⟩,
      ⟨⟨true,1541⟩,⟨true,1458⟩⟩, ⟨⟨false,143⟩,⟨false,205⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098432853550⟩,⟨false,1100591461469⟩⟩,
      ⟨⟨true,98416233561⟩,⟨true,98040912870⟩⟩, ⟨⟨false,9663494920⟩,⟨false,9715601060⟩⟩,
      ⟨⟨true,984411770⟩,⟨true,977581489⟩⟩, ⟨⟨false,101919172⟩,⟨false,102786920⟩⟩,
      ⟨⟨true,10868821⟩,⟨true,10760299⟩⟩, ⟨⟨false,1154935⟩,⟨false,1168394⟩⟩,
      ⟨⟨true,126535⟩,⟨true,124835⟩⟩, ⟨⟨false,13624⟩,⟨false,13881⟩⟩,
      ⟨⟨true,1550⟩,⟨true,1468⟩⟩, ⟨⟨false,144⟩,⟨false,206⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,584832218573940⟩,⟨false,586822467748889⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z28D
