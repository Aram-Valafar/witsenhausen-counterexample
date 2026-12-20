import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z64D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553656751935⟩
def d1 : SN := ⟨false,233413634895⟩
def BA : BandData :=
    ⟨⟨true,4138386054056⟩, 133223805796,
    ![⟨⟨false,1095092610297⟩,⟨false,1095646682030⟩⟩,
      ⟨⟨true,85347082916⟩,⟨true,85186371475⟩⟩, ⟨⟨false,8251967089⟩,⟨false,8274608764⟩⟩,
      ⟨⟨true,799705124⟩,⟨true,796665311⟩⟩, ⟨⟨false,82536132⟩,⟨false,82920559⟩⟩,
      ⟨⟨true,8526042⟩,⟨true,8477496⟩⟩, ⟨⟨false,908651⟩,⟨false,914727⟩⟩,
      ⟨⟨true,97127⟩,⟨true,96266⟩⟩, ⟨⟨false,10487⟩,⟨false,10706⟩⟩,
      ⟨⟨true,1215⟩,⟨true,1071⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099237696072⟩,⟨false,1099785627744⟩⟩,
      ⟨⟨true,85747589929⟩,⟨true,85586178057⟩⟩, ⟨⟨false,8293389583⟩,⟨false,8316142832⟩⟩,
      ⟨⟨true,803976119⟩,⟨true,800920286⟩⟩, ⟨⟨false,82992237⟩,⟨false,83378791⟩⟩,
      ⟨⟨true,8574673⟩,⟨true,8525847⟩⟩, ⟨⟨false,913946⟩,⟨false,920056⟩⟩,
      ⟨⟨true,97703⟩,⟨true,96840⟩⟩, ⟨⟨false,10550⟩,⟨false,10771⟩⟩,
      ⟨⟨true,1222⟩,⟨true,1078⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4138386054056⟩, 131115638488,
    ![⟨⟨false,1093816926379⟩,⟨false,1095967236312⟩⟩,
      ⟨⟨true,95602495218⟩,⟨true,95238800211⟩⟩, ⟨⟨false,9192014988⟩,⟨false,9241420226⟩⟩,
      ⟨⟨true,916596821⟩,⟨true,910253793⟩⟩, ⟨⟨false,92989547⟩,⟨false,93778928⟩⟩,
      ⟨⟨true,9714109⟩,⟨true,9617365⟩⟩, ⟨⟨false,1011776⟩,⟨false,1023541⟩⟩,
      ⟨⟨true,108626⟩,⟨true,107160⟩⟩, ⟨⟨false,11460⟩,⟨false,11688⟩⟩,
      ⟨⟨true,1284⟩,⟨true,1204⟩⟩, ⟨⟨false,111⟩,⟨false,175⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩],
    ![⟨⟨false,1098439297283⟩,⟨false,1100585005111⟩⟩,
      ⟨⟨true,96061303375⟩,⟨true,95695835533⟩⟩, ⟨⟨false,9238707164⟩,⟨false,9288366801⟩⟩,
      ⟨⟨true,921460159⟩,⟨true,915083167⟩⟩, ⟨⟨false,93497644⟩,⟨false,94291381⟩⟩,
      ⟨⟨true,9768484⟩,⟨true,9671194⟩⟩, ⟨⟨false,1017544⟩,⟨false,1029377⟩⟩,
      ⟨⟨true,109255⟩,⟨true,107780⟩⟩, ⟨⟨false,11528⟩,⟨false,11756⟩⟩,
      ⟨⟨true,1292⟩,⟨true,1211⟩⟩, ⟨⟨false,112⟩,⟨false,176⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩,
      ⟨⟨true,20⟩,⟨false,41⟩⟩, ⟨⟨true,31⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,611359333913914⟩,⟨false,613440883336051⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z64D
