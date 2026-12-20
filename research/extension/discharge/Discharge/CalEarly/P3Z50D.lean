import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z50D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553659762797⟩
def d1 : SN := ⟨false,233301094244⟩
def BA : BandData :=
    ⟨⟨true,4136915421171⟩, 133194906105,
    ![⟨⟨false,1095100581610⟩,⟨false,1095653197809⟩⟩,
      ⟨⟨true,85210633484⟩,⟨true,85051386583⟩⟩, ⟨⟨false,8237670008⟩,⟨false,8260058673⟩⟩,
      ⟨⟨true,797734072⟩,⟨true,794730190⟩⟩, ⟨⟨false,82326828⟩,⟨false,82706399⟩⟩,
      ⟨⟨true,8499649⟩,⟨true,8451728⟩⟩, ⟨⟨false,905814⟩,⟨false,911808⟩⟩,
      ⟨⟨true,96775⟩,⟨true,95925⟩⟩, ⟨⟨false,10449⟩,⟨false,10667⟩⟩,
      ⟨⟨true,1212⟩,⟨true,1065⟩⟩, ⟨⟨false,76⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238375985⟩,⟨false,1099784947492⟩⟩,
      ⟨⟨true,85610161699⟩,⟨true,85450212859⟩⟩, ⟨⟨false,8278986544⟩,⟨false,8301486299⟩⟩,
      ⟨⟨true,801991930⟩,⟨true,798972142⟩⟩, ⟨⟨false,82781499⟩,⟨false,83163176⟩⟩,
      ⟨⟨true,8548104⟩,⟨true,8499909⟩⟩, ⟨⟨false,911084⟩,⟨false,917115⟩⟩,
      ⟨⟨true,97349⟩,⟨true,96493⟩⟩, ⟨⟨false,10512⟩,⟨false,10731⟩⟩,
      ⟨⟨true,1218⟩,⟨true,1073⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136915421171⟩, 132141571144,
    ![⟨⟨false,1093732930043⟩,⟨false,1095887568802⟩⟩,
      ⟨⟨true,96505657798⟩,⟨true,96139067536⟩⟩, ⟨⟨false,9354457999⟩,⟨false,9404645400⟩⟩,
      ⟨⟨true,940519697⟩,⟨true,934026282⟩⟩, ⟨⟨false,96173958⟩,⟨false,96988391⟩⟩,
      ⟨⟨true,10127289⟩,⟨true,10026701⟩⟩, ⟨⟨false,1063098⟩,⟨false,1075424⟩⟩,
      ⟨⟨true,115035⟩,⟨true,113491⟩⟩, ⟨⟨false,12234⟩,⟨false,12471⟩⟩,
      ⟨⟨true,1379⟩,⟨true,1298⟩⟩, ⟨⟨false,123⟩,⟨false,186⟩⟩, ⟨⟨true,45⟩,⟨false,16⟩⟩],
    ![⟨⟨false,1098437120697⟩,⟨false,1100587185953⟩⟩,
      ⟨⟨true,96976459565⟩,⟨true,96608059255⟩⟩, ⟨⟨false,9402751288⟩,⟨false,9453200648⟩⟩,
      ⟨⟨true,945590105⟩,⟨true,939061430⟩⟩, ⟨⟨false,96707850⟩,⟨false,97526843⟩⟩,
      ⟨⟨true,10184876⟩,⟨true,10083711⟩⟩, ⟨⟨false,1069255⟩,⟨false,1081652⟩⟩,
      ⟨⟨true,115712⟩,⟨true,114159⟩⟩, ⟨⟨false,12307⟩,⟨false,12545⟩⟩,
      ⟨⟨true,1387⟩,⟨true,1306⟩⟩, ⟨⟨false,124⟩,⟨false,187⟩⟩, ⟨⟨true,45⟩,⟨false,16⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,600890745061433⟩,⟨false,602935693661718⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z50D
