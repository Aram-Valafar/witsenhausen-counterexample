import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z48D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553657895038⟩
def d1 : SN := ⟨false,233285002870⟩
def BA : BandData :=
    ⟨⟨true,4136705551351⟩, 133190862930,
    ![⟨⟨false,1095101685827⟩,⟨false,1095654159864⟩⟩,
      ⟨⟨true,85191202839⟩,⟨true,85032002123⟩⟩, ⟨⟨false,8235616275⟩,⟨false,8257994913⟩⟩,
      ⟨⟨true,797454503⟩,⟨true,794452133⟩⟩, ⟨⟨false,82296742⟩,⟨false,82676093⟩⟩,
      ⟨⟨true,8495914⟩,⟨true,8448024⟩⟩, ⟨⟨false,905405⟩,⟨false,911396⟩⟩,
      ⟨⟨true,96724⟩,⟨true,95875⟩⟩, ⟨⟨false,10443⟩,⟨false,10662⟩⟩,
      ⟨⟨true,1210⟩,⟨true,1065⟩⟩, ⟨⟨false,76⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238445738⟩,⟨false,1099784877705⟩⟩,
      ⟨⟨true,85590591005⟩,⟨true,85430688703⟩⟩, ⟨⟨false,8276917690⟩,⟨false,8299407360⟩⟩,
      ⟨⟨true,801710488⟩,⟨true,798692226⟩⟩, ⟨⟨false,82751208⟩,⟨false,83132662⟩⟩,
      ⟨⟨true,8544344⟩,⟨true,8496180⟩⟩, ⟨⟨false,910674⟩,⟨false,916700⟩⟩,
      ⟨⟨true,97299⟩,⟨true,96445⟩⟩, ⟨⟨false,10507⟩,⟨false,10725⟩⟩,
      ⟨⟨true,1217⟩,⟨true,1072⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136705551351⟩, 132288279388,
    ![⟨⟨false,1093720780639⟩,⟨false,1095876216687⟩⟩,
      ⟨⟨true,96634788172⟩,⟨true,96267574178⟩⟩, ⟨⟨false,9377770144⟩,⟨false,9428105859⟩⟩,
      ⟨⟨true,943974366⟩,⟨true,937454120⟩⟩, ⟨⟨false,96635273⟩,⟨false,97454018⟩⟩,
      ⟨⟨true,10187506⟩,⟨true,10086271⟩⟩, ⟨⟨false,1070601⟩,⟨false,1083019⟩⟩,
      ⟨⟨true,115978⟩,⟨true,114421⟩⟩, ⟨⟨false,12348⟩,⟨false,12587⟩⟩,
      ⟨⟨true,1393⟩,⟨true,1312⟩⟩, ⟨⟨false,124⟩,⟨false,187⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098436731010⟩,⟨false,1100587576404⟩⟩,
      ⟨⟨true,97107320363⟩,⟨true,96738291717⟩⟩, ⟨⟨false,9426295562⟩,⟨false,9476894338⟩⟩,
      ⟨⟨true,949074938⟩,⟨true,942519233⟩⟩, ⟨⟨false,97172940⟩,⟨false,97996275⟩⟩,
      ⟨⟨true,10245566⟩,⟨true,10143749⟩⟩, ⟨⟨false,1076814⟩,⟨false,1089306⟩⟩,
      ⟨⟨true,116661⟩,⟨true,115095⟩⟩, ⟨⟨false,12421⟩,⟨false,12661⟩⟩,
      ⟨⟨true,1401⟩,⟨true,1320⟩⟩, ⟨⟨false,125⟩,⟨false,188⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,599411192869433⟩,⟨false,601451100987905⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z48D
