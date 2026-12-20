import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z19D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526599119571⟩
def d1 : SN := ⟨false,221020041748⟩
def BA : BandData :=
    ⟨⟨true,3885622090307⟩, 130250960238,
    ![⟨⟨false,1096070785057⟩,⟨false,1096539796918⟩⟩,
      ⟨⟨true,62685625863⟩,⟨true,62520615243⟩⟩, ⟨⟨false,6388318513⟩,⟨false,6408274680⟩⟩,
      ⟨⟨true,531053220⟩,⟨true,528382846⟩⟩, ⟨⟨false,57361227⟩,⟨false,57674737⟩⟩,
      ⟨⟨true,5277748⟩,⟨true,5237771⟩⟩, ⟨⟨false,587003⟩,⟨false,591763⟩⟩,
      ⟨⟨true,56804⟩,⟨true,56106⟩⟩, ⟨⟨false,6370⟩,⟨false,6560⟩⟩, ⟨⟨true,702⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279884396⟩,⟨false,1099743420011⟩⟩,
      ⟨⟨true,62951457916⟩,⟨true,62785817449⟩⟩, ⟨⟨false,6417105700⟩,⟨false,6437152998⟩⟩,
      ⟨⟨true,533695935⟩,⟨true,531012019⟩⟩, ⟨⟨false,57655882⟩,⟨false,57971079⟩⟩,
      ⟨⟨true,5306166⟩,⟨true,5265967⟩⟩, ⟨⟨false,590227⟩,⟨false,595014⟩⟩,
      ⟨⟨true,57124⟩,⟨true,56423⟩⟩, ⟨⟨false,6407⟩,⟨false,6597⟩⟩, ⟨⟨true,706⟩,⟨true,570⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885622090307⟩, 133147445193,
    ![⟨⟨false,1094988726211⟩,⟨false,1095796597241⟩⟩,
      ⟨⟨true,84938477715⟩,⟨true,84740471051⟩⟩, ⟨⟨false,8203458314⟩,⟨false,8231708246⟩⟩,
      ⟨⟨true,793865709⟩,⟨true,790065185⟩⟩, ⟨⟨false,81804777⟩,⟨false,82292659⟩⟩,
      ⟨⟨true,8448633⟩,⟨true,8386526⟩⟩, ⟨⟨false,898408⟩,⟨false,906210⟩⟩,
      ⟨⟨true,96075⟩,⟨true,95045⟩⟩, ⟨⟨false,10372⟩,⟨false,10555⟩⟩,
      ⟨⟨true,1170⟩,⟨true,1089⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110311510⟩,⟨false,1099913090574⟩⟩,
      ⟨⟨true,85335968799⟩,⟨true,85137052372⟩⟩, ⟨⟨false,8244522468⟩,⟨false,8272918629⟩⟩,
      ⟨⟨true,798096981⟩,⟨true,794275405⟩⟩, ⟨⟨false,82255826⟩,⟨false,82746537⟩⟩,
      ⟨⟨true,8496740⟩,⟨true,8434262⟩⟩, ⟨⟨false,903631⟩,⟨false,911479⟩⟩,
      ⟨⟨true,96644⟩,⟨true,95609⟩⟩, ⟨⟨false,10434⟩,⟨false,10619⟩⟩,
      ⟨⟨true,1177⟩,⟨true,1095⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65459619995861⟩,⟨false,65575250518484⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z19D
