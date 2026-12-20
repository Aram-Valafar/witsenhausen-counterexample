import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z42D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553648839412⟩
def d1 : SN := ⟨false,233236707699⟩
def BA : BandData :=
    ⟨⟨true,4136076273898⟩, 133178746245,
    ![⟨⟨false,1095104997376⟩,⟨false,1095657045066⟩⟩,
      ⟨⟨true,85132878068⟩,⟨true,84973816103⟩⟩, ⟨⟨false,8229457142⟩,⟨false,8251805689⟩⟩,
      ⟨⟨true,796616006⟩,⟨true,793618182⟩⟩, ⟨⟨false,82206549⟩,⟨false,82585237⟩⟩,
      ⟨⟨true,8484719⟩,⟨true,8436916⟩⟩, ⟨⟨false,904179⟩,⟨false,910159⟩⟩,
      ⟨⟨true,96577⟩,⟨true,95728⟩⟩, ⟨⟨false,10426⟩,⟨false,10646⟩⟩,
      ⟨⟨true,1208⟩,⟨true,1062⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238654908⟩,⟨false,1099784668431⟩⟩,
      ⟨⟨true,85531846195⟩,⟨true,85372083705⟩⟩, ⟨⟨false,8270713241⟩,⟨false,8293172623⟩⟩,
      ⟨⟨true,800866386⟩,⟨true,797852692⟩⟩, ⟨⟨false,82660401⟩,⟨false,83041188⟩⟩,
      ⟨⟨true,8533074⟩,⟨true,8484997⟩⟩, ⟨⟨false,909442⟩,⟨false,915456⟩⟩,
      ⟨⟨true,97148⟩,⟨true,96297⟩⟩, ⟨⟨false,10490⟩,⟨false,10709⟩⟩,
      ⟨⟨true,1215⟩,⟨true,1070⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136076273898⟩, 132728473234,
    ![⟨⟨false,1093684239601⟩,⟨false,1095842063446⟩⟩,
      ⟨⟨true,97022186680⟩,⟨true,96653100579⟩⟩, ⟨⟨false,9447893031⟩,⟨false,9498675105⟩⟩,
      ⟨⟨true,954390623⟩,⟨true,947789422⟩⟩, ⟨⟨false,98029424⟩,⟨false,98861209⟩⟩,
      ⟨⟨true,10369907⟩,⟨true,10266711⟩⟩, ⟨⟨false,1093378⟩,⟨false,1106078⟩⟩,
      ⟨⟨true,118845⟩,⟨true,117250⟩⟩, ⟨⟨false,12696⟩,⟨false,12940⟩⟩,
      ⟨⟨true,1436⟩,⟨true,1354⟩⟩, ⟨⟨false,130⟩,⟨false,193⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098435564032⟩,⟨false,1100588745667⟩⟩,
      ⟨⟨true,97499936397⟩,⟨true,97129021783⟩⟩, ⟨⟨false,9497119988⟩,⟨false,9548168450⟩⟩,
      ⟨⟨true,959582560⟩,⟨true,952945301⟩⟩, ⟨⟨false,98578544⟩,⟨false,99415016⟩⟩,
      ⟨⟨true,10429403⟩,⟨true,10325612⟩⟩, ⟨⟨false,1099767⟩,⟨false,1112541⟩⟩,
      ⟨⟨true,119551⟩,⟨true,117946⟩⟩, ⟨⟨false,12772⟩,⟨false,13017⟩⟩,
      ⟨⟨true,1444⟩,⟨true,1363⟩⟩, ⟨⟨false,130⟩,⟨false,193⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,594996318968151⟩,⟨false,597021187147739⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z42D
