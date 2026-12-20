import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z39D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553642368114⟩
def d1 : SN := ⟨false,233212548319⟩
def BA : BandData :=
    ⟨⟨true,4135761822236⟩, 133172695129,
    ![⟨⟨false,1095106652529⟩,⟨false,1095658487169⟩⟩,
      ⟨⟨true,85103697200⟩,⟨true,84944704709⟩⟩, ⟨⟨false,8226378742⟩,⟨false,8248712233⟩⟩,
      ⟨⟨true,796196880⟩,⟨true,793201326⟩⟩, ⟨⟨false,82161489⟩,⟨false,82539847⟩⟩,
      ⟨⟨true,8479126⟩,⟨true,8431367⟩⟩, ⟨⟨false,903569⟩,⟨false,909541⟩⟩,
      ⟨⟨true,96503⟩,⟨true,95654⟩⟩, ⟨⟨false,10418⟩,⟨false,10637⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1061⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238759445⟩,⟨false,1099784563842⟩⟩,
      ⟨⟨true,85502455366⟩,⟨true,85342762887⟩⟩, ⟨⟨false,8267612201⟩,⟨false,8290056424⟩⟩,
      ⟨⟨true,800444456⟩,⟨true,797433049⟩⟩, ⟨⟨false,82615033⟩,⟨false,82995488⟩⟩,
      ⟨⟨true,8527444⟩,⟨true,8479410⟩⟩, ⟨⟨false,908827⟩,⟨false,914835⟩⟩,
      ⟨⟨true,97074⟩,⟨true,96223⟩⟩, ⟨⟨false,10482⟩,⟨false,10701⟩⟩,
      ⟨⟨true,1214⟩,⟨true,1069⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135761822236⟩, 132948608966,
    ![⟨⟨false,1093665916873⟩,⟨false,1095824932295⟩⟩,
      ⟨⟨true,97215889902⟩,⟨true,96845867237⟩⟩, ⟨⟨false,9483059353⟩,⟨false,9534065406⟩⟩,
      ⟨⟨true,959628210⟩,⟨true,952986271⟩⟩, ⟨⟨false,98732265⟩,⟨false,99570631⟩⟩,
      ⟨⟨true,10462098⟩,⟨true,10357910⟩⟩, ⟨⟨false,1104919⟩,⟨false,1117762⟩⟩,
      ⟨⟨true,120302⟩,⟨true,118687⟩⟩, ⟨⟨false,12873⟩,⟨false,13119⟩⟩,
      ⟨⟨true,1458⟩,⟨true,1376⟩⟩, ⟨⟨false,132⟩,⟨false,195⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩],
    ![⟨⟨false,1098434981747⟩,⟨false,1100589329094⟩⟩,
      ⟨⟨true,97696263180⟩,⟨true,97324405050⟩⟩, ⟨⟨false,9532639990⟩,⟨false,9583914107⟩⟩,
      ⟨⟨true,964866328⟩,⟨true,958188029⟩⟩, ⟨⟨false,99287191⟩,⟨false,100130291⟩⟩,
      ⟨⟨true,10522324⟩,⟨true,10417533⟩⟩, ⟨⟨false,1111397⟩,⟨false,1124315⟩⟩,
      ⟨⟨true,121018⟩,⟨true,119393⟩⟩, ⟨⟨false,12951⟩,⟨false,13198⟩⟩,
      ⟨⟨true,1467⟩,⟨true,1384⟩⟩, ⟨⟨false,133⟩,⟨false,196⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,592802189396761⟩,⟨false,594819583811330⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z39D
