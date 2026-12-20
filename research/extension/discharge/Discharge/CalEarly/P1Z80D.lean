import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z80D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929409708074⟩
def d1 : SN := ⟨false,211178820760⟩
def BA : BandData :=
    ⟨⟨true,3711067264948⟩, 129114891887,
    ![⟨⟨false,1096765404567⟩,⟨false,1097058291986⟩⟩,
      ⟨⟨true,34963672961⟩,⟨true,34862061198⟩⟩, ⟨⟨false,5183242561⟩,⟨false,5194317080⟩⟩,
      ⟨⟨true,281768806⟩,⟨true,280136837⟩⟩, ⟨⟨false,42973923⟩,⟨false,43160222⟩⟩,
      ⟨⟨true,2715705⟩,⟨true,2689122⟩⟩, ⟨⟨false,420576⟩,⟨false,423738⟩⟩,
      ⟨⟨true,28602⟩,⟨true,28100⟩⟩, ⟨⟨false,4430⟩,⟨false,4562⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366558092⟩,⟨false,1099656716603⟩⟩,
      ⟨⟨true,35104701262⟩,⟨true,35002662324⟩⟩, ⟨⟨false,5204801305⟩,⟨false,5215931115⟩⟩,
      ⟨⟨true,283128427⟩,⟨true,281486727⟩⟩, ⟨⟨false,43184964⟩,⟨false,43372460⟩⟩,
      ⟨⟨true,2730008⟩,⟨true,2703247⟩⟩, ⟨⟨false,422820⟩,⟨false,426001⟩⟩,
      ⟨⟨true,28759⟩,⟨true,28257⟩⟩, ⟨⟨false,4455⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711067264948⟩, 130305909436,
    ![⟨⟨false,1095912825925⟩,⟨false,1096634061539⟩⟩,
      ⟨⟨true,63713890595⟩,⟨true,63577826024⟩⟩, ⟨⟨false,6452664754⟩,⟨false,6471265912⟩⟩,
      ⟨⟨true,541227588⟩,⟨true,538726001⟩⟩, ⟨⟨false,58125869⟩,⟨false,58449525⟩⟩,
      ⟨⟨true,5388133⟩,⟨true,5345627⟩⟩, ⟨⟨false,595495⟩,⟨false,600950⟩⟩,
      ⟨⟨true,58039⟩,⟨true,57289⟩⟩, ⟨⟨false,6489⟩,⟨false,6634⟩⟩, ⟨⟨true,685⟩,⟨true,613⟩⟩,
      ⟨⟨false,49⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099150522555⟩,⟨false,1099872851631⟩⟩,
      ⟨⟨true,63984953392⟩,⟨true,63848084002⟩⟩, ⟨⟨false,6481824571⟩,⟨false,6500543595⟩⟩,
      ⟨⟨true,543926574⟩,⟨true,541408337⟩⟩, ⟨⟨false,58424692⟩,⟨false,58750562⟩⟩,
      ⟨⟨true,5417194⟩,⟨true,5374392⟩⟩, ⟨⟨false,598763⟩,⟨false,604258⟩⟩,
      ⟨⟨true,58367⟩,⟨true,57612⟩⟩, ⟨⟨false,6526⟩,⟨false,6672⟩⟩, ⟨⟨true,689⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11635481414597⟩,⟨false,11650362116620⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z80D
