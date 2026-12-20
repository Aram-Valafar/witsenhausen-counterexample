import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z38D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553639922885⟩
def d1 : SN := ⟨false,233204493451⟩
def BA : BandData :=
    ⟨⟨true,4135657032771⟩, 133170679165,
    ![⟨⟨false,1095107204114⟩,⟨false,1095658967752⟩⟩,
      ⟨⟨true,85093967508⟩,⟨true,84934998188⟩⟩, ⟨⟨false,8225352783⟩,⟨false,8247681254⟩⟩,
      ⟨⟨true,796057190⟩,⟨true,793062391⟩⟩, ⟨⟨false,82146473⟩,⟨false,82524723⟩⟩,
      ⟨⟨true,8477259⟩,⟨true,8429517⟩⟩, ⟨⟨false,903366⟩,⟨false,909336⟩⟩,
      ⟨⟨true,96478⟩,⟨true,95629⟩⟩, ⟨⟨false,10415⟩,⟨false,10634⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1061⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238794255⟩,⟨false,1099784529014⟩⟩,
      ⟨⟨true,85492655698⟩,⟨true,85332986565⟩⟩, ⟨⟨false,8266578699⟩,⟨false,8289017870⟩⟩,
      ⟨⟨true,800303831⟩,⟨true,797293185⟩⟩, ⟨⟨false,82599916⟩,⟨false,82980260⟩⟩,
      ⟨⟨true,8525567⟩,⟨true,8477551⟩⟩, ⟨⟨false,908620⟩,⟨false,914627⟩⟩,
      ⟨⟨true,97049⟩,⟨true,96196⟩⟩, ⟨⟨false,10478⟩,⟨false,10698⟩⟩,
      ⟨⟨true,1214⟩,⟨true,1068⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135657032771⟩, 133021993288,
    ![⟨⟨false,1093659801529⟩,⟨false,1095819213789⟩⟩,
      ⟨⟨true,97280458209⟩,⟨true,96910123278⟩⟩, ⟨⟨false,9494796997⟩,⟨false,9545877829⟩⟩,
      ⟨⟨true,961378447⟩,⟨true,954722889⟩⟩, ⟨⟨false,98967404⟩,⟨false,99807970⟩⟩,
      ⟨⟨true,10492976⟩,⟨true,10388455⟩⟩, ⟨⟨false,1108789⟩,⟨false,1121679⟩⟩,
      ⟨⟨true,120791⟩,⟨true,119169⟩⟩, ⟨⟨false,12932⟩,⟨false,13180⟩⟩,
      ⟨⟨true,1465⟩,⟨true,1383⟩⟩, ⟨⟨false,133⟩,⟨false,196⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩],
    ![⟨⟨false,1098434787816⟩,⟨false,1100589523406⟩⟩,
      ⟨⟨true,97761708205⟩,⟨true,97389535489⟩⟩, ⟨⟨false,9544495963⟩,⟨false,9595845417⟩⟩,
      ⟨⟨true,966632031⟩,⟨true,959940013⟩⟩, ⟨⟨false,99524276⟩,⟨false,100369593⟩⟩,
      ⟨⟨true,10553447⟩,⟨true,10448321⟩⟩, ⟨⟨false,1115296⟩,⟨false,1128263⟩⟩,
      ⟨⟨true,121511⟩,⟨true,119880⟩⟩, ⟨⟨false,13010⟩,⟨false,13259⟩⟩,
      ⟨⟨true,1474⟩,⟨true,1392⟩⟩, ⟨⟨false,134⟩,⟨false,197⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,592072774170708⟩,⟨false,594087684314062⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z38D
