import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z6D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526533107493⟩
def d1 : SN := ⟨false,220932027572⟩
def BA : BandData :=
    ⟨⟨true,3884076547541⟩, 130237528872,
    ![⟨⟨false,1096077064080⟩,⟨false,1096544711591⟩⟩,
      ⟨⟨true,62503822278⟩,⟨true,62339236539⟩⟩, ⟨⟨false,6377200811⟩,⟨false,6397074227⟩⟩,
      ⟨⟨true,529232836⟩,⟨true,526573220⟩⟩, ⟨⟨false,57223006⟩,⟨false,57534984⟩⟩,
      ⟨⟨true,5257825⟩,⟨true,5218032⟩⟩, ⟨⟨false,585352⟩,⟨false,590087⟩⟩,
      ⟨⟨true,56574⟩,⟨true,55879⟩⟩, ⟨⟨false,6349⟩,⟨false,6541⟩⟩, ⟨⟨true,700⟩,⟨true,563⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280555275⟩,⟨false,1099742748850⟩⟩,
      ⟨⟨true,62768743044⟩,⟨true,62603530070⟩⟩, ⟨⟨false,6405918537⟩,⟨false,6425882604⟩⟩,
      ⟨⟨true,531865573⟩,⟨true,529192480⟩⟩, ⟨⟨false,57516831⟩,⟨false,57830486⟩⟩,
      ⟨⟨true,5286128⟩,⟨true,5246111⟩⟩, ⟨⟨false,588565⟩,⟨false,593329⟩⟩,
      ⟨⟨true,56894⟩,⟨true,56194⟩⟩, ⟨⟨false,6386⟩,⟨false,6577⟩⟩, ⟨⟨true,704⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884076547541⟩, 133120350716,
    ![⟨⟨false,1094997097636⟩,⟨false,1095802641687⟩⟩,
      ⟨⟨true,84802646281⟩,⟨true,84603269881⟩⟩, ⟨⟨false,8188988946⟩,⟨false,8217449036⟩⟩,
      ⟨⟨true,791933276⟩,⟨true,788104479⟩⟩, ⟨⟨false,81593092⟩,⟨false,82084512⟩⟩,
      ⟨⟨true,8422985⟩,⟨true,8360443⟩⟩, ⟨⟨false,895537⟩,⟨false,903390⟩⟩,
      ⟨⟨true,95735⟩,⟨true,94699⟩⟩, ⟨⟨false,10333⟩,⟨false,10518⟩⟩,
      ⟨⟨true,1165⟩,⟨true,1083⟩⟩, ⟨⟨false,98⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111546146⟩,⟨false,1099911855038⟩⟩,
      ⟨⟨true,85199155091⟩,⟨true,84998880391⟩⟩, ⟨⟨false,8229948130⟩,⟨false,8258553755⟩⟩,
      ⟨⟨true,796151555⟩,⟨true,792301738⟩⟩, ⟨⟨false,82042712⟩,⟨false,82536962⟩⟩,
      ⟨⟨true,8470922⟩,⟨true,8408006⟩⟩, ⟨⟨false,900741⟩,⟨false,908641⟩⟩,
      ⟨⟨true,96302⟩,⟨true,95261⟩⟩, ⟨⟨false,10395⟩,⟨false,10581⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1090⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64553989977979⟩,⟨false,64667863098273⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z6D
