import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z96D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553544544905⟩
def d1 : SN := ⟨false,233670209316⟩
def BA : BandData :=
    ⟨⟨true,4141757571277⟩, 133291111028,
    ![⟨⟨false,1095074026255⟩,⟨false,1095632120525⟩⟩,
      ⟨⟨true,85658771078⟩,⟨true,85493027582⟩⟩, ⟨⟨false,8284566602⟩,⟨false,8308058787⟩⟩,
      ⟨⟨true,804235160⟩,⟨true,801075282⟩⟩, ⟨⟨false,83013941⟩,⟨false,83414457⟩⟩,
      ⟨⟨true,8586909⟩,⟨true,8536294⟩⟩, ⟨⟨false,915142⟩,⟨false,921476⟩⟩,
      ⟨⟨true,97940⟩,⟨true,97049⟩⟩, ⟨⟨false,10576⟩,⟨false,10798⟩⟩,
      ⟨⟨true,1225⟩,⟨true,1082⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235871941⟩,⟨false,1099787452787⟩⟩,
      ⟨⟨true,86061515838⟩,⟨true,85895081317⟩⟩, ⟨⟨false,8326232283⟩,⟨false,8349837166⟩⟩,
      ⟨⟨true,808536334⟩,⟨true,805360111⟩⟩, ⟨⟨false,83473341⟩,⟨false,83876034⟩⟩,
      ⟨⟨true,8635944⟩,⟨true,8585045⟩⟩, ⟨⟨false,920478⟩,⟨false,926849⟩⟩,
      ⟨⟨true,98524⟩,⟨true,97626⟩⟩, ⟨⟨false,10640⟩,⟨false,10862⟩⟩,
      ⟨⟨true,1232⟩,⟨true,1089⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4141757571277⟩, 128773755297,
    ![⟨⟨false,1094005106730⟩,⟨false,1096147244031⟩⟩,
      ⟨⟨true,93539544722⟩,⟨true,93180282888⟩⟩, ⟨⟨false,8826272313⟩,⟨false,8874276044⟩⟩,
      ⟨⟨true,863517540⟩,⟨true,857458984⟩⟩, ⟨⟨false,86012073⟩,⟨false,86752897⟩⟩,
      ⟨⟨true,8821423⟩,⟨true,8732212⟩⟩, ⟨⟨false,902230⟩,⟨false,912895⟩⟩,
      ⟨⟨true,95133⟩,⟨true,93820⟩⟩, ⟨⟨false,9851⟩,⟨false,10060⟩⟩, ⟨⟨true,1091⟩,⟨true,1010⟩⟩,
      ⟨⟨false,87⟩,⟨false,153⟩⟩, ⟨⟨true,42⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1098443454160⟩,⟨false,1100580840130⟩⟩,
      ⟨⟨true,93971727730⟩,⟨true,93610783597⟩⟩, ⟨⟨false,8869458119⟩,⟨false,8917699659⟩⟩,
      ⟨⟨true,867933372⟩,⟨true,861843584⟩⟩, ⟨⟨false,86465128⟩,⟨false,87209890⟩⟩,
      ⟨⟨true,8869035⟩,⟨true,8779338⟩⟩, ⟨⟨false,907190⟩,⟨false,917914⟩⟩,
      ⟨⟨true,95664⟩,⟨true,94344⟩⟩, ⟨⟨false,9907⟩,⟨false,10117⟩⟩, ⟨⟨true,1096⟩,⟨true,1016⟩⟩,
      ⟨⟨false,88⟩,⟨false,154⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,636041244914092⟩,⟨false,638210619371210⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z96D
