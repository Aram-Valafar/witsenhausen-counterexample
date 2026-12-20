import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z27D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553603506944⟩
def d1 : SN := ⟨false,233115832720⟩
def BA : BandData :=
    ⟨⟨true,4134505266611⟩, 133148538883,
    ![⟨⟨false,1095113268784⟩,⟨false,1095664251903⟩⟩,
      ⟨⟨true,84986850378⟩,⟨true,84828136494⟩⟩, ⟨⟨false,8214072953⟩,⟨false,8236346133⟩⟩,
      ⟨⟨true,794521174⟩,⟨true,791534712⟩⟩, ⟨⟨false,81981495⟩,⟨false,82358528⟩⟩,
      ⟨⟨true,8456780⟩,⟨true,8409196⟩⟩, ⟨⟨false,901126⟩,⟨false,907077⟩⟩,
      ⟨⟨true,96204⟩,⟨true,95360⟩⟩, ⟨⟨false,10385⟩,⟨false,10604⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1057⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239177140⟩,⟨false,1099784145940⟩⟩,
      ⟨⟨true,85384769116⟩,⟨true,85225357365⟩⟩, ⟨⟨false,8255215977⟩,⟨false,8277599491⟩⟩,
      ⟨⟨true,798757556⟩,⟨true,795755301⟩⟩, ⟨⟨false,82433813⟩,⟨false,82812935⟩⟩,
      ⟨⟨true,8504950⟩,⟨true,8457094⟩⟩, ⟨⟨false,906369⟩,⟨false,912352⟩⟩,
      ⟨⟨true,96776⟩,⟨true,95925⟩⟩, ⟨⟨false,10448⟩,⟨false,10668⟩⟩,
      ⟨⟨true,1211⟩,⟨true,1064⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134505266611⟩, 133829409745,
    ![⟨⟨false,1093592277915⟩,⟨false,1095756044029⟩⟩,
      ⟨⟨true,97990726893⟩,⟨true,97616954615⟩⟩, ⟨⟨false,9624423803⟩,⟨false,9676331096⟩⟩,
      ⟨⟨true,980775857⟩,⟨true,973969232⟩⟩, ⟨⟨false,101582414⟩,⟨false,102447497⟩⟩,
      ⟨⟨true,10837552⟩,⟨true,10729318⟩⟩, ⟨⟨false,1152119⟩,⟨false,1165547⟩⟩,
      ⟨⟨true,126286⟩,⟨true,124588⟩⟩, ⟨⟨false,13603⟩,⟨false,13860⟩⟩,
      ⟨⟨true,1549⟩,⟨true,1466⟩⟩, ⟨⟨false,143⟩,⟨false,206⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098432660617⟩,⟨false,1100591654782⟩⟩,
      ⟨⟨true,98481693543⟩,⟨true,98106057840⟩⟩, ⟨⟨false,9675438746⟩,⟨false,9727620883⟩⟩,
      ⟨⟨true,986202048⟩,⟨true,979357833⟩⟩, ⟨⟨false,102161079⟩,⟨false,103031096⟩⟩,
      ⟨⟨true,10900776⟩,⟨true,10791909⟩⟩, ⟨⟨false,1158964⟩,⟨false,1172473⟩⟩,
      ⟨⟨true,127047⟩,⟨true,125341⟩⟩, ⟨⟨false,13687⟩,⟨false,13945⟩⟩,
      ⟨⟨true,1558⟩,⟨true,1475⟩⟩, ⟨⟨false,145⟩,⟨false,206⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,584113490791538⟩,⟨false,586101292333563⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z27D
