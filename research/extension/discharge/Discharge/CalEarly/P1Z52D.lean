import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z52D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929470846410⟩
def d1 : SN := ⟨false,211079758459⟩
def BA : BandData :=
    ⟨⟨true,3709287305220⟩, 129106384854,
    ![⟨⟨false,1096771932309⟩,⟨false,1097063029023⟩⟩,
      ⟨⟨true,34564718355⟩,⟨true,34464989191⟩⟩, ⟨⟨false,5172133749⟩,⟨false,5182962350⟩⟩,
      ⟨⟨true,278444094⟩,⟨true,276841746⟩⟩, ⟨⟨false,42846979⟩,⟨false,43029564⟩⟩,
      ⟨⟨true,2683079⟩,⟨true,2656930⟩⟩, ⟨⟨false,419166⟩,⟨false,422276⟩⟩,
      ⟨⟨true,28255⟩,⟨true,27760⟩⟩, ⟨⟨false,4414⟩,⟨false,4545⟩⟩, ⟨⟨true,356⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367434152⟩,⟨false,1099655840312⟩⟩,
      ⟨⟨true,34704086510⟩,⟨true,34603932456⟩⟩, ⟨⟨false,5193628296⟩,⟨false,5204511418⟩⟩,
      ⟨⟨true,279787412⟩,⟨true,278175446⟩⟩, ⟨⟨false,43057306⟩,⟨false,43241076⟩⟩,
      ⟨⟨true,2697207⟩,⟨true,2670888⟩⟩, ⟨⟨false,421399⟩,⟨false,424530⟩⟩,
      ⟨⟨true,28412⟩,⟨true,27913⟩⟩, ⟨⟨false,4437⟩,⟨false,4569⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709287305220⟩, 130281506461,
    ![⟨⟨false,1095926818021⟩,⟨false,1096639912986⟩⟩,
      ⟨⟨true,63398887528⟩,⟨true,63264230206⟩⟩, ⟨⟨false,6432978254⟩,⟨false,6451382449⟩⟩,
      ⟨⟨true,538040159⟩,⟨true,535564785⟩⟩, ⟨⟨false,57880159⟩,⟨false,58200375⟩⟩,
      ⟨⟨true,5353035⟩,⟨true,5310963⟩⟩, ⟨⟨false,592555⟩,⟨false,597952⟩⟩,
      ⟨⟨true,57635⟩,⟨true,56889⟩⟩, ⟨⟨false,6452⟩,⟨false,6599⟩⟩, ⟨⟨true,680⟩,⟨true,607⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154596477⟩,⟨false,1099868775048⟩⟩,
      ⟨⟨true,63668354698⟩,⟨true,63532900757⟩⟩, ⟨⟨false,6462014622⟩,⟨false,6480535406⟩⟩,
      ⟨⟨true,540721568⟩,⟨true,538229714⟩⟩, ⟨⟨false,58177505⟩,⟨false,58499911⟩⟩,
      ⟨⟨true,5381893⟩,⟨true,5339529⟩⟩, ⟨⟨false,595805⟩,⟨false,601244⟩⟩,
      ⟨⟨true,57959⟩,⟨true,57210⟩⟩, ⟨⟨false,6490⟩,⟨false,6636⟩⟩, ⟨⟨true,685⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11397395503618⟩,⟨false,11411903522280⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z52D
