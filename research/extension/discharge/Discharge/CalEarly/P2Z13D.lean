import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z13D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526571393039⟩
def d1 : SN := ⟨false,220979428445⟩
def BA : BandData :=
    ⟨⟨true,3884908326440⟩, 130244749621,
    ![⟨⟨false,1096073685238⟩,⟨false,1096542066676⟩⟩,
      ⟨⟨true,62601760572⟩,⟨true,62436946191⟩⟩, ⟨⟨false,6383183685⟩,⟨false,6403101629⟩⟩,
      ⟨⟨true,530213029⟩,⟨true,527547627⟩⟩, ⟨⟨false,57297374⟩,⟨false,57610176⟩⟩,
      ⟨⟨true,5268548⟩,⟨true,5228657⟩⟩, ⟨⟨false,586240⟩,⟨false,590989⟩⟩,
      ⟨⟨true,56698⟩,⟨true,55999⟩⟩, ⟨⟨false,6359⟩,⟨false,6551⟩⟩, ⟨⟨true,701⟩,⟨true,565⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280194395⟩,⟨false,1099743109881⟩⟩,
      ⟨⟨true,62867172022⟩,⟨true,62701729005⟩⟩, ⟨⟨false,6411938784⟩,⟨false,6431947638⟩⟩,
      ⟨⟨true,532851139⟩,⟨true,530172225⟩⟩, ⟨⟨false,57591646⟩,⟨false,57906129⟩⟩,
      ⟨⟨true,5296914⟩,⟨true,5256800⟩⟩, ⟨⟨false,589459⟩,⟨false,594234⟩⟩,
      ⟨⟨true,57017⟩,⟨true,56318⟩⟩, ⟨⟨false,6397⟩,⟨false,6588⟩⟩, ⟨⟨true,706⟩,⟨true,569⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884908326440⟩, 133134926606,
    ![⟨⟨false,1094992591649⟩,⟨false,1095799387365⟩⟩,
      ⟨⟨true,84875819371⟩,⟨true,84677181173⟩⟩, ⟨⟨false,8196778035⟩,⟨false,8225124938⟩⟩,
      ⟨⟨true,792973601⟩,⟨true,789160028⟩⟩, ⟨⟨false,81707008⟩,⟨false,82196526⟩⟩,
      ⟨⟨true,8436787⟩,⟨true,8374480⟩⟩, ⟨⟨false,897082⟩,⟨false,904907⟩⟩,
      ⟨⟨true,95918⟩,⟨true,94885⟩⟩, ⟨⟨false,10354⟩,⟨false,10538⟩⟩,
      ⟨⟨true,1167⟩,⟨true,1086⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110882031⟩,⟨false,1099912519636⟩⟩,
      ⟨⟨true,85272856985⟩,⟨true,85073314320⟩⟩, ⟨⟨false,8237793708⟩,⟨false,8266286521⟩⟩,
      ⟨⟨true,797198871⟩,⟨true,793364261⟩⟩, ⟨⟨false,82157397⟩,⟨false,82649742⟩⟩,
      ⟨⟨true,8484817⟩,⟨true,8422135⟩⟩, ⟨⟨false,902296⟩,⟨false,910168⟩⟩,
      ⟨⟨true,96487⟩,⟨true,95448⟩⟩, ⟨⟨false,10417⟩,⟨false,10601⟩⟩,
      ⟨⟨true,1175⟩,⟨true,1092⟩⟩, ⟨⟨false,98⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65039911072952⟩,⟨false,65154726803732⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z13D
