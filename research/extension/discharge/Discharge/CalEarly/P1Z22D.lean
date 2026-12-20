import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z22D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929462239122⟩
def d1 : SN := ⟨false,210879732470⟩
def BA : BandData :=
    ⟨⟨true,3705735646863⟩, 129121348477,
    ![⟨⟨false,1096669657775⟩,⟨false,1097187678838⟩⟩,
      ⟨⟨true,33798574727⟩,⟨true,33619518162⟩⟩, ⟨⟨false,5146446775⟩,⟨false,5164087115⟩⟩,
      ⟨⟨true,272255499⟩,⟨true,269655064⟩⟩, ⟨⟨false,42546216⟩,⟨false,42819872⟩⟩,
      ⟨⟨true,2624212⟩,⟨true,2584990⟩⟩, ⟨⟨false,415707⟩,⟨false,420036⟩⟩,
      ⟨⟨true,27648⟩,⟨true,26981⟩⟩, ⟨⟨false,4374⟩,⟨false,4520⟩⟩, ⟨⟨true,350⟩,⟨true,253⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255097135⟩,⟨false,1099768218283⟩⟩,
      ⟨⟨true,33934700767⟩,⟨true,33754999425⟩⟩, ⟨⟨false,5167802911⟩,⟨false,5185518613⟩⟩,
      ⟨⟨true,273568145⟩,⟨true,270953856⟩⟩, ⟨⟨false,42754922⟩,⟨false,43030152⟩⟩,
      ⟨⟨true,2638027⟩,⟨true,2598567⟩⟩, ⟨⟨false,417924⟩,⟨false,422277⟩⟩,
      ⟨⟨true,27802⟩,⟨true,27132⟩⟩, ⟨⟨false,4397⟩,⟨false,4544⟩⟩, ⟨⟨true,353⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705735646863⟩, 130266989306,
    ![⟨⟨false,1095804335349⟩,⟨false,1096802354141⟩⟩,
      ⟨⟨true,62801198513⟩,⟨true,62586924426⟩⟩, ⟨⟨false,6388433076⟩,⟨false,6416625631⟩⟩,
      ⟨⟨true,532262508⟩,⟨true,528536013⟩⟩, ⟨⟨false,57312570⟩,⟨false,57778744⟩⟩,
      ⟨⟨true,5291906⟩,⟨true,5231839⟩⟩, ⟨⟨false,585596⟩,⟨false,593066⟩⟩,
      ⟨⟨true,56952⟩,⟨true,55957⟩⟩, ⟨⟨false,6366⟩,⟨false,6542⟩⟩, ⟨⟨true,673⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099013687024⟩,⟨false,1100009794135⟩⟩,
      ⟨⟨true,63067562278⟩,⟨true,62852276360⟩⟩, ⟨⟨false,6417203760⟩,⟨false,6445548029⟩⟩,
      ⟨⟨true,534911404⟩,⟨true,531163107⟩⟩, ⟨⟨false,57606612⟩,⟨false,58075644⟩⟩,
      ⟨⟨true,5320404⟩,⟨true,5259955⟩⟩, ⟨⟨false,588806⟩,⟨false,596324⟩⟩,
      ⟨⟨true,57274⟩,⟨true,56272⟩⟩, ⟨⟨false,6403⟩,⟨false,6578⟩⟩, ⟨⟨true,677⟩,⟨true,599⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10927123539013⟩,⟨false,10952448178547⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z22D
