import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z16D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526585843339⟩
def d1 : SN := ⟨false,220999736950⟩
def BA : BandData :=
    ⟨⟨true,3885265114905⟩, 130247852438,
    ![⟨⟨false,1096072235627⟩,⟨false,1096540932091⟩⟩,
      ⟨⟨true,62643702655⟩,⟨true,62478790209⟩⟩, ⟨⟨false,6385750338⟩,⟨false,6405687379⟩⟩,
      ⟨⟨true,530633123⟩,⟨true,527965239⟩⟩, ⟨⟨false,57329286⟩,⟨false,57642443⟩⟩,
      ⟨⟨true,5273148⟩,⟨true,5233216⟩⟩, ⟨⟨false,586622⟩,⟨false,591377⟩⟩,
      ⟨⟨true,56751⟩,⟨true,56054⟩⟩, ⟨⟨false,6365⟩,⟨false,6556⟩⟩, ⟨⟨true,702⟩,⟨true,565⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280039477⟩,⟨false,1099743264864⟩⟩,
      ⟨⟨true,62909324408⟩,⟨true,62743782717⟩⟩, ⟨⟨false,6414521473⟩,⟨false,6434549536⟩⟩,
      ⟨⟨true,533273535⟩,⟨true,530592119⟩⟩, ⟨⟨false,57623752⟩,⟨false,57938589⟩⟩,
      ⟨⟨true,5301540⟩,⟨true,5261384⟩⟩, ⟨⟨false,589843⟩,⟨false,594622⟩⟩,
      ⟨⟨true,57072⟩,⟨true,56370⟩⟩, ⟨⟨false,6402⟩,⟨false,6592⟩⟩, ⟨⟨true,705⟩,⟨true,569⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885265114905⟩, 133141182999,
    ![⟨⟨false,1094990659370⟩,⟨false,1095797992373⟩⟩,
      ⟨⟨true,84907155601⟩,⟨true,84708833357⟩⟩, ⟨⟨false,8200117729⟩,⟨false,8228416132⟩⟩,
      ⟨⟨true,793419608⟩,⟨true,789612561⟩⟩, ⟨⟨false,81755878⟩,⟨false,82244578⟩⟩,
      ⟨⟨true,8442709⟩,⟨true,8380501⟩⟩, ⟨⟨false,897746⟩,⟨false,905558⟩⟩,
      ⟨⟨true,95995⟩,⟨true,94965⟩⟩, ⟨⟨false,10363⟩,⟨false,10547⟩⟩,
      ⟨⟨true,1169⟩,⟨true,1087⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110596934⟩,⟨false,1099912804941⟩⟩,
      ⟨⟨true,85304419927⟩,⟨true,85105190572⟩⟩, ⟨⟨false,8241157635⟩,⟨false,8269602106⟩⟩,
      ⟨⟨true,797647879⟩,⟨true,793819786⟩⟩, ⟨⟨false,82206597⟩,⟨false,82698124⟩⟩,
      ⟨⟨true,8490777⟩,⟨true,8428196⟩⟩, ⟨⟨false,902963⟩,⟨false,910823⟩⟩,
      ⟨⟨true,96565⟩,⟨true,95528⟩⟩, ⟨⟨false,10425⟩,⟨false,10610⟩⟩,
      ⟨⟨true,1175⟩,⟨true,1094⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,46⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65249394124982⟩,⟨false,65364616457229⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z16D
