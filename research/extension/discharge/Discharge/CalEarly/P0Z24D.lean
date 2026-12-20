import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z24D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610882380512⟩
def d1 : SN := ⟨false,205613091184⟩
def BA : BandData :=
    ⟨⟨true,3612008833607⟩, 128636949806,
    ![⟨⟨false,1096911485119⟩,⟨false,1097389715271⟩⟩, ⟨⟨true,807626625⟩,⟨true,723715298⟩⟩,
      ⟨⟨false,4709326709⟩,⟨false,4716022707⟩⟩, ⟨⟨true,6659411⟩,⟨true,5481918⟩⟩,
      ⟨⟨false,37616403⟩,⟨false,37726930⟩⟩, ⟨⟨true,67333⟩,⟨true,48550⟩⟩,
      ⟨⟨false,361536⟩,⟨false,363499⟩⟩, ⟨⟨true,798⟩,⟨true,412⟩⟩,
      ⟨⟨false,3762⟩,⟨false,3885⟩⟩, ⟨⟨true,61⟩,⟨false,47⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027861⟩,⟨false,1099750279479⟩⟩, ⟨⟨true,810697946⟩,⟨true,726729090⟩⟩,
      ⟨⟨false,4728191520⟩,⟨false,4734920329⟩⟩, ⟨⟨true,6692048⟩,⟨true,5507377⟩⟩,
      ⟨⟨false,37797787⟩,⟨false,37909016⟩⟩, ⟨⟨true,67698⟩,⟨true,48793⟩⟩,
      ⟨⟨false,363446⟩,⟨false,365419⟩⟩, ⟨⟨true,802⟩,⟨true,415⟩⟩,
      ⟨⟨false,3782⟩,⟨false,3907⟩⟩, ⟨⟨true,59⟩,⟨false,46⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612008833607⟩, 129103993275,
    ![⟨⟨false,1096652952396⟩,⟨false,1097172663999⟩⟩,
      ⟨⟨true,34885499850⟩,⟨true,34812376184⟩⟩, ⟨⟨false,5182000514⟩,⟨false,5191926383⟩⟩,
      ⟨⟨true,281059211⟩,⟨true,279782131⟩⟩, ⟨⟨false,42964373⟩,⟨false,43128061⟩⟩,
      ⟨⟨true,2708181⟩,⟨true,2686219⟩⟩, ⟨⟨false,420515⟩,⟨false,423334⟩⟩,
      ⟨⟨true,28517⟩,⟨true,28075⟩⟩, ⟨⟨false,4430⟩,⟨false,4557⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099252203368⟩,⟨false,1099771113408⟩⟩,
      ⟨⟨true,35026224163⟩,⟨true,34952748108⟩⟩, ⟨⟨false,5203549924⟩,⟨false,5213528855⟩⟩,
      ⟨⟨true,282415489⟩,⟨true,281130135⟩⟩, ⟨⟨false,43175339⟩,⟨false,43340140⟩⟩,
      ⟨⟨true,2722443⟩,⟨true,2700326⟩⟩, ⟨⟨false,422754⟩,⟨false,425595⟩⟩,
      ⟨⟨true,28674⟩,⟨true,28232⟩⟩, ⟨⟨false,4456⟩,⟨false,4582⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2399587750818⟩,⟨false,2404203407211⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z24D
