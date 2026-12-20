import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z33D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553625534380⟩
def d1 : SN := ⟨false,233164206087⟩
def BA : BandData :=
    ⟨⟨true,4135133293885⟩, 133160607359,
    ![⟨⟨false,1095109961506⟩,⟨false,1095661370239⟩⟩,
      ⟨⟨true,85045298477⟩,⟨true,84886445143⟩⟩, ⟨⟨false,8220224284⟩,⟨false,8242527637⟩⟩,
      ⟨⟨true,795358868⟩,⟨true,792367858⟩⟩, ⟨⟨false,82071443⟩,⟨false,82449139⟩⟩,
      ⟨⟨true,8467948⟩,⟨true,8420276⟩⟩, ⟨⟨false,902349⟩,⟨false,908309⟩⟩,
      ⟨⟨true,96354⟩,⟨true,95507⟩⟩, ⟨⟨false,10402⟩,⟨false,10621⟩⟩,
      ⟨⟨true,1205⟩,⟨true,1060⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238968370⟩,⟨false,1099784354813⟩⟩,
      ⟨⟨true,85443636843⟩,⟨true,85284084589⟩⟩, ⟨⟨false,8261412501⟩,⟨false,8283826388⟩⟩,
      ⟨⟨true,799600845⟩,⟨true,796594009⟩⟩, ⟨⟨false,82524375⟩,⟨false,82904162⟩⟩,
      ⟨⟨true,8516191⟩,⟨true,8468247⟩⟩, ⟨⟨false,907596⟩,⟨false,913592⟩⟩,
      ⟨⟨true,96925⟩,⟨true,96073⟩⟩, ⟨⟨false,10465⟩,⟨false,10684⟩⟩,
      ⟨⟨true,1212⟩,⟨true,1066⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135133293885⟩, 133388957861,
    ![⟨⟨false,1093629167019⟩,⟨false,1095790560836⟩⟩,
      ⟨⟨true,97603303776⟩,⟨true,97231406980⟩⟩, ⟨⟨false,9553601749⟩,⟨false,9605057356⟩⟩,
      ⟨⟨true,970162498⟩,⟨true,963438563⟩⟩, ⟨⟨false,100149554⟩,⟨false,101001197⟩⟩,
      ⟨⟨true,10648480⟩,⟨true,10542284⟩⟩, ⟨⟨false,1128310⟩,⟨false,1141443⟩⟩,
      ⟨⟨true,123262⟩,⟨true,121606⟩⟩, ⟨⟨false,13234⟩,⟨false,13485⟩⟩,
      ⟨⟨true,1502⟩,⟨true,1421⟩⟩, ⟨⟨false,138⟩,⟨false,200⟩⟩, ⟨⟨true,46⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098433819582⟩,⟨false,1100590493540⟩⟩,
      ⟨⟨true,98088953876⟩,⟨true,97715207665⟩⟩, ⟨⟨false,9603895608⟩,⟨false,9655622654⟩⟩,
      ⟨⟨true,975493976⟩,⟨true,968733072⟩⟩, ⟨⟨false,100716243⟩,⟨false,101572721⟩⟩,
      ⟨⟨true,10710189⟩,⟨true,10603375⟩⟩, ⟨⟨false,1134970⟩,⟨false,1148180⟩⟩,
      ⟨⟨true,124001⟩,⟨true,122335⟩⟩, ⟨⟨false,13314⟩,⟨false,13567⟩⟩,
      ⟨⟨true,1511⟩,⟨true,1430⟩⟩, ⟨⟨false,139⟩,⟨false,201⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,588440351947806⟩,⟨false,590442889779529⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z33D
