import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z21D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929458697332⟩
def d1 : SN := ⟨false,210872648891⟩
def BA : BandData :=
    ⟨⟨true,3705610908556⟩, 129120781515,
    ![⟨⟨false,1096670106557⟩,⟨false,1097188011694⟩⟩,
      ⟨⟨true,33769939953⟩,⟨true,33590975865⟩⟩, ⟨⟨false,5145674084⟩,⟨false,5163300977⟩⟩,
      ⟨⟨true,272017724⟩,⟨true,269418927⟩⟩, ⟨⟨false,42537396⟩,⟨false,42810841⟩⟩,
      ⟨⟨true,2621884⟩,⟨true,2582689⟩⟩, ⟨⟨false,415613⟩,⟨false,419936⟩⟩,
      ⟨⟨true,27622⟩,⟨true,26957⟩⟩, ⟨⟨false,4371⟩,⟨false,4519⟩⟩, ⟨⟨true,350⟩,⟨true,253⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255154143⟩,⟨false,1099768161249⟩⟩,
      ⟨⟨true,33905946990⟩,⟨true,33726338584⟩⟩, ⟨⟨false,5167025784⟩,⟨false,5184727963⟩⟩,
      ⟨⟨true,273329206⟩,⟨true,270716557⟩⟩, ⟨⟨false,42746055⟩,⟨false,43021066⟩⟩,
      ⟨⟨true,2635683⟩,⟨true,2596253⟩⟩, ⟨⟨false,417824⟩,⟨false,422176⟩⟩,
      ⟨⟨true,27776⟩,⟨true,27107⟩⟩, ⟨⟨false,4397⟩,⟨false,4544⟩⟩, ⟨⟨true,352⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705610908556⟩, 130265426308,
    ![⟨⟨false,1095805310672⟩,⟨false,1096802780148⟩⟩,
      ⟨⟨true,62778626376⟩,⟨true,62564199826⟩⟩, ⟨⟨false,6387026033⟩,⟨false,6415238187⟩⟩,
      ⟨⟨true,532037005⟩,⟨true,528308162⟩⟩, ⟨⟨false,57295031⟩,⟨false,57761473⟩⟩,
      ⟨⟨true,5289444⟩,⟨true,5229347⟩⟩, ⟨⟨false,585386⟩,⟨false,592860⟩⟩,
      ⟨⟨true,56924⟩,⟨true,55929⟩⟩, ⟨⟨false,6363⟩,⟨false,6539⟩⟩, ⟨⟨true,673⟩,⟨true,594⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099013970334⟩,⟨false,1100009510568⟩⟩,
      ⟨⟨true,63044875682⟩,⟨true,62829438915⟩⟩, ⟨⟨false,6415788049⟩,⟨false,6444151796⟩⟩,
      ⟨⟨true,534684654⟩,⟨true,530934020⟩⟩, ⟨⟨false,57588972⟩,⟨false,58058269⟩⟩,
      ⟨⟨true,5317928⟩,⟨true,5257448⟩⟩, ⟨⟨false,588596⟩,⟨false,596117⟩⟩,
      ⟨⟨true,57245⟩,⟨true,56245⟩⟩, ⟨⟨false,6400⟩,⟨false,6576⟩⟩, ⟨⟨true,677⟩,⟨true,598⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10911069399344⟩,⟨false,10936352658722⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z21D
