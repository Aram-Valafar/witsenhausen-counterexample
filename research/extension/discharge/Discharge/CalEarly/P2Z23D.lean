import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z23D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526614995616⟩
def d1 : SN := ⟨false,221047109031⟩
def BA : BandData :=
    ⟨⟨true,3886098348134⟩, 130255111619,
    ![⟨⟨false,1096068849531⟩,⟨false,1096538282426⟩⟩,
      ⟨⟨true,62741494042⟩,⟨true,62576352537⟩⟩, ⟨⟨false,6391745136⟩,⟨false,6411726809⟩⟩,
      ⟨⟨true,531613357⟩,⟨true,528939667⟩⟩, ⟨⟨false,57403858⟩,⟨false,57717832⟩⟩,
      ⟨⟨true,5283883⟩,⟨true,5243852⟩⟩, ⟨⟨false,587513⟩,⟨false,592280⟩⟩,
      ⟨⟨true,56875⟩,⟨true,56176⟩⟩, ⟨⟨false,6376⟩,⟨false,6566⟩⟩, ⟨⟨true,704⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279677363⟩,⟨false,1099743627131⟩⟩,
      ⟨⟨true,63007606502⟩,⟨true,62841834345⟩⟩, ⟨⟨false,6420553744⟩,⟨false,6440626697⟩⟩,
      ⟨⟨true,534259144⟩,⟨true,531571894⟩⟩, ⟨⟨false,57698765⟩,⟨false,58014432⟩⟩,
      ⟨⟨true,5312338⟩,⟨true,5272081⟩⟩, ⟨⟨false,590740⟩,⟨false,595534⟩⟩,
      ⟨⟨true,57196⟩,⟨true,56492⟩⟩, ⟨⟨false,6413⟩,⟨false,6603⟩⟩, ⟨⟨true,707⟩,⟨true,570⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886098348134⟩, 133155803605,
    ![⟨⟨false,1094986147663⟩,⟨false,1095794736722⟩⟩,
      ⟨⟨true,84980218364⟩,⟨true,84782632313⟩⟩, ⟨⟨false,8207913854⟩,⟨false,8236099126⟩⟩,
      ⟨⟨true,794460652⟩,⟨true,790668834⟩⟩, ⟨⟨false,81870018⟩,⟨false,82356812⟩⟩,
      ⟨⟨true,8456538⟩,⟨true,8394564⟩⟩, ⟨⟨false,899295⟩,⟨false,907079⟩⟩,
      ⟨⟨true,96180⟩,⟨true,95152⟩⟩, ⟨⟨false,10384⟩,⟨false,10568⟩⟩,
      ⟨⟨true,1171⟩,⟨true,1090⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109930564⟩,⟨false,1099913471798⟩⟩,
      ⟨⟨true,85378011868⟩,⟨true,85179512522⟩⟩, ⟨⟨false,8249010357⟩,⟨false,8277342079⟩⟩,
      ⟨⟨true,798695926⟩,⟨true,794883048⟩⟩, ⟨⟨false,82321507⟩,⟨false,82811127⟩⟩,
      ⟨⟨true,8504697⟩,⟨true,8442351⟩⟩, ⟨⟨false,904522⟩,⟨false,912354⟩⟩,
      ⟨⟨true,96749⟩,⟨true,95717⟩⟩, ⟨⟨false,10446⟩,⟨false,10630⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1096⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65741081575154⟩,⟨false,65857258829084⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z23D
