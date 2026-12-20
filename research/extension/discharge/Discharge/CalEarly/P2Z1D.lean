import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z1D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526501842772⟩
def d1 : SN := ⟨false,220898157546⟩
def BA : BandData :=
    ⟨⟨true,3883483043878⟩, 130232387557,
    ![⟨⟨false,1096079474439⟩,⟨false,1096546598783⟩⟩,
      ⟨⟨true,62433803333⟩,⟨true,62269380865⟩⟩, ⟨⟨false,6372932463⟩,⟨false,6392774102⟩⟩,
      ⟨⟨true,528532712⟩,⟨true,525877220⟩⟩, ⟨⟨false,57169970⟩,⟨false,57481362⟩⟩,
      ⟨⟨true,5250167⟩,⟨true,5210446⟩⟩, ⟨⟨false,584719⟩,⟨false,589445⟩⟩,
      ⟨⟨true,56486⟩,⟨true,55792⟩⟩, ⟨⟨false,6341⟩,⟨false,6532⟩⟩, ⟨⟨true,699⟩,⟨true,562⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280812516⟩,⟨false,1099742491501⟩⟩,
      ⟨⟨true,62698373610⟩,⟨true,62533324910⟩⟩, ⟨⟨false,6401623537⟩,⟨false,6421555642⟩⟩,
      ⟨⟨true,531161618⟩,⟨true,528492672⟩⟩, ⟨⟨false,57463477⟩,⟨false,57776541⟩⟩,
      ⟨⟨true,5278427⟩,⟨true,5238481⟩⟩, ⟨⟨false,587929⟩,⟨false,592682⟩⟩,
      ⟨⟨true,56805⟩,⟨true,56108⟩⟩, ⟨⟨false,6377⟩,⟨false,6569⟩⟩, ⟨⟨true,702⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3883483043878⟩, 133109958370,
    ![⟨⟨false,1095000313811⟩,⟨false,1095804965446⟩⟩,
      ⟨⟨true,84750332251⟩,⟨true,84550428094⟩⟩, ⟨⟨false,8183428368⟩,⟨false,8211969268⟩⟩,
      ⟨⟨true,791190487⟩,⟨true,787350832⟩⟩, ⟨⟨false,81511816⟩,⟨false,82004596⟩⟩,
      ⟨⟨true,8413138⟩,⟨true,8350428⟩⟩, ⟨⟨false,894436⟩,⟨false,902309⟩⟩,
      ⟨⟨true,95605⟩,⟨true,94567⟩⟩, ⟨⟨false,10318⟩,⟨false,10503⟩⟩,
      ⟨⟨true,1164⟩,⟨true,1081⟩⟩, ⟨⟨false,97⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099112019731⟩,⟨false,1099911381108⟩⟩,
      ⟨⟨true,85146463506⟩,⟨true,84945665443⟩⟩, ⟨⟨false,8224347249⟩,⟨false,8253033417⟩⟩,
      ⟨⟨true,795403781⟩,⟨true,791543115⟩⟩, ⟨⟨false,81960890⟩,⟨false,82456498⟩⟩,
      ⟨⟨true,8461008⟩,⟨true,8397925⟩⟩, ⟨⟨false,899631⟩,⟨false,907551⟩⟩,
      ⟨⟨true,96170⟩,⟨true,95127⟩⟩, ⟨⟨false,10380⟩,⟨false,10567⟩⟩,
      ⟨⟨true,1171⟩,⟨true,1088⟩⟩, ⟨⟨false,98⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64209350099447⟩,⟨false,64322555129653⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z1D
