import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z33D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526645563983⟩
def d1 : SN := ⟨false,221114748198⟩
def BA : BandData :=
    ⟨⟨true,3887290444406⟩, 130265528338,
    ![⟨⟨false,1096064003566⟩,⟨false,1096534491246⟩⟩,
      ⟨⟨true,62881017352⟩,⟨true,62715548699⟩⟩, ⟨⟨false,6400323622⟩,⟨false,6420369092⟩⟩,
      ⟨⟨true,533013741⟩,⟨true,530331756⟩⟩, ⟨⟨false,57510622⟩,⟨false,57825780⟩⟩,
      ⟨⟨true,5299229⟩,⟨true,5259059⟩⟩, ⟨⟨false,588788⟩,⟨false,593573⟩⟩,
      ⟨⟨true,57051⟩,⟨true,56351⟩⟩, ⟨⟨false,6392⟩,⟨false,6582⟩⟩, ⟨⟨true,705⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279158641⟩,⟨false,1099744146072⟩⟩,
      ⟨⟨true,63147830851⟩,⟨true,62981729528⟩⟩, ⟨⟨false,6429185880⟩,⟨false,6449323009⟩⟩,
      ⟨⟨true,535667210⟩,⟨true,532971615⟩⟩, ⟨⟨false,57806174⟩,⟨false,58123028⟩⟩,
      ⟨⟨true,5327773⟩,⟨true,5287375⟩⟩, ⟨⟨false,592022⟩,⟨false,596835⟩⟩,
      ⟨⟨true,57371⟩,⟨true,56670⟩⟩, ⟨⟨false,6428⟩,⟨false,6620⟩⟩, ⟨⟨true,709⟩,⟨true,573⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3887290444406⟩, 133176743714,
    ![⟨⟨false,1094979695998⟩,⟨false,1095790083505⟩⟩,
      ⟨⟨true,85084459244⟩,⟨true,84887923960⟩⟩, ⟨⟨false,8219059804⟩,⟨false,8247083290⟩⟩,
      ⟨⟨true,795948712⟩,⟨true,792178697⟩⟩, ⟨⟨false,82033348⟩,⟨false,82517407⟩⟩,
      ⟨⟨true,8476321⟩,⟨true,8414683⟩⟩, ⟨⟨false,901512⟩,⟨false,909257⟩⟩,
      ⟨⟨true,96441⟩,⟨true,95419⟩⟩, ⟨⟨false,10415⟩,⟨false,10596⟩⟩,
      ⟨⟨true,1174⟩,⟨true,1093⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108976509⟩,⟨false,1099914426551⟩⟩,
      ⟨⟨true,85483009160⟩,⟨true,85285551739⟩⟩, ⟨⟨false,8260237298⟩,⟨false,8288407771⟩⟩,
      ⟨⟨true,800194006⟩,⟨true,796402909⟩⟩, ⟨⟨false,82485940⟩,⟨false,82972825⟩⟩,
      ⟨⟨true,8524614⟩,⟨true,8462607⟩⟩, ⟨⟨false,906756⟩,⟨false,914546⟩⟩,
      ⟨⟨true,97014⟩,⟨true,95987⟩⟩, ⟨⟨false,10477⟩,⟨false,10660⟩⟩,
      ⟨⟨true,1181⟩,⟨true,1100⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66450580095719⟩,⟨false,66568136551424⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z33D
