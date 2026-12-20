import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z4D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526520993534⟩
def d1 : SN := ⟨false,220918480785⟩
def BA : BandData :=
    ⟨⟨true,3883839083631⟩, 130235470708,
    ![⟨⟨false,1096078028549⟩,⟨false,1096545466666⟩⟩,
      ⟨⟨true,62475821003⟩,⟨true,62311300574⟩⟩, ⟨⟨false,6375492959⟩,⟨false,6395353663⟩⟩,
      ⟨⟨true,528952784⟩,⟨true,526294822⟩⟩, ⟨⟨false,57201780⟩,⟨false,57513528⟩⟩,
      ⟨⟨true,5254759⟩,⟨true,5214996⟩⟩, ⟨⟨false,585099⟩,⟨false,589831⟩⟩,
      ⟨⟨true,56541⟩,⟨true,55844⟩⟩, ⟨⟨false,6345⟩,⟨false,6538⟩⟩, ⟨⟨true,699⟩,⟨true,563⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280658233⟩,⟨false,1099742645848⟩⟩,
      ⟨⟨true,62740601570⟩,⟨true,62575454313⟩⟩, ⟨⟨false,6404200019⟩,⟨false,6424151299⟩⟩,
      ⟨⟨true,531583990⟩,⟨true,528912555⟩⟩, ⟨⟨false,57495480⟩,⟨false,57808900⟩⟩,
      ⟨⟨true,5283049⟩,⟨true,5243062⟩⟩, ⟨⟨false,588313⟩,⟨false,593071⟩⟩,
      ⟨⟨true,56858⟩,⟨true,56160⟩⟩, ⟨⟨false,6382⟩,⟨false,6574⟩⟩, ⟨⟨true,703⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3883839083631⟩, 133116191876,
    ![⟨⟨false,1094998384343⟩,⟨false,1095803571244⟩⟩,
      ⟨⟨true,84781725426⟩,⟨true,84582137974⟩⟩, ⟨⟨false,8186764408⟩,⟨false,8215256827⟩⟩,
      ⟨⟨true,791636131⟩,⟨true,787802987⟩⟩, ⟨⟨false,81560571⟩,⟨false,82052537⟩⟩,
      ⟨⟨true,8419046⟩,⟨true,8356436⟩⟩, ⟨⟨false,895097⟩,⟨false,902958⟩⟩,
      ⟨⟨true,95683⟩,⟨true,94646⟩⟩, ⟨⟨false,10327⟩,⟨false,10512⟩⟩,
      ⟨⟨true,1165⟩,⟨true,1082⟩⟩, ⟨⟨false,97⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111735679⟩,⟨false,1099911665367⟩⟩,
      ⟨⟨true,85178083195⟩,⟨true,84977599207⟩⟩, ⟨⟨false,8227707468⟩,⟨false,8256345313⟩⟩,
      ⟨⟨true,795852415⟩,⟨true,791998258⟩⟩, ⟨⟨false,82009973⟩,⟨false,82504768⟩⟩,
      ⟨⟨true,8466955⟩,⟨true,8403973⟩⟩, ⟨⟨false,900296⟩,⟨false,908204⟩⟩,
      ⟨⟨true,96249⟩,⟨true,95207⟩⟩, ⟨⟨false,10389⟩,⟨false,10575⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1089⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64415890301180⟩,⟨false,64529495666878⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z4D
