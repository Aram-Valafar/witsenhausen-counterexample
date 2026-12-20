import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z106D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553479556820⟩
def d1 : SN := ⟨false,233750196353⟩
def BA : BandData :=
    ⟨⟨true,4142814017653⟩, 133312256223,
    ![⟨⟨false,1095068206719⟩,⟨false,1095627564188⟩⟩,
      ⟨⟨true,85755889135⟩,⟨true,85588572973⟩⟩, ⟨⟨false,8294771279⟩,⟨false,8318530018⟩⟩,
      ⟨⟨true,805652784⟩,⟨true,802455210⟩⟩, ⟨⟨false,83163812⟩,⟨false,83569385⟩⟩,
      ⟨⟨true,8605999⟩,⟨true,8554734⟩⟩, ⟨⟨false,917180⟩,⟨false,923596⟩⟩,
      ⟨⟨true,98196⟩,⟨true,97295⟩⟩, ⟨⟨false,10604⟩,⟨false,10825⟩⟩,
      ⟨⟨true,1229⟩,⟨true,1085⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩],
    ![⟨⟨false,1099235298954⟩,⟨false,1099788026062⟩⟩,
      ⟨⟨true,86159334137⟩,⟨true,85991329917⟩⟩, ⟨⟨false,8336513239⟩,⟨false,8360385030⟩⟩,
      ⟨⟨true,809963421⟩,⟨true,806749404⟩⟩, ⟨⟨false,83624247⟩,⟨false,84032015⟩⟩,
      ⟨⟨true,8655160⟩,⟨true,8603608⟩⟩, ⟨⟨false,922531⟩,⟨false,928983⟩⟩,
      ⟨⟨true,98780⟩,⟨true,97874⟩⟩, ⟨⟨false,10668⟩,⟨false,10891⟩⟩,
      ⟨⟨true,1236⟩,⟨true,1093⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142814017653⟩, 128042535707,
    ![⟨⟨false,1094063106039⟩,⟨false,1096202644335⟩⟩,
      ⟨⟨true,92894971463⟩,⟨true,92537087466⟩⟩, ⟨⟨false,8713613212⟩,⟨false,8761183517⟩⟩,
      ⟨⟨true,847373730⟩,⟨true,841402260⟩⟩, ⟨⟨false,83916431⟩,⟨false,84642556⟩⟩,
      ⟨⟨true,8556579⟩,⟨true,8469622⟩⟩, ⟨⟨false,870128⟩,⟨false,880467⟩⟩,
      ⟨⟨true,91226⟩,⟨true,89958⟩⟩, ⟨⟨false,9391⟩,⟨false,9595⟩⟩, ⟨⟨true,1036⟩,⟨true,955⟩⟩,
      ⟨⟨false,81⟩,⟨false,147⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩],
    ![⟨⟨false,1098444774698⟩,⟨false,1100579517024⟩⟩,
      ⟨⟨true,93319057474⟩,⟨true,92959518836⟩⟩, ⟨⟨false,8755745992⟩,⟨false,8803549088⟩⟩,
      ⟨⟨true,851656810⟩,⟨true,845654923⟩⟩, ⟨⟨false,84353357⟩,⟨false,85083297⟩⟩,
      ⟨⟨true,8602234⟩,⟨true,8514808⟩⟩, ⟨⟨false,874856⟩,⟨false,885252⟩⟩,
      ⟨⟨true,91730⟩,⟨true,90454⟩⟩, ⟨⟨false,9444⟩,⟨false,9648⟩⟩, ⟨⟨true,1042⟩,⟨true,961⟩⟩,
      ⟨⟨false,81⟩,⟨false,148⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,643975511114989⟩,⟨false,646173158968369⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z106D
