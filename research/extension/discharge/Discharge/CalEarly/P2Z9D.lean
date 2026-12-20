import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z9D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526550298918⟩
def d1 : SN := ⟨false,220952344690⟩
def BA : BandData :=
    ⟨⟨true,3884432899445⟩, 130240620205,
    ![⟨⟨false,1096075616604⟩,⟨false,1096543578456⟩⟩,
      ⟨⟨true,62545808442⟩,⟨true,62381124717⟩⟩, ⟨⟨false,6379763875⟩,⟨false,6399656368⟩⟩,
      ⟨⟨true,529652914⟩,⟨true,526990822⟩⟩, ⟨⟨false,57254859⟩,⟨false,57567190⟩⟩,
      ⟨⟨true,5262420⟩,⟨true,5222583⟩⟩, ⟨⟨false,585731⟩,⟨false,590472⟩⟩,
      ⟨⟨true,56626⟩,⟨true,55931⟩⟩, ⟨⟨false,6354⟩,⟨false,6544⟩⟩, ⟨⟨true,701⟩,⟨true,564⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280400689⟩,⟨false,1099742903500⟩⟩,
      ⟨⟨true,62810939497⟩,⟨true,62645627939⟩⟩, ⟨⟨false,6408497608⟩,⟨false,6428480868⟩⟩,
      ⟨⟨true,532287955⟩,⟨true,529612368⟩⟩, ⟨⟨false,57548875⟩,⟨false,57862887⟩⟩,
      ⟨⟨true,5290750⟩,⟨true,5250693⟩⟩, ⟨⟨false,588948⟩,⟨false,593716⟩⟩,
      ⟨⟨true,56946⟩,⟨true,56247⟩⟩, ⟨⟨false,6391⟩,⟨false,6582⟩⟩, ⟨⟨true,705⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884432899445⟩, 133126593731,
    ![⟨⟨false,1094995166983⟩,⟨false,1095801247103⟩⟩,
      ⟨⟨true,84834015679⟩,⟨true,84634955747⟩⟩, ⟨⟨false,8192326515⟩,⟨false,8220738105⟩⟩,
      ⟨⟨true,792379068⟩,⟨true,788556795⟩⟩, ⟨⟨false,81641893⟩,⟨false,82132501⟩⟩,
      ⟨⟨true,8428899⟩,⟨true,8366456⟩⟩, ⟨⟨false,896199⟩,⟨false,904040⟩⟩,
      ⟨⟨true,95813⟩,⟨true,94779⟩⟩, ⟨⟨false,10342⟩,⟨false,10527⟩⟩,
      ⟨⟨true,1166⟩,⟨true,1085⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111261709⟩,⟨false,1099912139681⟩⟩,
      ⟨⟨true,85230751088⟩,⟨true,85030790214⟩⟩, ⟨⟨false,8233309900⟩,⟨false,8261867184⟩⟩,
      ⟨⟨true,796600344⟩,⟨true,792757041⟩⟩, ⟨⟨false,82091845⟩,⟨false,82585278⟩⟩,
      ⟨⟨true,8476874⟩,⟨true,8414060⟩⟩, ⟨⟨false,901407⟩,⟨false,909294⟩⟩,
      ⟨⟨true,96381⟩,⟨true,95341⟩⟩, ⟨⟨false,10404⟩,⟨false,10590⟩⟩,
      ⟨⟨true,1173⟩,⟨true,1091⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64761750873759⟩,⟨false,64876026935459⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z9D
