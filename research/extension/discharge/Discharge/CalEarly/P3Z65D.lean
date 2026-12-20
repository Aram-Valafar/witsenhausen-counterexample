import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z65D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553655461087⟩
def d1 : SN := ⟨false,233421666846⟩
def BA : BandData :=
    ⟨⟨true,4138491202392⟩, 133225900829,
    ![⟨⟨false,1095092030418⟩,⟨false,1095646227436⟩⟩,
      ⟨⟨true,85356844262⟩,⟨true,85195975484⟩⟩, ⟨⟨false,8252984527⟩,⟨false,8275652743⟩⟩,
      ⟨⟨true,799846542⟩,⟨true,796802986⟩⟩, ⟨⟨false,82551022⟩,⟨false,82935951⟩⟩,
      ⟨⟨true,8527939⟩,⟨true,8479328⟩⟩, ⟨⟨false,908854⟩,⟨false,914937⟩⟩,
      ⟨⟨true,97152⟩,⟨true,96291⟩⟩, ⟨⟨false,10490⟩,⟨false,10709⟩⟩,
      ⟨⟨true,1216⟩,⟨true,1071⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099237639265⟩,⟨false,1099785684580⟩⟩,
      ⟨⟨true,85757421139⟩,⟨true,85595852216⟩⟩, ⟨⟨false,8294414600⟩,⟨false,8317194424⟩⟩,
      ⟨⟨true,804118478⟩,⟨true,801058894⟩⟩, ⟨⟨false,83007231⟩,⟨false,83394286⟩⟩,
      ⟨⟨true,8576582⟩,⟨true,8527693⟩⟩, ⟨⟨false,914147⟩,⟨false,920266⟩⟩,
      ⟨⟨true,97728⟩,⟨true,96864⟩⟩, ⟨⟨false,10554⟩,⟨false,10773⟩⟩,
      ⟨⟨true,1222⟩,⟨true,1078⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4138491202392⟩, 131042409381,
    ![⟨⟨false,1093822866561⟩,⟨false,1095972924575⟩⟩,
      ⟨⟨true,95538021705⟩,⟨true,95174465521⟩⟩, ⟨⟨false,9180464790⟩,⟨false,9229825942⟩⟩,
      ⟨⟨true,914905062⟩,⟨true,908571052⟩⟩, ⟨⟨false,92765129⟩,⟨false,93552957⟩⟩,
      ⟨⟨true,9685143⟩,⟨true,9588642⟩⟩, ⟨⟨false,1008190⟩,⟨false,1019920⟩⟩,
      ⟨⟨true,108180⟩,⟨true,106719⟩⟩, ⟨⟨false,11406⟩,⟨false,11634⟩⟩,
      ⟨⟨true,1278⟩,⟨true,1197⟩⟩, ⟨⟨false,110⟩,⟨false,174⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩],
    ![⟨⟨false,1098439425570⟩,⟨false,1100584876573⟩⟩,
      ⟨⟨true,95995981185⟩,⟨true,95630655044⟩⟩, ⟨⟨false,9227044184⟩,⟨false,9276659202⟩⟩,
      ⟨⟨true,919753878⟩,⟨true,913385993⟩⟩, ⟨⟨false,93271424⟩,⟨false,94063596⟩⟩,
      ⟨⟨true,9739295⟩,⟨true,9642249⟩⟩, ⟨⟨false,1013932⟩,⟨false,1025728⟩⟩,
      ⟨⟨true,108806⟩,⟨true,107337⟩⟩, ⟨⟨false,11474⟩,⟨false,11702⟩⟩,
      ⟨⟨true,1285⟩,⟨true,1205⟩⟩, ⟨⟨false,111⟩,⟨false,175⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩,
      ⟨⟨true,20⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,30⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,612114640500179⟩,⟨false,614198875702655⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z65D
