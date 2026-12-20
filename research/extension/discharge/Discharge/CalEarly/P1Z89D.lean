import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z89D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929391793730⟩
def d1 : SN := ⟨false,211199158126⟩
def BA : BandData :=
    ⟨⟨true,3711434415430⟩, 129100106032,
    ![⟨⟨false,1096821983017⟩,⟨false,1096999382257⟩⟩,
      ⟨⟨true,35024015542⟩,⟨true,34964962058⟩⟩, ⟨⟨false,5187459083⟩,⟨false,5194741870⟩⟩,
      ⟨⟨true,282175452⟩,⟨true,281088547⟩⟩, ⟨⟨false,43026205⟩,⟨false,43161147⟩⟩,
      ⟨⟨true,2718752⟩,⟨true,2699375⟩⟩, ⟨⟨false,421221⟩,⟨false,423688⟩⟩,
      ⟨⟨true,28623⟩,⟨true,28219⟩⟩, ⟨⟨false,4438⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423681323⟩,⟨false,1099599581264⟩⟩,
      ⟨⟨true,35165327718⟩,⟨true,35105960283⟩⟩, ⟨⟨false,5209036965⟩,⟨false,5216363459⟩⟩,
      ⟨⟨true,283537266⟩,⟨true,282442912⟩⟩, ⟨⟨false,43237501⟩,⟨false,43373428⟩⟩,
      ⟨⟨true,2733074⟩,⟨true,2713555⟩⟩, ⟨⟨false,423463⟩,⟨false,425952⟩⟩,
      ⟨⟨true,28783⟩,⟨true,28376⟩⟩, ⟨⟨false,4463⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711434415430⟩, 130294756169,
    ![⟨⟨false,1095985747796⟩,⟨false,1096556969402⟩⟩,
      ⟨⟨true,63758479321⟩,⟨true,63662058580⟩⟩, ⟨⟨false,6459185197⟩,⟨false,6472891667⟩⟩,
      ⟨⟨true,541565483⟩,⟨true,539691633⟩⟩, ⟨⟨false,58213610⟩,⟨false,58463703⟩⟩,
      ⟨⟨true,5390755⟩,⟨true,5357339⟩⟩, ⟨⟨false,596629⟩,⟨false,601037⟩⟩,
      ⟨⟨true,58057⟩,⟨true,57436⟩⟩, ⟨⟨false,6504⟩,⟨false,6635⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224811069⟩,⟨false,1099798519321⟩⟩,
      ⟨⟨true,64029806406⟩,⟨true,63932705923⟩⟩, ⟨⟨false,6488380214⟩,⟨false,6502185280⟩⟩,
      ⟨⟨true,544266642⟩,⟨true,542378985⟩⟩, ⟨⟨false,58512917⟩,⟨false,58764872⟩⟩,
      ⟨⟨true,5419837⟩,⟨true,5386169⟩⟩, ⟨⟨false,599906⟩,⟨false,604345⟩⟩,
      ⟨⟨true,58387⟩,⟨true,57759⟩⟩, ⟨⟨false,6541⟩,⟨false,6671⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11688131590824⟩,⟨false,11696899441928⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z89D
