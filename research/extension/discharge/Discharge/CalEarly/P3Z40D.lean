import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z40D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553644669258⟩
def d1 : SN := ⟨false,233220602317⟩
def BA : BandData :=
    ⟨⟨true,4135866625583⟩, 133174711636,
    ![⟨⟨false,1095106100850⟩,⟨false,1095658006478⟩⟩,
      ⟨⟨true,85113425529⟩,⟨true,84954409870⟩⟩, ⟨⟨false,8227404790⟩,⟨false,8249743300⟩⟩,
      ⟨⟨true,796336581⟩,⟨true,793340269⟩⟩, ⟨⟨false,82176507⟩,⟨false,82554974⟩⟩,
      ⟨⟨true,8480989⟩,⟨true,8433216⟩⟩, ⟨⟨false,903772⟩,⟨false,909746⟩⟩,
      ⟨⟨true,96527⟩,⟨true,95679⟩⟩, ⟨⟨false,10421⟩,⟨false,10639⟩⟩,
      ⟨⟨true,1208⟩,⟨true,1062⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238724593⟩,⟨false,1099784598711⟩⟩,
      ⟨⟨true,85512253675⟩,⟨true,85352537853⟩⟩, ⟨⟨false,8268645793⟩,⟨false,8291095071⟩⟩,
      ⟨⟨true,800585092⟩,⟨true,797572921⟩⟩, ⟨⟨false,82630153⟩,⟨false,83010719⟩⟩,
      ⟨⟨true,8529322⟩,⟨true,8481272⟩⟩, ⟨⟨false,909032⟩,⟨false,915042⟩⟩,
      ⟨⟨true,97099⟩,⟨true,96247⟩⟩, ⟨⟨false,10485⟩,⟨false,10704⟩⟩,
      ⟨⟨true,1214⟩,⟨true,1069⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135866625583⟩, 132875227519,
    ![⟨⟨false,1093672028304⟩,⟨false,1095830646698⟩⟩,
      ⟨⟨true,97151321877⟩,⟨true,96781611436⟩⟩, ⟨⟨false,9471329477⟩,⟨false,9522260811⟩⟩,
      ⟨⟨true,957880162⟩,⟨true,951251821⟩⟩, ⟨⟨false,98497556⟩,⟨false,99333724⟩⟩,
      ⟨⟨true,10431295⟩,⟨true,10327437⟩⟩, ⟨⟨false,1101061⟩,⟨false,1113856⟩⟩,
      ⟨⟨true,119815⟩,⟨true,118206⟩⟩, ⟨⟨false,12814⟩,⟨false,13059⟩⟩,
      ⟨⟨true,1450⟩,⟨true,1369⟩⟩, ⟨⟨false,131⟩,⟨false,194⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098435175743⟩,⟨false,1100589134717⟩⟩,
      ⟨⟨true,97630819537⟩,⟨true,97259275951⟩⟩, ⟨⟨false,9520792004⟩,⟨false,9571990842⟩⟩,
      ⟨⟨true,963102848⟩,⟨true,956438250⟩⟩, ⟨⟨false,99050541⟩,⟨false,99891427⟩⟩,
      ⟨⟨true,10491276⟩,⟨true,10386819⟩⟩, ⟨⟨false,1107509⟩,⟨false,1120378⟩⟩,
      ⟨⟨true,120527⟩,⟨true,118909⟩⟩, ⟨⟨false,12891⟩,⟨false,13138⟩⟩,
      ⟨⟨true,1459⟩,⟨true,1377⟩⟩, ⟨⟨false,133⟩,⟨false,195⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,593532583919351⟩,⟨false,595552466305169⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z40D
