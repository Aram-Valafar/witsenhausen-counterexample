import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z30D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553615170287⟩
def d1 : SN := ⟨false,233140023284⟩
def BA : BandData :=
    ⟨⟨true,4134819217530⟩, 133154570709,
    ![⟨⟨false,1095111615330⟩,⟨false,1095662811229⟩⟩,
      ⟨⟨true,85016080600⟩,⟨true,84857296959⟩⟩, ⟨⟨false,8217148230⟩,⟨false,8239436496⟩⟩,
      ⟨⟨true,794939980⟩,⟨true,791951245⟩⟩, ⟨⟨false,82026455⟩,⟨false,82403822⟩⟩,
      ⟨⟨true,8462362⟩,⟨true,8414735⟩⟩, ⟨⟨false,901736⟩,⟨false,907691⟩⟩,
      ⟨⟨true,96279⟩,⟨true,95433⟩⟩, ⟨⟨false,10394⟩,⟨false,10613⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239072760⟩,⟨false,1099784250371⟩⟩,
      ⟨⟨true,85414209137⟩,⟨true,85254727098⟩⟩, ⟨⟨false,8258313841⟩,⟨false,8280712547⟩⟩,
      ⟨⟨true,799179158⟩,⟨true,796174614⟩⟩, ⟨⟨false,82479080⟩,⟨false,82858537⟩⟩,
      ⟨⟨true,8510569⟩,⟨true,8462671⟩⟩, ⟨⟨false,906984⟩,⟨false,912973⟩⟩,
      ⟨⟨true,96850⟩,⟨true,95998⟩⟩, ⟨⟨false,10457⟩,⟨false,10676⟩⟩,
      ⟨⟨true,1212⟩,⟨true,1065⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134819217530⟩, 133609170950,
    ![⟨⟨false,1093610739866⟩,⟨false,1095773320590⟩⟩,
      ⟨⟨true,97797014229⟩,⟨true,97424179858⟩⟩, ⟨⟨false,9588977819⟩,⟨false,9640659003⟩⟩,
      ⟨⟨true,975459274⟩,⟨true,968694081⟩⟩, ⟨⟨false,100864030⟩,⟨false,101722374⟩⟩,
      ⟨⟨true,10742677⟩,⟨true,10635467⟩⟩, ⟨⟨false,1140162⟩,⟨false,1153443⟩⟩,
      ⟨⟨true,124766⟩,⟨true,123089⟩⟩, ⟨⟨false,13417⟩,⟨false,13672⟩⟩,
      ⟨⟨true,1525⟩,⟨true,1443⟩⟩, ⟨⟨false,141⟩,⟨false,203⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098433239711⟩,⟨false,1100591074550⟩⟩,
      ⟨⟨true,98285317628⟩,⟨true,97910626847⟩⟩, ⟨⟨false,9639631234⟩,⟨false,9691585555⟩⟩,
      ⟨⟨true,980837940⟩,⟨true,974035468⟩⟩, ⟨⟨false,101436681⟩,⟨false,102299908⟩⟩,
      ⟨⟨true,10805139⟩,⟨true,10697304⟩⟩, ⟨⟨false,1146914⟩,⟨false,1160273⟩⟩,
      ⟨⟨true,125516⟩,⟨true,123830⟩⟩, ⟨⟨false,13499⟩,⟨false,13755⟩⟩,
      ⟨⟨true,1534⟩,⟨true,1452⟩⟩, ⟨⟨false,142⟩,⟨false,204⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,586272568262747⟩,⟨false,588267723037066⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z30D
