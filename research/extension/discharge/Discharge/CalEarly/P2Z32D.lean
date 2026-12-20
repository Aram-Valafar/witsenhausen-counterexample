import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z32D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526643093236⟩
def d1 : SN := ⟨false,221107986155⟩
def BA : BandData :=
    ⟨⟨true,3887171141524⟩, 130264484201,
    ![⟨⟨false,1096064488613⟩,⟨false,1096534870666⟩⟩,
      ⟨⟨true,62867074481⟩,⟨true,62701638542⟩⟩, ⟨⟨false,6399465007⟩,⟨false,6419504095⟩⟩,
      ⟨⟨true,532873700⟩,⟨true,530192542⟩⟩, ⟨⟨false,57499932⟩,⟨false,57814971⟩⟩,
      ⟨⟨true,5297693⟩,⟨true,5257537⟩⟩, ⟨⟨false,588661⟩,⟨false,593443⟩⟩,
      ⟨⟨true,57034⟩,⟨true,56332⟩⟩, ⟨⟨false,6391⟩,⟨false,6580⟩⟩, ⟨⟨true,705⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279210592⟩,⟨false,1099744094099⟩⟩,
      ⟨⟨true,63133817873⟩,⟨true,62967749462⟩⟩, ⟨⟨false,6428321898⟩,⟨false,6448452603⟩⟩,
      ⟨⟨true,535526402⟩,⟨true,532831642⟩⟩, ⟨⟨false,57795420⟩,⟨false,58112154⟩⟩,
      ⟨⟨true,5326229⟩,⟨true,5285847⟩⟩, ⟨⟨false,591895⟩,⟨false,596707⟩⟩,
      ⟨⟨true,57355⟩,⟨true,56650⟩⟩, ⟨⟨false,6426⟩,⟨false,6618⟩⟩, ⟨⟨true,709⟩,⟨true,573⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3887171141524⟩, 133174646869,
    ![⟨⟨false,1094980341484⟩,⟨false,1095790548930⟩⟩,
      ⟨⟨true,85074042269⟩,⟨true,84877401959⟩⟩, ⟨⟨false,8217944754⟩,⟨false,8245984428⟩⟩,
      ⟨⟨true,795799860⟩,⟨true,792027662⟩⟩, ⟨⟨false,82017002⟩,⟨false,82501333⟩⟩,
      ⟨⟨true,8474341⟩,⟨true,8412670⟩⟩, ⟨⟨false,901290⟩,⟨false,909039⟩⟩,
      ⟨⟨true,96414⟩,⟨true,95394⟩⟩, ⟨⟨false,10412⟩,⟨false,10593⟩⟩,
      ⟨⟨true,1174⟩,⟨true,1093⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109072047⟩,⟨false,1099914330944⟩⟩,
      ⟨⟨true,85472516519⟩,⟨true,85274954957⟩⟩, ⟨⟨false,8259114142⟩,⟨false,8287300747⟩⟩,
      ⟨⟨true,800044153⟩,⟨true,796250874⟩⟩, ⟨⟨false,82469483⟩,⟨false,82956642⟩⟩,
      ⟨⟨true,8522620⟩,⟨true,8460579⟩⟩, ⟨⟨false,906532⟩,⟨false,914327⟩⟩,
      ⟨⟨true,96988⟩,⟨true,95959⟩⟩, ⟨⟨false,10474⟩,⟨false,10657⟩⟩,
      ⟨⟨true,1181⟩,⟨true,1100⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66379252440592⟩,⟨false,66496670170864⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z32D
