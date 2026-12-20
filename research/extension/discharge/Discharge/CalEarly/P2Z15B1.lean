import Discharge.CalEarly.P2Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z15B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z15D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14601580095079⟩,⟨false,14603659972136⟩⟩
private def halfA : Iv := ⟨⟨false,3794638012761⟩,⟨false,3794686125236⟩⟩
private def midB : Iv := ⟨⟨false,22402576353556⟩,⟨false,22404772597428⟩⟩
private def halfB : Iv := ⟨⟨false,4006358245711⟩,⟨false,4006426500062⟩⟩
private def midDiff : Iv := ⟨⟨true,7801112625296⟩,⟨true,7800996258475⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885205621199⟩,⟨true,3885146164361⟩⟩,
    ⟨⟨false,129386697676⟩,⟨false,129387131480⟩⟩, ⟨⟨false,814450150⟩,⟨false,814548275⟩⟩,
    ⟨⟨true,15760787⟩,⟨true,15759752⟩⟩, ⟨⟨true,770846⟩,⟨true,770778⟩⟩,
    ⟨⟨false,15062⟩,⟨false,15068⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885143433720⟩,⟨false,3885208384340⟩⟩,
    ⟨⟨false,131920819865⟩,⟨false,131921820146⟩⟩, ⟨⟨false,1167170137⟩,⟨false,1167268051⟩⟩,
    ⟨⟨true,13629264⟩,⟨true,13629120⟩⟩, ⟨⟨true,1035868⟩,⟨true,1035769⟩⟩,
    ⟨⟨false,10995⟩,⟨false,10999⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1143683470611⟩,⟨false,1144006666772⟩⟩, [
        ⟨⟨false,1137540938277⟩,⟨false,1137867750701⟩⟩,
        ⟨⟨true,117720738714⟩,⟨true,117617231256⟩⟩,
        ⟨⟨false,12238317616⟩,⟨false,12256887860⟩⟩, ⟨⟨true,1284087294⟩,⟨true,1281269399⟩⟩,
        ⟨⟨false,134937356⟩,⟨false,135332189⟩⟩, ⟨⟨true,14344729⟩,⟨true,14291857⟩⟩,
        ⟨⟨false,1521905⟩,⟨false,1528813⟩⟩, ⟨⟨true,163793⟩,⟨true,162882⟩⟩,
        ⟨⟨false,17503⟩,⟨false,17647⟩⟩, ⟨⟨true,1928⟩,⟨true,1872⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1143683470611⟩,⟨false,1144006666772⟩⟩,
        ⟨⟨true,118363902183⟩,⟨true,118260331996⟩⟩,
        ⟨⟨false,12306048020⟩,⟨false,12324674212⟩⟩, ⟨⟨true,1291272619⟩,⟨true,1288443269⟩⟩,
        ⟨⟨false,135701314⟩,⟨false,136097993⟩⟩, ⟨⟨true,14426770⟩,⟨true,14373628⟩⟩,
        ⟨⟨false,1530704⟩,⟨false,1537643⟩⟩, ⟨⟨true,164747⟩,⟨true,163835⟩⟩,
        ⟨⟨false,17608⟩,⟨false,17751⟩⟩, ⟨⟨true,1940⟩,⟨true,1880⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1935179794924⟩,⟨false,1935676245440⟩⟩, [
        ⟨⟨false,1926806001515⟩,⟨false,1927308158396⟩⟩,
        ⟨⟨true,176681051692⟩,⟨true,176515690740⟩⟩,
        ⟨⟨false,16687803295⟩,⟨false,16715089403⟩⟩, ⟨⟨true,1625160532⟩,⟨true,1621340491⟩⟩,
        ⟨⟨false,161213708⟩,⟨false,161714036⟩⟩, ⟨⟨true,16406244⟩,⟨true,16342760⟩⟩,
        ⟨⟨false,1683458⟩,⟨false,1691430⟩⟩, ⟨⟨true,176742⟩,⟨true,175704⟩⟩,
        ⟨⟨false,18509⟩,⟨false,18706⟩⟩, ⟨⟨true,2037⟩,⟨true,1930⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1935179794924⟩,⟨false,1935676245440⟩⟩,
        ⟨⟨true,177494764115⟩,⟨true,177329329057⟩⟩,
        ⟨⟨false,16768710987⟩,⟨false,16796068099⟩⟩, ⟨⟨true,1633376750⟩,⟨true,1629542900⟩⟩,
        ⟨⟨false,162058695⟩,⟨false,162561154⟩⟩, ⟨⟨true,16494754⟩,⟨true,16430968⟩⟩,
        ⟨⟨false,1692773⟩,⟨false,1700776⟩⟩, ⟨⟨true,177739⟩,⟨true,176697⟩⟩,
        ⟨⟨false,18617⟩,⟨false,18814⟩⟩, ⟨⟨true,2049⟩,⟨true,1939⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2466910058367⟩,⟨false,2467489343558⟩⟩, [
        ⟨⟨false,2457962529830⟩,⟨false,2458548422836⟩⟩,
        ⟨⟨true,200968486499⟩,⟨true,200766171738⟩⟩,
        ⟨⟨false,17831921973⟩,⟨false,17862720303⟩⟩, ⟨⟨true,1680989532⟩,⟨true,1676903726⟩⟩,
        ⟨⟨false,163979889⟩,⟨false,164498674⟩⟩, ⟨⟨true,16548105⟩,⟨true,16483365⟩⟩,
        ⟨⟨false,1690713⟩,⟨false,1698803⟩⟩, ⟨⟨true,177152⟩,⟨true,176063⟩⟩,
        ⟨⟨false,18509⟩,⟨false,18754⟩⟩, ⟨⟨true,2069⟩,⟨true,1914⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2466910058367⟩,⟨false,2467489343558⟩⟩,
        ⟨⟨true,201810067646⟩,⟨true,201607672690⟩⟩,
        ⟨⟨false,17914216798⟩,⟨false,17945089095⟩⟩, ⟨⟨true,1689276561⟩,⟨true,1685176653⟩⟩,
        ⟨⟨false,164828523⟩,⟨false,165349465⟩⟩, ⟨⟨true,16636808⟩,⟨true,16571766⟩⟩,
        ⟨⟨false,1700042⟩,⟨false,1708157⟩⟩, ⟨⟨true,178149⟩,⟨true,177056⟩⟩,
        ⟨⟨false,18617⟩,⟨false,18862⟩⟩, ⟨⟨true,2081⟩,⟨true,1923⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2813673445564⟩,⟨false,2814285069196⟩⟩, [
        ⟨⟨false,2804666227989⟩,⟨false,2805284624812⟩⟩,
        ⟨⟨true,206709727713⟩,⟨true,206485052989⟩⟩,
        ⟨⟨false,17950650821⟩,⟨false,17982383397⟩⟩, ⟨⟨true,1683753659⟩,⟨true,1679634507⟩⟩,
        ⟨⟨false,164046338⟩,⟨false,164566310⟩⟩, ⟨⟨true,16549843⟩,⟨true,16485025⟩⟩,
        ⟨⟨false,1690736⟩,⟨false,1698874⟩⟩, ⟨⟨true,177184⟩,⟨true,176047⟩⟩,
        ⟨⟨false,18493⟩,⟨false,18786⟩⟩, ⟨⟨true,2101⟩,⟨true,1898⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2813673445564⟩,⟨false,2814285069196⟩⟩,
        ⟨⟨true,207552684279⟩,⟨true,207327926383⟩⟩,
        ⟨⟨false,18032979048⟩,⟨false,18064785841⟩⟩, ⟨⟨true,1692041541⟩,⟨true,1687908279⟩⟩,
        ⟨⟨false,164894995⟩,⟨false,165417121⟩⟩, ⟨⟨true,16638547⟩,⟨true,16573427⟩⟩,
        ⟨⟨false,1700065⟩,⟨false,1708228⟩⟩, ⟨⟨true,178181⟩,⟨true,177040⟩⟩,
        ⟨⟨false,18601⟩,⟨false,18894⟩⟩, ⟨⟨true,2113⟩,⟨true,1907⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3033186409153⟩,⟨false,3033819325325⟩⟩, [
        ⟨⟨false,3024153245025⟩,⟨false,3024793051091⟩⟩,
        ⟨⟨true,203902272521⟩,⟨true,203663716913⟩⟩,
        ⟨⟨false,18002225381⟩,⟨false,18034349385⟩⟩, ⟨⟨true,1682671831⟩,⟨true,1678540105⟩⟩,
        ⟨⟨false,164070705⟩,⟨false,164591121⟩⟩, ⟨⟨true,16549288⟩,⟨true,16484414⟩⟩,
        ⟨⟨false,1690731⟩,⟨false,1698917⟩⟩, ⟨⟨true,177200⟩,⟨true,176015⟩⟩,
        ⟨⟨false,18477⟩,⟨false,18818⟩⟩, ⟨⟨true,2117⟩,⟨true,1866⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3033186409153⟩,⟨false,3033819325325⟩⟩,
        ⟨⟨true,204744683322⟩,⟨true,204506047819⟩⟩,
        ⟨⟨false,18084565874⟩,⟨false,18116764158⟩⟩, ⟨⟨true,1690959428⟩,⟨true,1686813581⟩⟩,
        ⟨⟨false,164919369⟩,⟨false,165441939⟩⟩, ⟨⟨true,16637992⟩,⟨true,16572816⟩⟩,
        ⟨⟨false,1700060⟩,⟨false,1708271⟩⟩, ⟨⟨true,178197⟩,⟨true,177008⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18926⟩⟩, ⟨⟨true,2129⟩,⟨true,1875⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3168073284080⟩,⟨false,3168730250949⟩⟩, [
        ⟨⟨false,3158914156484⟩,⟨false,3159578319635⟩⟩,
        ⟨⟨true,198198682626⟩,⟨true,197951249174⟩⟩,
        ⟨⟨false,18253373634⟩,⟨false,18286171109⟩⟩, ⟨⟨true,1671204862⟩,⟨true,1667026534⟩⟩,
        ⟨⟨false,164611311⟩,⟨false,165134874⟩⟩, ⟨⟨true,16523102⟩,⟨true,16457995⟩⟩,
        ⟨⟨false,1692009⟩,⟨false,1700253⟩⟩, ⟨⟨true,177158⟩,⟨true,175925⟩⟩,
        ⟨⟨false,18461⟩,⟨false,18850⟩⟩, ⟨⟨true,2133⟩,⟨true,1834⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3168073284080⟩,⟨false,3168730250949⟩⟩,
        ⟨⟨true,199035340946⟩,⟨true,198787835733⟩⟩,
        ⟨⟨false,18335985455⟩,⟨false,18368857056⟩⟩, ⟨⟨true,1679479318⟩,⟨true,1675286834⟩⟩,
        ⟨⟨false,165460626⟩,⟨false,165986345⟩⟩, ⟨⟨true,16611772⟩,⟨true,16546363⟩⟩,
        ⟨⟨false,1701338⟩,⟨false,1709608⟩⟩, ⟨⟨true,178155⟩,⟨true,176918⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18958⟩⟩, ⟨⟨true,2145⟩,⟨true,1843⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3248532963369⟩,⟨false,3249210927643⟩⟩, [
        ⟨⟨false,3239162086249⟩,⟨false,3239847543989⟩⟩,
        ⟨⟨true,192418119676⟩,⟨true,192164884386⟩⟩,
        ⟨⟨false,18675611823⟩,⟨false,18709160603⟩⟩, ⟨⟨true,1639936322⟩,⟨true,1635681135⟩⟩,
        ⟨⟨false,166957427⟩,⟨false,167488802⟩⟩, ⟨⟨true,16344874⟩,⟨true,16278965⟩⟩,
        ⟨⟨false,1705693⟩,⟨false,1714046⟩⟩, ⟨⟨true,176116⟩,⟨true,174830⟩⟩,
        ⟨⟨false,18521⟩,⟨false,18958⟩⟩, ⟨⟨true,2148⟩,⟨true,1801⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3248532963369⟩,⟨false,3249210927643⟩⟩,
        ⟨⟨true,193239097823⟩,⟨true,192985799464⟩⟩,
        ⟨⟨false,18759400374⟩,⟨false,18793023276⟩⟩, ⟨⟨true,1648121359⟩,⟨true,1643851953⟩⟩,
        ⟨⟨false,167813614⟩,⟨false,168347162⟩⟩, ⟨⟨true,16433009⟩,⟨true,16366797⟩⟩,
        ⟨⟨false,1715065⟩,⟨false,1723443⟩⟩, ⟨⟨true,177110⟩,⟨true,175821⟩⟩,
        ⟨⟨false,18629⟩,⟨false,19066⟩⟩, ⟨⟨true,2160⟩,⟨true,1810⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3295122236705⟩,⟨false,3295816274133⟩⟩, [
        ⟨⟨false,3285508050501⟩,⟨false,3286209794354⟩⟩,
        ⟨⟨true,187694783020⟩,⟨true,187437715541⟩⟩,
        ⟨⟨false,19160370963⟩,⟨false,19194596674⟩⟩, ⟨⟨true,1589832740⟩,⟨true,1585481100⟩⟩,
        ⟨⟨false,172172164⟩,⟨false,172716174⟩⟩, ⟨⟨true,15798474⟩,⟨true,15730873⟩⟩,
        ⟨⟨false,1763309⟩,⟨false,1771905⟩⟩, ⟨⟨true,170021⟩,⟨true,168663⟩⟩,
        ⟨⟨false,19149⟩,⟨false,19639⟩⟩, ⟨⟨true,2101⟩,⟨true,1706⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3295122236705⟩,⟨false,3295816274133⟩⟩,
        ⟨⟨true,188490613750⟩,⟨true,188233489181⟩⟩,
        ⟨⟨false,19246776946⟩,⟨false,19281077430⟩⟩, ⟨⟨true,1597743473⟩,⟨true,1593377437⟩⟩,
        ⟨⟨false,173057283⟩,⟨false,173603504⟩⟩, ⟨⟨true,15883542⟩,⟨true,15815630⟩⟩,
        ⟨⟨false,1773010⟩,⟨false,1781629⟩⟩, ⟨⟨true,170981⟩,⟨true,169619⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19751⟩⟩, ⟨⟨true,2113⟩,⟨true,1715⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3060243722730⟩,⟨false,3061537952389⟩⟩, [
        ⟨⟨false,3043027860903⟩,⟨false,3044329668970⟩⟩,
        ⟨⟨true,322418410790⟩,⟨true,322060862797⟩⟩,
        ⟨⟨false,34293388482⟩,⟨false,34356369341⟩⟩, ⟨⟨true,3682655357⟩,⟨true,3673079560⟩⟩,
        ⟨⟨false,395632490⟩,⟨false,396986343⟩⟩, ⟨⟨true,43026438⟩,⟨true,42842965⟩⟩,
        ⟨⟨false,4663046⟩,⟨false,4687266⟩⟩, ⟨⟨true,513113⟩,⟨true,509947⟩⟩,
        ⟨⟨false,56004⟩,⟨false,56439⟩⟩, ⟨⟨true,6253⟩,⟨true,6161⟩⟩,
        ⟨⟨false,661⟩,⟨false,715⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3060243722730⟩,⟨false,3061537952389⟩⟩,
        ⟨⟨true,324263026416⟩,⟨true,323904867831⟩⟩,
        ⟨⟨false,34492014946⟩,⟨false,34555223109⟩⟩, ⟨⟨true,3704208265⟩,⟨true,3694589446⟩⟩,
        ⟨⟨false,397973718⟩,⟨false,399334350⟩⟩, ⟨⟨true,43283470⟩,⟨true,43099016⟩⟩,
        ⟨⟨false,4691173⟩,⟨false,4715529⟩⟩, ⟨⟨true,516234⟩,⟨true,513049⟩⟩,
        ⟨⟨false,56347⟩,⟨false,56786⟩⟩, ⟨⟨true,6288⟩,⟨true,6198⟩⟩,
        ⟨⟨false,663⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4672132304868⟩,⟨false,4673993676633⟩⟩, [
        ⟨⟨false,4650113247346⟩,⟨false,4651985957506⟩⟩,
        ⟨⟨true,445911496608⟩,⟨true,445393229837⟩⟩,
        ⟨⟨false,43869907186⟩,⟨false,43955198066⟩⟩, ⟨⟨true,4437083538⟩,⟨true,4424925704⟩⟩,
        ⟨⟨false,455267914⟩,⟨false,456897146⟩⟩, ⟨⟨true,47829594⟩,⟨true,47618011⟩⟩,
        ⟨⟨false,5048681⟩,⟨false,5075719⟩⟩, ⟨⟨true,544793⟩,⟨true,541320⟩⟩,
        ⟨⟨false,58558⟩,⟨false,59059⟩⟩, ⟨⟨true,6492⟩,⟨true,6350⟩⟩,
        ⟨⟨false,657⟩,⟨false,760⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4672132304868⟩,⟨false,4673993676633⟩⟩,
        ⟨⟨true,448133342141⟩,⟨true,447614340138⟩⟩,
        ⟨⟨false,44098445941⟩,⟨false,44184009447⟩⟩, ⟨⟨true,4461038259⟩,⟨true,4448830757⟩⟩,
        ⟨⟨false,457802592⟩,⟨false,459439396⟩⟩, ⟨⟨true,48102456⟩,⟨true,47889813⟩⟩,
        ⟨⟨false,5078101⟩,⟨false,5105278⟩⟩, ⟨⟨true,548022⟩,⟨true,544528⟩⟩,
        ⟨⟨false,58910⟩,⟨false,59414⟩⟩, ⟨⟨true,6527⟩,⟨true,6388⟩⟩,
        ⟨⟨false,659⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5493499070206⟩,⟨false,5495591669580⟩⟩, [
        ⟨⟨false,5470527393039⟩,⟨false,5472632660406⟩⟩,
        ⟨⟨true,484850356353⟩,⟨true,484260888851⟩⟩,
        ⟨⟨false,45769215879⟩,⟨false,45861250109⟩⟩, ⟨⟨true,4532951323⟩,⟨true,4520275545⟩⟩,
        ⟨⟨false,460165788⟩,⟨false,461831689⟩⟩, ⟨⟨true,48088570⟩,⟨true,47874463⟩⟩,
        ⟨⟨false,5062310⟩,⟨false,5089548⟩⟩, ⟨⟨true,545562⟩,⟨true,542032⟩⟩,
        ⟨⟨false,58577⟩,⟨false,59127⟩⟩, ⟨⟨true,6524⟩,⟨true,6334⟩⟩,
        ⟨⟨false,641⟩,⟨false,792⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5493499070206⟩,⟨false,5495591669580⟩⟩,
        ⟨⟨true,487120051469⟩,⟨true,486529822690⟩⟩,
        ⟨⟨false,46000211233⟩,⟨false,46092524515⟩⟩, ⟨⟨true,4557035305⟩,⟨true,4544309235⟩⟩,
        ⟨⟨false,462707312⟩,⟨false,464380831⟩⟩, ⟨⟨true,48361805⟩,⟨true,48146636⟩⟩,
        ⟨⟨false,5091748⟩,⟨false,5119127⟩⟩, ⟨⟨true,548793⟩,⟨true,545241⟩⟩,
        ⟨⟨false,58929⟩,⟨false,59482⟩⟩, ⟨⟨true,6559⟩,⟨true,6372⟩⟩,
        ⟨⟨false,643⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5898412565408⟩,⟨false,5900590972218⟩⟩, [
        ⟨⟨false,5875362235642⟩,⟨false,5877553514399⟩⟩,
        ⟨⟨true,492062445506⟩,⟨true,491441510024⟩⟩,
        ⟨⟨false,45925619183⟩,⟨false,46019001802⟩⟩, ⟨⟨true,4536741872⟩,⟨true,4524016370⟩⟩,
        ⟨⟨false,460260051⟩,⟨false,461927754⟩⟩, ⟨⟨true,48091109⟩,⟨true,47876902⟩⟩,
        ⟨⟨false,5062357⟩,⟨false,5089643⟩⟩, ⟨⟨true,545594⟩,⟨true,542016⟩⟩,
        ⟨⟨false,58561⟩,⟨false,59159⟩⟩, ⟨⟨true,6556⟩,⟨true,6318⟩⟩,
        ⟨⟨false,625⟩,⟨false,824⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5898412565408⟩,⟨false,5900590972218⟩⟩,
        ⟨⟨true,494334026198⟩,⟨true,493712324567⟩⟩,
        ⟨⟨false,46156661936⟩,⟨false,46250323987⟩⟩, ⟨⟨true,4560827109⟩,⟨true,4548051295⟩⟩,
        ⟨⟨false,462801610⟩,⟨false,464476929⟩⟩, ⟨⟨true,48364345⟩,⟨true,48149076⟩⟩,
        ⟨⟨false,5091795⟩,⟨false,5119222⟩⟩, ⟨⟨true,548825⟩,⟨true,545225⟩⟩,
        ⟨⟨false,58913⟩,⟨false,59514⟩⟩, ⟨⟨true,6591⟩,⟨true,6356⟩⟩,
        ⟨⟨false,627⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6091517785206⟩,⟨false,6093738304553⟩⟩, [
        ⟨⟨false,6068446121541⟩,⟨false,6070679630361⟩⟩,
        ⟨⟨true,489726860282⟩,⟨true,489091801286⟩⟩,
        ⟨⟨false,45967990600⟩,⟨false,46061720906⟩⟩, ⟨⟨true,4535856195⟩,⟨true,4523119894⟩⟩,
        ⟨⟨false,460280031⟩,⟨false,461948116⟩⟩, ⟨⟨true,48090657⟩,⟨true,47876395⟩⟩,
        ⟨⟨false,5062349⟩,⟨false,5089683⟩⟩, ⟨⟨true,545611⟩,⟨true,541985⟩⟩,
        ⟨⟨false,58545⟩,⟨false,59191⟩⟩, ⟨⟨true,6573⟩,⟨true,6287⟩⟩,
        ⟨⟨false,609⟩,⟨false,856⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6091517785206⟩,⟨false,6093738304553⟩⟩,
        ⟨⟨true,491997994048⟩,⟨true,491362171561⟩⟩,
        ⟨⟨false,46199043437⟩,⟨false,46293053182⟩⟩, ⟨⟨true,4559941194⟩,⟨true,4547154577⟩⟩,
        ⟨⟨false,462821596⟩,⟨false,464497297⟩⟩, ⟨⟨true,48363892⟩,⟨true,48148569⟩⟩,
        ⟨⟨false,5091787⟩,⟨false,5119262⟩⟩, ⟨⟨true,548842⟩,⟨true,545194⟩⟩,
        ⟨⟨false,58897⟩,⟨false,59546⟩⟩, ⟨⟨true,6608⟩,⟨true,6325⟩⟩,
        ⟨⟨false,611⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6180607509342⟩,⟨false,6182856686830⟩⟩, [
        ⟨⟨false,6157452738437⟩,⟨false,6159715138158⟩⟩,
        ⟨⟨true,485964535854⟩,⟨true,485322958080⟩⟩,
        ⟨⟨false,46133626423⟩,⟨false,46227868732⟩⟩, ⟨⟨true,4528280443⟩,⟨true,4515511470⟩⟩,
        ⟨⟨false,460638500⟩,⟨false,462308764⟩⟩, ⟨⟨true,48073200⟩,⟨true,47858767⟩⟩,
        ⟨⟨false,5063200⟩,⟨false,5090586⟩⟩, ⟨⟨true,545589⟩,⟨true,541914⟩⟩,
        ⟨⟨false,58529⟩,⟨false,59223⟩⟩, ⟨⟨true,6589⟩,⟨true,6255⟩⟩,
        ⟨⟨false,593⟩,⟨false,888⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6180607509342⟩,⟨false,6182856686830⟩⟩,
        ⟨⟨true,488231868903⟩,⟨true,487589532611⟩⟩,
        ⟨⟨false,46364859195⟩,⟨false,46459380849⟩⟩, ⟨⟨true,4552356673⟩,⟨true,4539537372⟩⟩,
        ⟨⟨false,463180502⟩,⟨false,464858383⟩⟩, ⟨⟨true,48346412⟩,⟨true,48130919⟩⟩,
        ⟨⟨false,5092639⟩,⟨false,5120166⟩⟩, ⟨⟨true,548820⟩,⟨true,545123⟩⟩,
        ⟨⟨false,58881⟩,⟨false,59578⟩⟩, ⟨⟨true,6624⟩,⟨true,6293⟩⟩,
        ⟨⟨false,595⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6220370926343⟩,⟨false,6222637089990⟩⟩, [
        ⟨⟨false,6197109533172⟩,⟨false,6199389082983⟩⟩,
        ⟨⟨true,483081392421⟩,⟨true,482436697537⟩⟩,
        ⟨⟨false,46346193120⟩,⟨false,46440859218⟩⟩, ⟨⟨true,4512386363⟩,⟨true,4499572862⟩⟩,
        ⟨⟨false,461843326⟩,⟨false,463517888⟩⟩, ⟨⟨true,47980691⟩,⟨true,47765801⟩⟩,
        ⟨⟨false,5070374⟩,⟨false,5097842⟩⟩, ⟨⟨true,545048⟩,⟨true,541322⟩⟩,
        ⟨⟨false,58549⟩,⟨false,59291⟩⟩, ⟨⟨true,6605⟩,⟨true,6223⟩⟩,
        ⟨⟨false,577⟩,⟨false,920⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6220370926343⟩,⟨false,6222637089990⟩⟩,
        ⟨⟨true,485340753289⟩,⟨true,484695304714⟩⟩,
        ⟨⟨false,46578030227⟩,⟨false,46672975781⟩⟩, ⟨⟨true,4536416176⟩,⟨true,4523552306⟩⟩,
        ⟨⟨false,464388939⟩,⟨false,466071126⟩⟩, ⟨⟨true,48253618⟩,⟨true,48037669⟩⟩,
        ⟨⟨false,5099834⟩,⟨false,5127443⟩⟩, ⟨⟨true,548277⟩,⟨true,544527⟩⟩,
        ⟨⟨false,58901⟩,⟨false,59646⟩⟩, ⟨⟨true,6640⟩,⟨true,6261⟩⟩,
        ⟨⟨false,579⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6237540604796⟩,⟨false,6239815947249⟩⟩, [
        ⟨⟨false,6214186940114⟩,⟨false,6216475751597⟩⟩,
        ⟨⟨true,481315899439⟩,⟨true,480669500482⟩⟩,
        ⟨⟨false,46530002161⟩,⟨false,46624949554⟩⟩, ⟨⟨true,4493113223⟩,⟨true,4480257985⟩⟩,
        ⟨⟨false,463878648⟩,⟨false,465558823⟩⟩, ⟨⟨true,47764248⟩,⟨true,47548618⟩⟩,
        ⟨⟨false,5093528⟩,⟨false,5121130⟩⟩, ⟨⟨true,542576⟩,⟨true,538788⟩⟩,
        ⟨⟨false,58796⟩,⟨false,59587⟩⟩, ⟨⟨true,6601⟩,⟨true,6171⟩⟩,
        ⟨⟨false,561⟩,⟨false,952⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6237540604796⟩,⟨false,6239815947249⟩⟩,
        ⟨⟨true,483565584370⟩,⟨true,482918435286⟩⟩,
        ⟨⟨false,46762861045⟩,⟨false,46858088285⟩⟩, ⟨⟨true,4517034362⟩,⟨true,4504128661⟩⟩,
        ⟨⟨false,466435899⟩,⟨false,468123716⟩⟩, ⟨⟨true,48035918⟩,⟨true,47819229⟩⟩,
        ⟨⟨false,5123126⟩,⟨false,5150868⟩⟩, ⟨⟨true,545788⟩,⟨true,541978⟩⟩,
        ⟨⟨false,59149⟩,⟨false,59943⟩⟩, ⟨⟨true,6636⟩,⟨true,6206⟩⟩,
        ⟨⟨false,563⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,771772584881⟩,⟨true,761200357691⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,771772584881⟩,⟨true,761200357691⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z15B1
