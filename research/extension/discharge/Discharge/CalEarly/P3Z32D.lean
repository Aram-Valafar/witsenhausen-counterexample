import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z32D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553622223992⟩
def d1 : SN := ⟨false,233156146017⟩
def BA : BandData :=
    ⟨⟨true,4135028587840⟩, 133158594605,
    ![⟨⟨false,1095110512868⟩,⟨false,1095661850614⟩⟩,
      ⟨⟨true,85035560548⟩,⟨true,84876730445⟩⟩, ⟨⟨false,8219198849⟩,⟨false,8241497172⟩⟩,
      ⟨⟨true,795219229⟩,⟨true,792228978⟩⟩, ⟨⟨false,82056446⟩,⟨false,82434030⟩⟩,
      ⟨⟨true,8466084⟩,⟨true,8418429⟩⟩, ⟨⟨false,902145⟩,⟨false,908103⟩⟩,
      ⟨⟨true,96329⟩,⟨true,95481⟩⟩, ⟨⟨false,10398⟩,⟨false,10618⟩⟩,
      ⟨⟨true,1205⟩,⟨true,1059⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239003203⟩,⟨false,1099784319963⟩⟩,
      ⟨⟨true,85433828971⟩,⟨true,85274300120⟩⟩, ⟨⟨false,8260379526⟩,⟨false,8282788352⟩⟩,
      ⟨⟨true,799460272⟩,⟨true,796454202⟩⟩, ⟨⟨false,82509271⟩,⟨false,82888951⟩⟩,
      ⟨⟨true,8514316⟩,⟨true,8466388⟩⟩, ⟨⟨false,907393⟩,⟨false,913386⟩⟩,
      ⟨⟨true,96900⟩,⟨true,96048⟩⟩, ⟨⟨false,10462⟩,⟨false,10681⟩⟩,
      ⟨⟨true,1212⟩,⟨true,1066⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135028587840⟩, 133462359362,
    ![⟨⟨false,1093623028463⟩,⟨false,1095784818167⟩⟩,
      ⟨⟨true,97667873678⟩,⟨true,97295664388⟩⟩, ⟨⟨false,9565386004⟩,⟨false,9616916744⟩⟩,
      ⟨⟨true,971925890⟩,⟨true,965188224⟩⟩, ⟨⟨false,100387280⟩,⟨false,101241152⟩⟩,
      ⟨⟨true,10679804⟩,⟨true,10573271⟩⟩, ⟨⟨false,1132249⟩,⟨false,1145431⟩⟩,
      ⟨⟨true,123762⟩,⟨true,122099⟩⟩, ⟨⟨false,13295⟩,⟨false,13547⟩⟩,
      ⟨⟨true,1510⟩,⟨true,1428⟩⟩, ⟨⟨false,139⟩,⟨false,201⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098433626187⟩,⟨false,1100590687315⟩⟩,
      ⟨⟨true,98154407106⟩,⟨true,97780346072⟩⟩, ⟨⟨false,9615799496⟩,⟨false,9667602240⟩⟩,
      ⟨⟨true,977273061⟩,⟨true,970498321⟩⟩, ⟨⟨false,100955951⟩,⟨false,101814673⟩⟩,
      ⟨⟨true,10741763⟩,⟨true,10634610⟩⟩, ⟨⟨false,1138939⟩,⟨false,1152199⟩⟩,
      ⟨⟨true,124504⟩,⟨true,122832⟩⟩, ⟨⟨false,13375⟩,⟨false,13630⟩⟩,
      ⟨⟨true,1519⟩,⟨true,1437⟩⟩, ⟨⟨false,140⟩,⟨false,202⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,587716787975394⟩,⟨false,589716861084119⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z32D
