import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z91D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553571706740⟩
def d1 : SN := ⟨false,233630181097⟩
def BA : BandData :=
    ⟨⟨true,4141229854231⟩, 133280558662,
    ![⟨⟨false,1095076933738⟩,⟨false,1095634397781⟩⟩,
      ⟨⟨true,85610161481⟩,⟨true,85445203924⟩⟩, ⟨⟨false,8279467312⟩,⟨false,8302826416⟩⟩,
      ⟨⟨true,803526710⟩,⟨true,800385636⟩⟩, ⟨⟨false,82939102⟩,⟨false,83337095⟩⟩,
      ⟨⟨true,8577377⟩,⟨true,8527087⟩⟩, ⟨⟨false,914124⟩,⟨false,920419⟩⟩,
      ⟨⟨true,97813⟩,⟨true,96926⟩⟩, ⟨⟨false,10562⟩,⟨false,10783⟩⟩,
      ⟨⟨true,1225⟩,⟨true,1080⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099236157797⟩,⟨false,1099787166788⟩⟩,
      ⟨⟨true,86012556291⟩,⟨true,85846906228⟩⟩, ⟨⟨false,8321094905⟩,⟨false,8344566528⟩⟩,
      ⟨⟨true,807823155⟩,⟨true,804665791⟩⟩, ⟨⟨false,83397986⟩,⟨false,83798152⟩⟩,
      ⟨⟨true,8626348⟩,⟨true,8575773⟩⟩, ⟨⟨false,919454⟩,⟨false,925783⟩⟩,
      ⟨⟨true,98394⟩,⟨true,97503⟩⟩, ⟨⟨false,10625⟩,⟨false,10848⟩⟩,
      ⟨⟨true,1231⟩,⟨true,1087⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4141229854231⟩, 129139476524,
    ![⟨⟨false,1093975962712⟩,⟨false,1096119391990⟩⟩,
      ⟨⟨true,93861850827⟩,⟨true,93501897793⟩⟩, ⟨⟨false,8882893831⟩,⟨false,8931115245⟩⟩,
      ⟨⟨true,871668164⟩,⟨true,865565722⟩⟩, ⟨⟨false,87074861⟩,⟨false,87823123⟩⟩,
      ⟨⟨true,8956324⟩,⟨true,8865968⟩⟩, ⟨⟨false,918654⟩,⟨false,929485⟩⟩,
      ⟨⟨true,97140⟩,⟨true,95804⟩⟩, ⟨⟨false,10089⟩,⟨false,10301⟩⟩,
      ⟨⟨true,1119⟩,⟨true,1039⟩⟩, ⟨⟨false,91⟩,⟨false,157⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1098442797495⟩,⟨false,1100581498073⟩⟩,
      ⟨⟨true,94298121973⟩,⟨true,93936472697⟩⟩, ⟨⟨false,8926613690⟩,⟨false,8975075448⟩⟩,
      ⟨⟨true,876151617⟩,⟨true,870017527⟩⟩, ⟨⟨false,87536167⟩,⟨false,88288431⟩⟩,
      ⟨⟨true,9004942⟩,⟨true,8914091⟩⟩, ⟨⟨false,923734⟩,⟨false,934625⟩⟩,
      ⟨⟨true,97685⟩,⟨true,96342⟩⟩, ⟨⟨false,10147⟩,⟨false,10359⟩⟩,
      ⟨⟨true,1125⟩,⟨true,1045⟩⟩, ⟨⟨false,91⟩,⟨false,157⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩,
      ⟨⟨true,21⟩,⟨false,43⟩⟩, ⟨⟨true,32⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,632114123368507⟩,⟨false,634269512108345⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z91D
