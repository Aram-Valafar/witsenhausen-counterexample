import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z4D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929390856544⟩
def d1 : SN := ⟨false,210778773482⟩
def BA : BandData :=
    ⟨⟨true,3703964495714⟩, 129082344804,
    ![⟨⟨false,1096790761876⟩,⟨false,1097077627942⟩⟩,
      ⟨⟨true,33349433902⟩,⟨true,33253065947⟩⟩, ⟨⟨false,5139034719⟩,⟨false,5149402242⟩⟩,
      ⟨⟨true,268349981⟩,⟨true,266803853⟩⟩, ⟨⟨false,42468857⟩,⟨false,42644187⟩⟩,
      ⟨⟨true,2584233⟩,⟨true,2558944⟩⟩, ⟨⟨false,414963⟩,⟨false,417961⟩⟩,
      ⟨⟨true,27205⟩,⟨true,26725⟩⟩, ⟨⟨false,4366⟩,⟨false,4495⟩⟩, ⟨⟨true,345⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369543846⟩,⟨false,1099653730070⟩⟩,
      ⟨⟨true,33483750767⟩,⟨true,33386969957⟩⟩, ⟨⟨false,5160339007⟩,⟨false,5170758761⟩⟩,
      ⟨⟨true,269643850⟩,⟨true,268088324⟩⟩, ⟨⟨false,42677066⟩,⟨false,42853543⟩⟩,
      ⟨⟨true,2597837⟩,⟨true,2572380⟩⟩, ⟨⟨false,417169⟩,⟨false,420189⟩⟩,
      ⟨⟨true,27354⟩,⟨true,26872⟩⟩, ⟨⟨false,4391⟩,⟨false,4520⟩⟩, ⟨⟨true,347⟩,⟨true,251⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3703964495714⟩, 130211329745,
    ![⟨⟨false,1095968020478⟩,⟨false,1096658406424⟩⟩,
      ⟨⟨true,62438207137⟩,⟨true,62303354880⟩⟩, ⟨⟨false,6373447812⟩,⟨false,6391863685⟩⟩,
      ⟨⟨true,528404902⟩,⟨true,525931721⟩⟩, ⟨⟨false,57138533⟩,⟨false,57457853⟩⟩,
      ⟨⟨true,5247532⟩,⟨true,5205627⟩⟩, ⟨⟨false,583686⟩,⟨false,589058⟩⟩,
      ⟨⟨true,56419⟩,⟨true,55679⟩⟩, ⟨⟨false,6345⟩,⟨false,6491⟩⟩, ⟨⟨true,666⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099166109042⟩,⟨false,1099857255122⟩⟩,
      ⟨⟨true,62702824802⟩,⟨true,62567214121⟩⟩, ⟨⟨false,6402113877⟩,⟨false,6420642625⟩⟩,
      ⟨⟨true,531033245⟩,⟨true,528543987⟩⟩, ⟨⟨false,57431445⟩,⟨false,57752917⟩⟩,
      ⟨⟨true,5275776⟩,⟨true,5233586⟩⟩, ⟨⟨false,586884⟩,⟨false,592293⟩⟩,
      ⟨⟨true,56737⟩,⟨true,55991⟩⟩, ⟨⟨false,6382⟩,⟨false,6528⟩⟩, ⟨⟨true,669⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10706377133110⟩,⟨false,10719846944775⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z4D
