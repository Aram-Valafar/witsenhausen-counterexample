import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z18D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526594824586⟩
def d1 : SN := ⟨false,221013273894⟩
def BA : BandData :=
    ⟨⟨true,3885503077742⟩, 130249923761,
    ![⟨⟨false,1096071268670⟩,⟨false,1096540175390⟩⟩,
      ⟨⟨true,62671653561⟩,⟨true,62506675666⟩⟩, ⟨⟨false,6387462281⟩,⟨false,6407412075⟩⟩,
      ⟨⟨true,530913186⟩,⟨true,528243644⟩⟩, ⟨⟨false,57350578⟩,⟨false,57663970⟩⟩,
      ⟨⟨true,5276213⟩,⟨true,5236253⟩⟩, ⟨⟨false,586876⟩,⟨false,591634⟩⟩,
      ⟨⟨true,56786⟩,⟨true,56088⟩⟩, ⟨⟨false,6368⟩,⟨false,6558⟩⟩, ⟨⟨true,702⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279936100⟩,⟨false,1099743368285⟩⟩,
      ⟨⟨true,62937415514⟩,⟨true,62771807971⟩⟩, ⟨⟨false,6416244117⟩,⟨false,6436285007⟩⟩,
      ⟨⟨true,533555133⟩,⟨true,530872051⟩⟩, ⟨⟨false,57645168⟩,⟨false,57960243⟩⟩,
      ⟨⟨true,5304622⟩,⟨true,5264440⟩⟩, ⟨⟨false,590100⟩,⟨false,594883⟩⟩,
      ⟨⟨true,57107⟩,⟨true,56405⟩⟩, ⟨⟨false,6405⟩,⟨false,6595⟩⟩, ⟨⟨true,706⟩,⟨true,569⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885503077742⟩, 133145357163,
    ![⟨⟨false,1094989370666⟩,⟨false,1095797062322⟩⟩,
      ⟨⟨true,84928038596⟩,⟨true,84729926747⟩⟩, ⟨⟨false,8202344684⟩,⟨false,8230610775⟩⟩,
      ⟨⟨true,793716999⟩,⟨true,789914300⟩⟩, ⟨⟨false,81788475⟩,⟨false,82276630⟩⟩,
      ⟨⟨true,8446657⟩,⟨true,8384516⟩⟩, ⟨⟨false,898187⟩,⟨false,905993⟩⟩,
      ⟨⟨true,96049⟩,⟨true,95019⟩⟩, ⟨⟨false,10369⟩,⟨false,10553⟩⟩,
      ⟨⟨true,1170⟩,⟨true,1088⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110406659⟩,⟨false,1099912995356⟩⟩,
      ⟨⟨true,85325454088⟩,⟨true,85126433362⟩⟩, ⟨⟨false,8243400753⟩,⟨false,8271813022⟩⟩,
      ⟨⟨true,797947271⟩,⟨true,794123522⟩⟩, ⟨⟨false,82239413⟩,⟨false,82730396⟩⟩,
      ⟨⟨true,8494752⟩,⟨true,8432239⟩⟩, ⟨⟨false,903408⟩,⟨false,911260⟩⟩,
      ⟨⟨true,96618⟩,⟨true,95582⟩⟩, ⟨⟨false,10431⟩,⟨false,10616⟩⟩,
      ⟨⟨true,1176⟩,⟨true,1095⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65389461994926⟩,⟨false,65504956287116⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z18D
