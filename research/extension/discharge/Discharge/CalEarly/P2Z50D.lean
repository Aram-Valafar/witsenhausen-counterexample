import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z50D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526667661634⟩
def d1 : SN := ⟨false,221229638769⟩
def BA : BandData :=
    ⟨⟨true,3889321759095⟩, 130283362568,
    ![⟨⟨false,1096055742109⟩,⟨false,1096528030381⟩⟩,
      ⟨⟨true,63117724578⟩,⟨true,62951699928⟩⟩, ⟨⟨false,6414946033⟩,⟨false,6435100079⟩⟩,
      ⟨⟨true,535394538⟩,⟨true,532698409⟩⟩, ⟨⟨false,57692779⟩,⟨false,58009941⟩⟩,
      ⟨⟨true,5325357⟩,⟨true,5284942⟩⟩, ⟨⟨false,590967⟩,⟨false,595785⟩⟩,
      ⟨⟨true,57351⟩,⟨true,56649⟩⟩, ⟨⟨false,6418⟩,⟨false,6608⟩⟩, ⟨⟨true,708⟩,⟨true,573⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278273081⟩,⟨false,1099745032008⟩⟩,
      ⟨⟨true,63385729894⟩,⟨true,63219069180⟩⟩, ⟨⟨false,6443899829⟩,⟨false,6464146166⟩⟩,
      ⟨⟨true,538061094⟩,⟨true,535351273⟩⟩, ⟨⟨false,57989426⟩,⟨false,58308297⟩⟩,
      ⟨⟨true,5354049⟩,⟨true,5313411⟩⟩, ⟨⟨false,594216⟩,⟨false,599059⟩⟩,
      ⟨⟨true,57674⟩,⟨true,56967⟩⟩, ⟨⟨false,6454⟩,⟨false,6644⟩⟩, ⟨⟨true,711⟩,⟨true,578⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3889321759095⟩, 133212486183,
    ![⟨⟨false,1094968710883⟩,⟨false,1095782167203⟩⟩,
      ⟨⟨true,85261306301⟩,⟨true,85066554783⟩⟩, ⟨⟨false,8238031082⟩,⟨false,8265779079⟩⟩,
      ⟨⟨true,798480733⟩,⟨true,794747904⟩⟩, ⟨⟨false,82311741⟩,⟨false,82791133⟩⟩,
      ⟨⟨true,8510038⟩,⟨true,8448975⟩⟩, ⟨⟨false,905297⟩,⟨false,912971⟩⟩,
      ⟨⟨true,96889⟩,⟨true,95876⟩⟩, ⟨⟨false,10465⟩,⟨false,10646⟩⟩,
      ⟨⟨true,1180⟩,⟨true,1100⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107348668⟩,⟨false,1099916055588⟩⟩,
      ⟨⟨true,85661143351⟩,⟨true,85465454611⟩⟩, ⟨⟨false,8279346622⟩,⟨false,8307242519⟩⟩,
      ⟨⟨true,802743107⟩,⟨true,798989156⟩⟩, ⟨⟨false,82766215⟩,⟨false,83248435⟩⟩,
      ⟨⟨true,8558557⟩,⟨true,8497125⟩⟩, ⟨⟨false,910564⟩,⟨false,918288⟩⟩,
      ⟨⟨true,97463⟩,⟨true,96446⟩⟩, ⟨⟨false,10529⟩,⟨false,10711⟩⟩,
      ⟨⟨true,1187⟩,⟨true,1106⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67676145446380⟩,⟨false,67796087811439⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z50D
