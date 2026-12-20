import Discharge.CalEarly.P2Z71D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z71B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z71D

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

private def midA : Iv := ⟨⟨false,14834268847488⟩,⟨false,14836347870706⟩⟩
private def halfA : Iv := ⟨⟨false,3799965412829⟩,⟨false,3800013322354⟩⟩
private def midB : Iv := ⟨⟨false,22648188963212⟩,⟨false,22650383990995⟩⟩
private def halfB : Iv := ⟨⟨false,4013954702890⟩,⟨false,4014022797940⟩⟩
private def midDiff : Iv := ⟨⟨true,7814036120290⟩,⟨true,7813920115720⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891900381799⟩,⟨true,3891838187851⟩⟩,
    ⟨⟨false,129433875356⟩,⟨false,129434304500⟩⟩, ⟨⟨false,825422872⟩,⟨false,825520910⟩⟩,
    ⟨⟨true,15647107⟩,⟨true,15646079⟩⟩, ⟨⟨true,777950⟩,⟨true,777881⟩⟩,
    ⟨⟨false,14871⟩,⟨false,14877⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891839266483⟩,⟨false,3891899335624⟩⟩,
    ⟨⟨false,132031314847⟩,⟨false,132032310036⟩⟩, ⟨⟨false,1178111601⟩,⟨false,1178209437⟩⟩,
    ⟨⟨true,13615350⟩,⟨true,13615214⟩⟩, ⟨⟨true,1046263⟩,⟨true,1046165⟩⟩,
    ⟨⟨false,10907⟩,⟨false,10911⟩⟩, ⟨⟨false,1359⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1175643255625⟩,⟨false,1175978190306⟩⟩, [
        ⟨⟨false,1169322809652⟩,⟨false,1169661732599⟩⟩,
        ⟨⟨true,121070814473⟩,⟨true,120961009014⟩⟩,
        ⟨⟨false,12592160706⟩,⟨false,12611930813⟩⟩, ⟨⟨true,1321926375⟩,⟨true,1318923715⟩⟩,
        ⟨⟨false,138965939⟩,⟨false,139386693⟩⟩, ⟨⟨true,14781412⟩,⟨true,14725085⟩⟩,
        ⟨⟨false,1568727⟩,⟨false,1576075⟩⟩, ⟨⟨true,168931⟩,⟨true,167967⟩⟩,
        ⟨⟨false,18058⟩,⟨false,18207⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1175643255625⟩,⟨false,1175978190306⟩⟩,
        ⟨⟨true,121732900941⟩,⟨true,121623042350⟩⟩,
        ⟨⟨false,12661916667⟩,⟨false,12681744921⟩⟩, ⟨⟨true,1329330109⟩,⟨true,1326315407⟩⟩,
        ⟨⟨false,139753437⟩,⟨false,140176133⟩⟩, ⟨⟨true,14866023⟩,⟨true,14809412⟩⟩,
        ⟨⟨false,1577796⟩,⟨false,1585186⟩⟩, ⟨⟨true,169912⟩,⟨true,168946⟩⟩,
        ⟨⟨false,18165⟩,⟨false,18316⟩⟩, ⟨⟨true,2001⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1983028938767⟩,⟨false,1983542498337⟩⟩, [
        ⟨⟨false,1974429501117⟩,⟨false,1974949318140⟩⟩,
        ⟨⟨true,181254140658⟩,⟨true,181078955260⟩⟩,
        ⟨⟨false,17136524593⟩,⟨false,17165520922⟩⟩, ⟨⟨true,1670513924⟩,⟨true,1666450734⟩⟩,
        ⟨⟨false,165833696⟩,⟨false,166366015⟩⟩, ⟨⟨true,16890842⟩,⟨true,16823303⟩⟩,
        ⟨⟨false,1734094⟩,⟨false,1742565⟩⟩, ⟨⟨true,182198⟩,⟨true,181096⟩⟩,
        ⟨⟨false,19088⟩,⟨false,19294⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1983028938767⟩,⟨false,1983542498337⟩⟩,
        ⟨⟨true,182090522571⟩,⟨true,181915276700⟩⟩,
        ⟨⟨false,17219755313⟩,⟨false,17248825303⟩⟩, ⟨⟨true,1678972447⟩,⟨true,1674894759⟩⟩,
        ⟨⟨false,166704139⟩,⟨false,167238699⟩⟩, ⟨⟨true,16982080⟩,⟨true,16914221⟩⟩,
        ⟨⟨false,1743692⟩,⟨false,1752209⟩⟩, ⟨⟨true,183223⟩,⟨true,182117⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19405⟩⟩, ⟨⟨true,2110⟩,⟨true,2004⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2521236483821⟩,⟨false,2521835172768⟩⟩, [
        ⟨⟨false,2512055249716⟩,⟨false,2512661165782⟩⟩,
        ⟨⟨true,205860917474⟩,⟨true,205646841856⟩⟩,
        ⟨⟨false,18296597290⟩,⟨false,18329285056⟩⟩, ⟨⟨true,1727175181⟩,⟨true,1722833132⟩⟩,
        ⟨⟨false,168642716⟩,⟨false,169194369⟩⟩, ⟨⟨true,17035038⟩,⟨true,16966180⟩⟩,
        ⟨⟨false,1741474⟩,⟨false,1750062⟩⟩, ⟨⟨true,182614⟩,⟨true,181462⟩⟩,
        ⟨⟨false,19088⟩,⟨false,19342⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2521236483821⟩,⟨false,2521835172768⟩⟩,
        ⟨⟨true,206725580726⟩,⟨true,206511439596⟩⟩,
        ⟨⟨false,18381236764⟩,⟨false,18414001222⟩⟩, ⟨⟨true,1735705674⟩,⟨true,1731348821⟩⟩,
        ⟨⟨false,169516865⟩,⟨false,170070793⟩⟩, ⟨⟨true,17126473⟩,⟨true,17057294⟩⟩,
        ⟨⟨false,1751081⟩,⟨false,1759716⟩⟩, ⟨⟨true,183641⟩,⟨true,182483⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19453⟩⟩, ⟨⟨true,2142⟩,⟨true,1988⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2869478951256⟩,⟨false,2870110965244⟩⟩, [
        ⟨⟨false,2860237563882⟩,⟨false,2860876984994⟩⟩,
        ⟨⟨true,211639156186⟩,⟨true,211401687678⟩⟩,
        ⟨⟨false,18416221470⟩,⟨false,18449880146⟩⟩, ⟨⟨true,1729963827⟩,⟨true,1725587215⟩⟩,
        ⟨⟨false,168709792⟩,⟨false,169262668⟩⟩, ⟨⟨true,17036794⟩,⟨true,16967854⟩⟩,
        ⟨⟨false,1741497⟩,⟨false,1750134⟩⟩, ⟨⟨true,182646⟩,⟨true,181446⟩⟩,
        ⟨⟨false,19072⟩,⟨false,19374⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2869478951256⟩,⟨false,2870110965244⟩⟩,
        ⟨⟨true,212505206756⟩,⟨true,212267669873⟩⟩,
        ⟨⟨false,18500894671⟩,⟨false,18534630285⟩⟩, ⟨⟨true,1738495183⟩,⟨true,1734103758⟩⟩,
        ⟨⟨false,169583962⟩,⟨false,170139111⟩⟩, ⟨⟨true,17128229⟩,⟨true,17058970⟩⟩,
        ⟨⟨false,1751104⟩,⟨false,1759788⟩⟩, ⟨⟨true,183673⟩,⟨true,182467⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19485⟩⟩, ⟨⟨true,2174⟩,⟨true,1972⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3088185900760⟩,⟨false,3088839679823⟩⟩, [
        ⟨⟨false,3078918723464⟩,⟨false,3079580032965⟩⟩,
        ⟨⟨true,208847614069⟩,⟨true,208595742038⟩⟩,
        ⟨⟨false,18467470456⟩,⟨false,18501532063⟩⟩, ⟨⟨true,1728889266⟩,⟨true,1724499782⟩⟩,
        ⟨⟨false,168733989⟩,⟨false,169287317⟩⟩, ⟨⟨true,17036241⟩,⟨true,16967246⟩⟩,
        ⟨⟨false,1741491⟩,⟨false,1750177⟩⟩, ⟨⟨true,182662⟩,⟨true,181414⟩⟩,
        ⟨⟨false,19056⟩,⟨false,19406⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3088185900760⟩,⟨false,3088839679823⟩⟩,
        ⟨⟨true,209713122418⟩,⟨true,209461185324⟩⟩,
        ⟨⟨false,18552155839⟩,⟨false,18586294449⟩⟩, ⟨⟨true,1737420333⟩,⟨true,1733016037⟩⟩,
        ⟨⟨false,169608168⟩,⟨false,170163768⟩⟩, ⟨⟨true,17127676⟩,⟨true,17058362⟩⟩,
        ⟨⟨false,1751098⟩,⟨false,1759831⟩⟩, ⟨⟨true,183689⟩,⟨true,182435⟩⟩,
        ⟨⟨false,19166⟩,⟨false,19517⟩⟩, ⟨⟨true,2190⟩,⟨true,1940⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3221504209598⟩,⟨false,3222182137971⟩⟩, [
        ⟨⟨false,3212112588918⟩,⟨false,3212798365086⟩⟩,
        ⟨⟨true,203212054077⟩,⟨true,202951066859⟩⟩,
        ⟨⟨false,18715558784⟩,⟨false,18750314788⟩⟩, ⟨⟨true,1717564231⟩,⟨true,1713126915⟩⟩,
        ⟨⟨false,169267830⟩,⟨false,169824371⟩⟩, ⟨⟨true,17010386⟩,⟨true,16941153⟩⟩,
        ⟨⟨false,1742752⟩,⟨false,1751497⟩⟩, ⟨⟨true,182621⟩,⟨true,181324⟩⟩,
        ⟨⟨false,19040⟩,⟨false,19438⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3221504209598⟩,⟨false,3222182137971⟩⟩,
        ⟨⟨true,204071880558⟩,⟨true,203810836587⟩⟩,
        ⟨⟨false,18800512126⟩,⟨false,18835344984⟩⟩, ⟨⟨true,1726082319⟩,⟨true,1721630157⟩⟩,
        ⟨⟨false,170142655⟩,⟨false,170701468⟩⟩, ⟨⟨true,17101787⟩,⟨true,17032237⟩⟩,
        ⟨⟨false,1752360⟩,⟨false,1761151⟩⟩, ⟨⟨true,183647⟩,⟨true,182345⟩⟩,
        ⟨⟨false,19150⟩,⟨false,19549⟩⟩, ⟨⟨true,2206⟩,⟨true,1908⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3300386574221⟩,⟨false,3301085337537⟩⟩, [
        ⟨⟨false,3290787324651⟩,⟨false,3291494241554⟩⟩,
        ⟨⟨true,197544612680⟩,⟨true,197277741167⟩⟩,
        ⟨⟨false,19129551227⟩,⟨false,19165073035⟩⟩, ⟨⟨true,1686904619⟩,⟨true,1682388784⟩⟩,
        ⟨⟨false,171568431⟩,⟨false,172132928⟩⟩, ⟨⟨true,16835598⟩,⟨true,16765550⟩⟩,
        ⟨⟨false,1756171⟩,⟨false,1765028⟩⟩, ⟨⟨true,181600⟩,⟨true,180248⟩⟩,
        ⟨⟨false,19099⟩,⟨false,19545⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3300386574221⟩,⟨false,3301085337537⟩⟩,
        ⟨⟨true,198389063326⟩,⟨true,198122144040⟩⟩,
        ⟨⟨false,19215658539⟩,⟨false,19251257205⟩⟩, ⟨⟨true,1695335013⟩,⟨true,1690804267⟩⟩,
        ⟨⟨false,172449994⟩,⟨false,173016781⟩⟩, ⟨⟨true,16926477⟩,⟨true,16856110⟩⟩,
        ⟨⟨false,1765822⟩,⟨false,1774723⟩⟩, ⟨⟨true,182625⟩,⟨true,181268⟩⟩,
        ⟨⟨false,19209⟩,⟨false,19656⟩⟩, ⟨⟨true,2221⟩,⟨true,1875⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3345690194426⟩,⟨false,3346404745087⟩⟩, [
        ⟨⟨false,3335854243467⟩,⟨false,3336577166226⟩⟩,
        ⟨⟨true,192950705790⟩,⟨true,192679996007⟩⟩,
        ⟨⟨false,19601121972⟩,⟨false,19637325574⟩⟩, ⟨⟨true,1638154111⟩,⟨true,1633540792⟩⟩,
        ⟨⟨false,176643426⟩,⟨false,177220710⟩⟩, ⟨⟨true,16303724⟩,⟨true,16231966⟩⟩,
        ⟨⟨false,1812271⟩,⟨false,1821371⟩⟩, ⟨⟨true,175666⟩,⟨true,174244⟩⟩,
        ⟨⟨false,19711⟩,⟨false,20209⟩⟩, ⟨⟨true,2164⟩,⟨true,1765⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3345690194426⟩,⟨false,3346404745087⟩⟩,
        ⟨⟨true,193770686819⟩,⟨true,193499935836⟩⟩,
        ⟨⟨false,19689776699⟩,⟨false,19726057793⟩⟩, ⟨⟨true,1646317486⟩,⟨true,1641689071⟩⟩,
        ⟨⟨false,177553158⟩,⟨false,178132774⟩⟩, ⟨⟨true,16391610⟩,⟨true,16319530⟩⟩,
        ⟨⟨false,1822241⟩,⟨false,1831389⟩⟩, ⟨⟨true,176656⟩,⟨true,175227⟩⟩,
        ⟨⟨false,19826⟩,⟨false,20321⟩⟩, ⟨⟨true,2174⟩,⟨true,1780⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3163436821017⟩,⟨false,3164789286919⟩⟩, [
        ⟨⟨false,3145606258062⟩,⟨false,3146964939617⟩⟩,
        ⟨⟨true,333610945772⟩,⟨true,333253213477⟩⟩,
        ⟨⟨false,35520648782⟩,⟨false,35583143140⟩⟩, ⟨⟨true,3817777692⟩,⟨true,3808295539⟩⟩,
        ⟨⟨false,410598629⟩,⟨false,411939321⟩⟩, ⟨⟨true,44688583⟩,⟨true,44506711⟩⟩,
        ⟨⟨false,4848764⟩,⟨false,4872809⟩⟩, ⟨⟨true,533907⟩,⟨true,530758⟩⟩,
        ⟨⟨false,58344⟩,⟨false,58778⟩⟩, ⟨⟨true,6515⟩,⟨true,6425⟩⟩,
        ⟨⟨false,690⟩,⟨false,747⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3163436821017⟩,⟨false,3164789286919⟩⟩,
        ⟨⟨true,335523414044⟩,⟨true,335164951794⟩⟩,
        ⟨⟨false,35726772947⟩,⟨false,35789505300⟩⟩, ⟨⟨true,3840165185⟩,⟨true,3830639006⟩⟩,
        ⟨⟨false,413032912⟩,⟨false,414380490⟩⟩, ⟨⟨true,44956058⟩,⟨true,44773193⟩⟩,
        ⟨⟨false,4878069⟩,⟨false,4902249⟩⟩, ⟨⟨true,537163⟩,⟨true,533993⟩⟩,
        ⟨⟨false,58703⟩,⟨false,59143⟩⟩, ⟨⟨true,6554⟩,⟨true,6466⟩⟩,
        ⟨⟨false,694⟩,⟨false,750⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4814497093148⟩,⟨false,4816438191734⟩⟩, [
        ⟨⟨false,4791735777510⟩,⟨false,4793686339027⟩⟩,
        ⟨⟨true,460245626245⟩,⟨true,459729666016⟩⟩,
        ⟨⟨false,45352592157⟩,⟨false,45436936831⟩⟩, ⟨⟨true,4593077254⟩,⟨true,4581065920⟩⟩,
        ⟨⟨false,471961528⟩,⟨false,473572402⟩⟩, ⟨⟨true,49634915⟩,⟨true,49425400⟩⟩,
        ⟨⟨false,5246419⟩,⟨false,5273246⟩⟩, ⟨⟨true,566594⟩,⟨true,563147⟩⟩,
        ⟨⟨false,60982⟩,⟨false,61484⟩⟩, ⟨⟨true,6762⟩,⟨true,6618⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4814497093148⟩,⟨false,4816438191734⟩⟩,
        ⟨⟨true,462545806164⟩,⟨true,462028961628⟩⟩,
        ⟨⟨false,45589491712⟩,⟨false,45674121393⟩⟩, ⟨⟨true,4617938438⟩,⟨true,4605876342⟩⟩,
        ⟨⟨false,474595264⟩,⟨false,476213830⟩⟩, ⟨⟨true,49918728⟩,⟨true,49708137⟩⟩,
        ⟨⟨false,5277059⟩,⟨false,5304029⟩⟩, ⟨⟨true,569960⟩,⟨true,566488⟩⟩,
        ⟨⟨false,61350⟩,⟨false,61858⟩⟩, ⟨⟨true,6801⟩,⟨true,6661⟩⟩,
        ⟨⟨false,691⟩,⟨false,795⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5648054176621⟩,⟨false,5650233876752⟩⟩, [
        ⟨⟨false,5624323478293⟩,⟨false,5626513805282⟩⟩,
        ⟨⟨true,499817426769⟩,⟨true,499232545647⟩⟩,
        ⟨⟨false,47285675439⟩,⟨false,47376547933⟩⟩, ⟨⟨true,4690756508⟩,⟨true,4678242166⟩⟩,
        ⟨⟨false,476959631⟩,⟨false,478606250⟩⟩, ⟨⟨true,49899406⟩,⟨true,49687428⟩⟩,
        ⟨⟨false,5260361⟩,⟨false,5287381⟩⟩, ⟨⟨true,567380⟩,⟨true,563878⟩⟩,
        ⟨⟨false,61002⟩,⟨false,61552⟩⟩, ⟨⟨true,6794⟩,⟨true,6602⟩⟩,
        ⟨⟨false,670⟩,⟨false,824⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5648054176621⟩,⟨false,5650233876752⟩⟩,
        ⟨⟨true,502166369208⟩,⟨true,501580572200⟩⟩,
        ⟨⟨false,47525081435⟩,⟨false,47616245528⟩⟩, ⟨⟨true,4715749730⟩,⟨true,4703184001⟩⟩,
        ⟨⟨false,479600370⟩,⟨false,481254725⟩⟩, ⟨⟨true,50183601⟩,⟨true,49970540⟩⟩,
        ⟨⟨false,5291023⟩,⟨false,5318188⟩⟩, ⟨⟨true,570746⟩,⟨true,567222⟩⟩,
        ⟨⟨false,61370⟩,⟨false,61926⟩⟩, ⟨⟨true,6833⟩,⟨true,6645⟩⟩,
        ⟨⟨false,675⟩,⟨false,827⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6055130959788⟩,⟨false,6057398878114⟩⟩, [
        ⟨⟨false,6031320857348⟩,⟨false,6033599574387⟩⟩,
        ⟨⟨true,507086011797⟩,⟨true,506471179291⟩⟩,
        ⟨⟨false,47443638536⟩,⟨false,47535809470⟩⟩, ⟨⟨true,4694588852⟩,⟨true,4682026288⟩⟩,
        ⟨⟨false,477055122⟩,⟨false,478703501⟩⟩, ⟨⟨true,49901979⟩,⟨true,49689902⟩⟩,
        ⟨⟨false,5260408⟩,⟨false,5287476⟩⟩, ⟨⟨true,567412⟩,⟨true,563862⟩⟩,
        ⟨⟨false,60986⟩,⟨false,61584⟩⟩, ⟨⟨true,6826⟩,⟨true,6586⟩⟩,
        ⟨⟨false,654⟩,⟨false,856⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6055130959788⟩,⟨false,6057398878114⟩⟩,
        ⟨⟨true,509436861312⟩,⟨true,508821107608⟩⟩,
        ⟨⟨false,47683092533⟩,⟨false,47775555455⟩⟩, ⟨⟨true,4719583344⟩,⟨true,4706969376⟩⟩,
        ⟨⟨false,479695895⟩,⟨false,481352009⟩⟩, ⟨⟨true,50186175⟩,⟨true,49973016⟩⟩,
        ⟨⟨false,5291070⟩,⟨false,5318283⟩⟩, ⟨⟨true,570778⟩,⟨true,567206⟩⟩,
        ⟨⟨false,61354⟩,⟨false,61958⟩⟩, ⟨⟨true,6865⟩,⟨true,6629⟩⟩,
        ⟨⟨false,659⟩,⟨false,859⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6247426625545⟩,⟨false,6249737425664⟩⟩, [
        ⟨⟨false,6223595327308⟩,⟨false,6225917032883⟩⟩,
        ⟨⟨true,504763981092⟩,⟨true,504135907123⟩⟩,
        ⟨⟨false,47485755843⟩,⟨false,47578251897⟩⟩, ⟨⟨true,4693708381⟩,⟨true,4681135653⟩⟩,
        ⟨⟨false,477074993⟩,⟨false,478723733⟩⟩, ⟨⟨true,49901528⟩,⟨true,49689398⟩⟩,
        ⟨⟨false,5260400⟩,⟨false,5287516⟩⟩, ⟨⟨true,567429⟩,⟨true,563831⟩⟩,
        ⟨⟨false,60970⟩,⟨false,61616⟩⟩, ⟨⟨true,6843⟩,⟨true,6555⟩⟩,
        ⟨⟨false,638⟩,⟨false,888⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6247426625545⟩,⟨false,6249737425664⟩⟩,
        ⟨⟨true,507114386505⟩,⟨true,506485393879⟩⟩,
        ⟨⟨false,47725219865⟩,⟨false,47818007911⟩⟩, ⟨⟨true,4718702635⟩,⟨true,4706078504⟩⟩,
        ⟨⟨false,479715773⟩,⟨false,481372246⟩⟩, ⟨⟨true,50185724⟩,⟨true,49972511⟩⟩,
        ⟨⟨false,5291062⟩,⟨false,5318323⟩⟩, ⟨⟨true,570795⟩,⟨true,567175⟩⟩,
        ⟨⟨false,61338⟩,⟨false,61990⟩⟩, ⟨⟨true,6882⟩,⟨true,6598⟩⟩,
        ⟨⟨false,643⟩,⟨false,891⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6335290421693⟩,⟨false,6337629961223⟩⟩, [
        ⟨⟨false,6311377144753⟩,⟨false,6313727803187⟩⟩,
        ⟨⟨true,501052770363⟩,⟨true,500418655610⟩⟩,
        ⟨⟨false,47649174643⟩,⟨false,47742143546⟩⟩, ⟨⟨true,4686232090⟩,⟨true,4673629304⟩⟩,
        ⟨⟨false,477428870⟩,⟨false,479079623⟩⟩, ⟨⟨true,49884288⟩,⟨true,49671997⟩⟩,
        ⟨⟨false,5261241⟩,⟨false,5288409⟩⟩, ⟨⟨true,567409⟩,⟨true,563761⟩⟩,
        ⟨⟨false,60954⟩,⟨false,61648⟩⟩, ⟨⟨true,6859⟩,⟨true,6523⟩⟩,
        ⟨⟨false,622⟩,⟨false,920⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6335290421693⟩,⟨false,6337629961223⟩⟩,
        ⟨⟨true,503399425701⟩,⟨true,502764396805⟩⟩,
        ⟨⟨false,47888816262⟩,⟨false,47982077061⟩⟩, ⟨⟨true,4711217683⟩,⟨true,4698563488⟩⟩,
        ⟨⟨false,480070082⟩,⟨false,481728573⟩⟩, ⟨⟨true,50168462⟩,⟨true,49955088⟩⟩,
        ⟨⟨false,5291903⟩,⟨false,5319218⟩⟩, ⟨⟨true,570775⟩,⟨true,567105⟩⟩,
        ⟨⟨false,61322⟩,⟨false,62022⟩⟩, ⟨⟨true,6898⟩,⟨true,6566⟩⟩,
        ⟨⟨false,627⟩,⟨false,923⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6374124987776⟩,⟨false,6376481346355⟩⟩, [
        ⟨⟨false,6350107485843⟩,⟨false,6352475110981⟩⟩,
        ⟨⟨true,498235548983⟩,⟨true,497598560831⟩⟩,
        ⟨⟨false,47856986803⟩,⟨false,47950344989⟩⟩, ⟨⟨true,4670685496⟩,⟨true,4658041890⟩⟩,
        ⟨⟨false,478607985⟩,⟨false,480262670⟩⟩, ⟨⟨true,49793700⟩,⟨true,49580996⟩⟩,
        ⟨⟨false,5268268⟩,⟨false,5295516⟩⟩, ⟨⟨true,566877⟩,⟨true,563178⟩⟩,
        ⟨⟨false,60973⟩,⟨false,61716⟩⟩, ⟨⟨true,6875⟩,⟨true,6491⟩⟩,
        ⟨⟨false,606⟩,⟨false,952⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6374124987776⟩,⟨false,6376481346355⟩⟩,
        ⟨⟨true,500574407340⟩,⟨true,499936509291⟩⟩,
        ⟨⟨false,48097219785⟩,⟨false,48190869985⟩⟩, ⟨⟨true,4695625639⟩,⟨true,4682930587⟩⟩,
        ⟨⟨false,481252735⟩,⟨false,482915157⟩⟩, ⟨⟨true,50077595⟩,⟨true,49863802⟩⟩,
        ⟨⟨false,5298953⟩,⟨false,5326349⟩⟩, ⟨⟨true,570240⟩,⟨true,566520⟩⟩,
        ⟨⟨false,61342⟩,⟨false,62090⟩⟩, ⟨⟨true,6914⟩,⟨true,6534⟩⟩,
        ⟨⟨false,611⟩,⟨false,955⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6390728305286⟩,⟨false,6393093646526⟩⟩, [
        ⟨⟨false,6366621464674⟩,⟨false,6368998144843⟩⟩,
        ⟨⟨true,496527168045⟩,⟨true,495888597929⟩⟩,
        ⟨⟨false,48034968439⟩,⟨false,48128583513⟩⟩, ⟨⟨true,4652010962⟩,⟨true,4639329291⟩⟩,
        ⟨⟨false,480581409⟩,⟨false,482241213⟩⟩, ⟨⟨true,49583699⟩,⟨true,49370318⟩⟩,
        ⟨⟨false,5290752⟩,⟨false,5318124⟩⟩, ⟨⟨true,564473⟩,⟨true,560718⟩⟩,
        ⟨⟨false,61212⟩,⟨false,62005⟩⟩, ⟨⟨true,6871⟩,⟨true,6439⟩⟩,
        ⟨⟨false,590⟩,⟨false,984⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6390728305286⟩,⟨false,6393093646526⟩⟩,
        ⟨⟨true,498856651752⟩,⟨true,498217174797⟩⟩,
        ⟨⟨false,48276192044⟩,⟨false,48370099519⟩⟩, ⟨⟨true,4676845676⟩,⟨true,4664112470⟩⟩,
        ⟨⟨false,483237458⟩,⟨false,484905011⟩⟩, ⟨⟨true,49866373⟩,⟨true,49651903⟩⟩,
        ⟨⟨false,5321566⟩,⟨false,5349088⟩⟩, ⟨⟨true,567823⟩,⟨true,564043⟩⟩,
        ⟨⟨false,61585⟩,⟨false,62383⟩⟩, ⟨⟨true,6910⟩,⟨true,6482⟩⟩,
        ⟨⟨false,595⟩,⟨false,987⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,412316860416⟩,⟨false,422889087606⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,412316860416⟩,⟨false,422889087606⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z71B1
