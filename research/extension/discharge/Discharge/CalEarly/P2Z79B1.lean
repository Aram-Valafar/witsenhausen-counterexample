import Discharge.CalEarly.P2Z79D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z79B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z79D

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

private def midA : Iv := ⟨⟨false,14867536312905⟩,⟨false,14869615750086⟩⟩
private def halfA : Iv := ⟨⟨false,3800732694575⟩,⟨false,3800780702484⟩⟩
private def midB : Iv := ⟨⟨false,22683313794275⟩,⟨false,22685509411612⟩⟩
private def halfB : Iv := ⟨⟨false,4015044786790⟩,⟨false,4015112959048⟩⟩
private def midDiff : Iv := ⟨⟨true,7815893661529⟩,⟨true,7815777481366⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892862339923⟩,⟨true,3892799190096⟩⟩,
    ⟨⟨false,129440757989⟩,⟨false,129441189392⟩⟩, ⟨⟨false,826987769⟩,⟨false,827085849⟩⟩,
    ⟨⟨true,15631093⟩,⟨true,15630062⟩⟩, ⟨⟨true,778964⟩,⟨true,778894⟩⟩,
    ⟨⟨false,14845⟩,⟨false,14850⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892800704806⟩,⟨false,3892860857669⟩⟩,
    ⟨⟨false,132047255930⟩,⟨false,132048253588⟩⟩, ⟨⟨false,1179677099⟩,⟨false,1179774972⟩⟩,
    ⟨⟨true,13613589⟩,⟨true,13613447⟩⟩, ⟨⟨true,1047764⟩,⟨true,1047665⟩⟩,
    ⟨⟨false,10894⟩,⟨false,10899⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1180294530713⟩,⟨false,1180631319034⟩⟩, [
        ⟨⟨false,1173948133781⟩,⟨false,1174289027000⟩⟩,
        ⟨⟨true,121558944394⟩,⟨true,121447588855⟩⟩,
        ⟨⟨false,12643646611⟩,⟨false,12663720342⟩⟩, ⟨⟨true,1327451786⟩,⟨true,1324402183⟩⟩,
        ⟨⟨false,139552034⟩,⟨false,139979359⟩⟩, ⟨⟨true,14845309⟩,⟨true,14788113⟩⟩,
        ⟨⟨false,1575532⟩,⟨false,1582999⟩⟩, ⟨⟨true,169683⟩,⟨true,168705⟩⟩,
        ⟨⟨false,18136⟩,⟨false,18289⟩⟩, ⟨⟨true,1998⟩,⟨true,1941⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1180294530713⟩,⟨false,1180631319034⟩⟩,
        ⟨⟨true,122223787470⟩,⟨true,122112383401⟩⟩,
        ⟨⟨false,12713697953⟩,⟨false,12733830164⟩⟩, ⟨⟨true,1334887406⟩,⟨true,1331825638⟩⟩,
        ⟨⟨false,140342967⟩,⟨false,140772250⟩⟩, ⟨⟨true,14930296⟩,⟨true,14872810⟩⟩,
        ⟨⟨false,1584649⟩,⟨false,1592148⟩⟩, ⟨⟨true,170673⟩,⟨true,169691⟩⟩,
        ⟨⟨false,18244⟩,⟨false,18398⟩⟩, ⟨⟨true,2010⟩,⟨true,1952⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1989982745662⟩,⟨false,1990499009491⟩⟩, [
        ⟨⟨false,1981350415693⟩,⟨false,1981873110625⟩⟩,
        ⟨⟨true,181919832008⟩,⟨true,181742158798⟩⟩,
        ⟨⟨false,17201746025⟩,⟨false,17231183176⟩⟩, ⟨⟨true,1677133932⟩,⟨true,1673008176⟩⟩,
        ⟨⟨false,166505341⟩,⟨false,167045846⟩⟩, ⟨⟨true,16961742⟩,⟨true,16893172⟩⟩,
        ⟨⟨false,1741451⟩,⟨false,1750058⟩⟩, ⟨⟨true,182996⟩,⟨true,181880⟩⟩,
        ⟨⟨false,19170⟩,⟨false,19378⟩⟩, ⟨⟨true,2107⟩,⟨true,2001⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1989982745662⟩,⟨false,1990499009491⟩⟩,
        ⟨⟨true,182759513911⟩,⟨true,182581786574⟩⟩,
        ⟨⟨false,17285315338⟩,⟨false,17314826552⟩⟩, ⟨⟨true,1685627817⟩,⟨true,1681487425⟩⟩,
        ⟨⟨false,167379506⟩,⟨false,167922261⟩⟩, ⟨⟨true,17053376⟩,⟨true,16984487⟩⟩,
        ⟨⟨false,1751099⟩,⟨false,1759735⟩⟩, ⟨⟨true,184027⟩,⟨true,182908⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19491⟩⟩, ⟨⟨true,2119⟩,⟨true,2012⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2529124885833⟩,⟨false,2529726640119⟩⟩, [
        ⟨⟨false,2519909587827⟩,⟨false,2520518765390⟩⟩,
        ⟨⟨true,206572869740⟩,⟨true,206355746770⟩⟩,
        ⟨⟨false,18364112105⟩,⟨false,18397292120⟩⟩, ⟨⟨true,1733916493⟩,⟨true,1729508173⟩⟩,
        ⟨⟨false,169320500⟩,⟨false,169880591⟩⟩, ⟨⟨true,17106280⟩,⟨true,17036376⟩⟩,
        ⟨⟨false,1748849⟩,⟨false,1757575⟩⟩, ⟨⟨true,183414⟩,⟨true,182247⟩⟩,
        ⟨⟨false,19170⟩,⟨false,19426⟩⟩, ⟨⟨true,2139⟩,⟨true,1985⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2529124885833⟩,⟨false,2529726640119⟩⟩,
        ⟨⟨true,207440892526⟩,⟨true,207223710837⟩⟩,
        ⟨⟨false,18449093303⟩,⟨false,18482350417⟩⟩, ⟨⟨true,1742482517⟩,⟨true,1738059251⟩⟩,
        ⟨⟨false,170198383⟩,⟨false,170760747⟩⟩, ⟨⟨true,17198110⟩,⟨true,17127886⟩⟩,
        ⟨⟨false,1758505⟩,⟨false,1767260⟩⟩, ⟨⟨true,184445⟩,⟨true,183275⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19539⟩⟩, ⟨⟨true,2151⟩,⟨true,1996⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2877579914502⟩,⟨false,2878215143121⟩⟩, [
        ⟨⟨false,2868304394868⟩,⟨false,2868947231845⟩⟩,
        ⟨⟨true,212356521390⟩,⟨true,212115677846⟩⟩,
        ⟨⟨false,18483862303⟩,⟨false,18518024446⟩⟩, ⟨⟨true,1736708769⟩,⟨true,1732265524⟩⟩,
        ⟨⟨false,169387663⟩,⟨false,169948989⟩⟩, ⟨⟨true,17108040⟩,⟨true,17038055⟩⟩,
        ⟨⟨false,1748872⟩,⟨false,1757648⟩⟩, ⟨⟨true,183446⟩,⟨true,182231⟩⟩,
        ⟨⟨false,19154⟩,⟨false,19458⟩⟩, ⟨⟨true,2171⟩,⟨true,1969⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2877579914502⟩,⟨false,2878215143121⟩⟩,
        ⟨⟨true,213225933202⟩,⟨true,212985028112⟩⟩,
        ⟨⟨false,18568877274⟩,⟨false,18603116761⟩⟩, ⟨⟨true,1745275658⟩,⟨true,1740817455⟩⟩,
        ⟨⟨false,170265568⟩,⟨false,170829169⟩⟩, ⟨⟨true,17199870⟩,⟨true,17129567⟩⟩,
        ⟨⟨false,1758528⟩,⟨false,1767333⟩⟩, ⟨⟨true,184477⟩,⟨true,183259⟩⟩,
        ⟨⟨false,19267⟩,⟨false,19571⟩⟩, ⟨⟨true,2183⟩,⟨true,1980⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3096171718998⟩,⟨false,3096828784191⟩⟩, [
        ⟨⟨false,3086870431012⟩,⟨false,3087535230252⟩⟩,
        ⟨⟨true,209567303453⟩,⟨true,209311869594⟩⟩,
        ⟨⟨false,18535063523⟩,⟨false,18569633104⟩⟩, ⟨⟨true,1735635281⟩,⟨true,1731179043⟩⟩,
        ⟨⟨false,169411836⟩,⟨false,169973616⟩⟩, ⟨⟨true,17107488⟩,⟨true,17037447⟩⟩,
        ⟨⟨false,1748866⟩,⟨false,1757691⟩⟩, ⟨⟨true,183462⟩,⟨true,182199⟩⟩,
        ⟨⟨false,19138⟩,⟨false,19490⟩⟩, ⟨⟨true,2187⟩,⟨true,1937⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3096171718998⟩,⟨false,3096828784191⟩⟩,
        ⟨⟨true,210436173541⟩,⟨true,210180681465⟩⟩,
        ⟨⟨false,18620090662⟩,⟨false,18654737655⟩⟩, ⟨⟨true,1744201884⟩,⟨true,1739730683⟩⟩,
        ⟨⟨false,170289749⟩,⟨false,170853802⟩⟩, ⟨⟨true,17199318⟩,⟨true,17128959⟩⟩,
        ⟨⟨false,1758522⟩,⟨false,1767376⟩⟩, ⟨⟨true,184493⟩,⟨true,183227⟩⟩,
        ⟨⟨false,19251⟩,⟨false,19603⟩⟩, ⟨⟨true,2199⟩,⟨true,1948⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3229266843124⟩,⟨false,3229948078397⟩⟩, [
        ⟨⟨false,3219841326276⟩,⟨false,3220530617390⟩⟩,
        ⟨⟨true,203941449741⟩,⟨true,203676798512⟩⟩,
        ⟨⟨false,18782714231⟩,⟨false,18817986963⟩⟩, ⟨⟨true,1724330588⟩,⟨true,1719825960⟩⟩,
        ⟨⟨false,169944706⟩,⟨false,170509736⟩⟩, ⟨⟨true,17081681⟩,⟨true,17011400⟩⟩,
        ⟨⟨false,1750123⟩,⟨false,1759009⟩⟩, ⟨⟨true,183421⟩,⟨true,182109⟩⟩,
        ⟨⟨false,19122⟩,⟨false,19522⟩⟩, ⟨⟨true,2203⟩,⟨true,1905⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3229266843124⟩,⟨false,3229948078397⟩⟩,
        ⟨⟨true,204804647953⟩,⟨true,204539946908⟩⟩,
        ⟨⟨false,18868008853⟩,⟨false,18903358850⟩⟩, ⟨⟨true,1732884237⟩,⟨true,1728364607⟩⟩,
        ⟨⟨false,170823264⟩,⟨false,171390567⟩⟩, ⟨⟨true,17173478⟩,⟨true,17102881⟩⟩,
        ⟨⟨false,1759782⟩,⟨false,1768696⟩⟩, ⟨⟨true,184452⟩,⟨true,183137⟩⟩,
        ⟨⟨false,19235⟩,⟨false,19635⟩⟩, ⟨⟨true,2215⟩,⟨true,1916⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3307925787420⟩,⟨false,3308627841280⟩⟩, [
        ⟨⟨false,3298293223552⟩,⟨false,3299003643123⟩⟩,
        ⟨⟨true,198290046670⟩,⟨true,198019458728⟩⟩,
        ⟨⟨false,19195536525⟩,⟨false,19231582943⟩⟩, ⟨⟨true,1693757468⟩,⟨true,1689173447⟩⟩,
        ⟨⟨false,172238837⟩,⟨false,172811905⟩⟩, ⟨⟨true,16907383⟩,⟨true,16836281⟩⟩,
        ⟨⟨false,1763507⟩,⟨false,1772503⟩⟩, ⟨⟨true,182403⟩,⟨true,181039⟩⟩,
        ⟨⟨false,19181⟩,⟨false,19629⟩⟩, ⟨⟨true,2218⟩,⟨true,1872⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3307925787420⟩,⟨false,3308627841280⟩⟩,
        ⟨⟨true,199137912059⟩,⟨true,198867283435⟩⟩,
        ⟨⟨false,19281981900⟩,⟨false,19318105588⟩⟩, ⟨⟨true,1702223665⟩,⟨true,1697624577⟩⟩,
        ⟨⟨false,173124111⟩,⟨false,173699475⟩⟩, ⟨⟨true,16998656⟩,⟨true,16927239⟩⟩,
        ⟨⟨false,1773206⟩,⟨false,1782233⟩⟩, ⟨⟨true,183431⟩,⟨true,182061⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19742⟩⟩, ⟨⟨true,2230⟩,⟨true,1883⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3353048139329⟩,⟨false,3353765945665⟩⟩, [
        ⟨⟨false,3343179804343⟩,⟨false,3343906197990⟩⟩,
        ⟨⟨true,193714398150⟩,⟨true,193439947349⟩⟩,
        ⟨⟨false,19665245848⟩,⟨false,19701979491⟩⟩, ⟨⟨true,1645198033⟩,⟨true,1640515656⟩⟩,
        ⟨⟨false,177294086⟩,⟨false,177880067⟩⟩, ⟨⟨true,16377562⟩,⟨true,16304736⟩⟩,
        ⟨⟨false,1819393⟩,⟨false,1828633⟩⟩, ⟨⟨true,176491⟩,⟨true,175055⟩⟩,
        ⟨⟨false,19793⟩,⟨false,20290⟩⟩, ⟨⟨true,2173⟩,⟨true,1778⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3353048139329⟩,⟨false,3353765945665⟩⟩,
        ⟨⟨true,194537889411⟩,⟨true,194263404676⟩⟩,
        ⟨⟨false,19754228770⟩,⟨false,19791040318⟩⟩, ⟨⟨true,1653398238⟩,⟨true,1648700610⟩⟩,
        ⟨⟨false,178207424⟩,⟨false,178795738⟩⟩, ⟨⟨true,16465857⟩,⟨true,16392706⟩⟩,
        ⟨⟨false,1829410⟩,⟨false,1838681⟩⟩, ⟨⟨true,177483⟩,⟨true,176041⟩⟩,
        ⟨⟨false,19907⟩,⟨false,20407⟩⟩, ⟨⟨true,2184⟩,⟨true,1788⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3178512530401⟩,⟨false,3179874056209⟩⟩, [
        ⟨⟨false,3160591920573⟩,⟨false,3161959694911⟩⟩,
        ⟨⟨true,335248420700⟩,⟨true,334888352213⟩⟩,
        ⟨⟨false,35699955931⟩,⟨false,35762859742⟩⟩, ⟨⟨true,3837597742⟩,⟨true,3828052900⟩⟩,
        ⟨⟨false,412785692⟩,⟨false,414135347⟩⟩, ⟨⟨true,44932979⟩,⟨true,44749875⟩⟩,
        ⟨⟨false,4875912⟩,⟨false,4900124⟩⟩, ⟨⟨true,536973⟩,⟨true,533801⟩⟩,
        ⟨⟨false,58687⟩,⟨false,59125⟩⟩, ⟨⟨true,6554⟩,⟨true,6464⟩⟩,
        ⟨⟨false,693⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3178512530401⟩,⟨false,3179874056209⟩⟩,
        ⟨⟨true,337170816513⟩,⟨true,336810012749⟩⟩,
        ⟨⟨false,35907178471⟩,⟨false,35970321894⟩⟩, ⟨⟨true,3860107653⟩,⟨true,3850518490⟩⟩,
        ⟨⟨false,415233608⟩,⟨false,416590199⟩⟩, ⟨⟨true,45201989⟩,⟨true,45017881⟩⟩,
        ⟨⟨false,4905389⟩,⟨false,4929732⟩⟩, ⟨⟨true,540246⟩,⟨true,537057⟩⟩,
        ⟨⟨false,59050⟩,⟨false,59488⟩⟩, ⟨⟨true,6592⟩,⟨true,6503⟩⟩,
        ⟨⟨false,698⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4835266096940⟩,⟨false,4837219588578⟩⟩, [
        ⟨⟨false,4812396119810⟩,⟨false,4814359121502⟩⟩,
        ⟨⟨true,462340689861⟩,⟨true,461821565165⟩⟩,
        ⟨⟨false,45568994200⟩,⟨false,45653862671⟩⟩, ⟨⟨true,4615948744⟩,⟨true,4603861350⟩⟩,
        ⟨⟨false,474399365⟩,⟨false,476020658⟩⟩, ⟨⟨true,49900311⟩,⟨true,49689416⟩⟩,
        ⟨⟨false,5275313⟩,⟨false,5302322⟩⟩, ⟨⟨true,569809⟩,⟨true,566333⟩⟩,
        ⟨⟨false,61338⟩,⟨false,61844⟩⟩, ⟨⟨true,6801⟩,⟨true,6660⟩⟩,
        ⟨⟨false,690⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4835266096940⟩,⟨false,4837219588578⟩⟩,
        ⟨⟨true,464652322772⟩,⟨true,464132307536⟩⟩,
        ⟨⟨false,45807117973⟩,⟨false,45892273323⟩⟩, ⟨⟨true,4640942848⟩,⟨true,4628804357⟩⟩,
        ⟨⟨false,477047615⟩,⟨false,478676647⟩⟩, ⟨⟨true,50185735⟩,⟨true,49973746⟩⟩,
        ⟨⟨false,5306131⟩,⟨false,5333277⟩⟩, ⟨⟨true,573193⟩,⟨true,569700⟩⟩,
        ⟨⟨false,61711⟩,⟨false,62215⟩⟩, ⟨⟨true,6840⟩,⟨true,6700⟩⟩,
        ⟨⟨false,695⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5670585819029⟩,⟨false,5672779044560⟩⟩, [
        ⟨⟨false,5646744016371⟩,⟨false,5648947919892⟩⟩,
        ⟨⟨true,502004405933⟩,⟨true,501416093789⟩⟩,
        ⟨⟨false,47506942921⟩,⟨false,47598364418⟩⟩, ⟨⟨true,4713892782⟩,⟨true,4701300403⟩⟩,
        ⟨⟨false,479411881⟩,⟨false,481069058⟩⟩, ⟨⟨true,50165611⟩,⟨true,49952245⟩⟩,
        ⟨⟨false,5289301⟩,⟨false,5316503⟩⟩, ⟨⟨true,570597⟩,⟨true,567068⟩⟩,
        ⟨⟨false,61358⟩,⟨false,61912⟩⟩, ⟨⟨true,6833⟩,⟨true,6644⟩⟩,
        ⟨⟨false,674⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5670585819029⟩,⟨false,5672779044560⟩⟩,
        ⟨⟨true,504364933425⟩,⟨true,503775699033⟩⟩,
        ⟨⟨false,47747580367⟩,⟨false,47839295365⟩⟩, ⟨⟨true,4739019325⟩,⟨true,4726375226⟩⟩,
        ⟨⟨false,482067155⟩,⟨false,483732116⟩⟩, ⟨⟨true,50451419⟩,⟨true,50236953⟩⟩,
        ⟨⟨false,5320142⟩,⟨false,5347479⟩⟩, ⟨⟨true,573984⟩,⟨true,570437⟩⟩,
        ⟨⟨false,61731⟩,⟨false,62283⟩⟩, ⟨⟨true,6872⟩,⟨true,6684⟩⟩,
        ⟨⟨false,679⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6077973885177⟩,⟨false,6080255688575⟩⟩, [
        ⟨⟨false,6054052567400⟩,⟨false,6056345221179⟩⟩,
        ⟨⟨true,509281276991⟩,⟨true,508662941369⟩⟩,
        ⟨⟨false,47665125888⟩,⟨false,47757848972⟩⟩, ⟨⟨true,4717731334⟩,⟨true,4705090607⟩⟩,
        ⟨⟨false,479507542⟩,⟨false,481166486⟩⟩, ⟨⟨true,50168189⟩,⟨true,49954725⟩⟩,
        ⟨⟨false,5289348⟩,⟨false,5316598⟩⟩, ⟨⟨true,570629⟩,⟨true,567052⟩⟩,
        ⟨⟨false,61342⟩,⟨false,61944⟩⟩, ⟨⟨true,6865⟩,⟨true,6628⟩⟩,
        ⟨⟨false,658⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6077973885177⟩,⟨false,6080255688575⟩⟩,
        ⟨⟨true,511643714639⟩,⟨true,511024451442⟩⟩,
        ⟨⟨false,47905811423⟩,⟨false,47998828393⟩⟩, ⟨⟨true,4742859150⟩,⟨true,4730166685⟩⟩,
        ⟨⟨false,482162851⟩,⟨false,483829577⟩⟩, ⟨⟨true,50453998⟩,⟨true,50239433⟩⟩,
        ⟨⟨false,5320189⟩,⟨false,5347574⟩⟩, ⟨⟨true,574016⟩,⟨true,570421⟩⟩,
        ⟨⟨false,61715⟩,⟨false,62315⟩⟩, ⟨⟨true,6904⟩,⟨true,6668⟩⟩,
        ⟨⟨false,663⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6270153895318⟩,⟨false,6272478694957⟩⟩, [
        ⟨⟨false,6246211400592⟩,⟨false,6248547157480⟩⟩,
        ⟨⟨true,506961248468⟩,⟨true,506329660108⟩⟩,
        ⟨⟨false,47707205319⟩,⟨false,47800253637⟩⟩, ⟨⟨true,4716851650⟩,⟨true,4704200759⟩⟩,
        ⟨⟨false,479527394⟩,⟨false,481186701⟩⟩, ⟨⟨true,50167739⟩,⟨true,49954221⟩⟩,
        ⟨⟨false,5289340⟩,⟨false,5316638⟩⟩, ⟨⟨true,570646⟩,⟨true,567021⟩⟩,
        ⟨⟨false,61326⟩,⟨false,61976⟩⟩, ⟨⟨true,6882⟩,⟨true,6597⟩⟩,
        ⟨⟨false,642⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6270153895318⟩,⟨false,6272478694957⟩⟩,
        ⟨⟨true,509323242404⟩,⟨true,508690729014⟩⟩,
        ⟨⟨false,47947900871⟩,⟨false,48041243078⟩⟩, ⟨⟨true,4741979231⟩,⟨true,4729276599⟩⟩,
        ⟨⟨false,482182710⟩,⟨false,483849796⟩⟩, ⟨⟨true,50453548⟩,⟨true,50238929⟩⟩,
        ⟨⟨false,5320181⟩,⟨false,5347614⟩⟩, ⟨⟨true,574033⟩,⟨true,570390⟩⟩,
        ⟨⟨false,61699⟩,⟨false,62347⟩⟩, ⟨⟨true,6921⟩,⟨true,6637⟩⟩,
        ⟨⟨false,647⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6357843392852⟩,⟨false,6360196949121⟩⟩, [
        ⟨⟨false,6333819078444⟩,⟨false,6336183805316⟩⟩,
        ⟨⟨true,503257334057⟩,⟨true,502619709557⟩⟩,
        ⟨⟨false,47870306448⟩,⟨false,47963827384⟩⟩, ⟨⟨true,4709389665⟩,⟨true,4696708733⟩⟩,
        ⟨⟨false,479880608⟩,⟨false,481541928⟩⟩, ⟨⟨true,50150528⟩,⟨true,49936853⟩⟩,
        ⟨⟨false,5290180⟩,⟨false,5317530⟩⟩, ⟨⟨true,570626⟩,⟨true,566951⟩⟩,
        ⟨⟨false,61310⟩,⟨false,62008⟩⟩, ⟨⟨true,6898⟩,⟨true,6565⟩⟩,
        ⟨⟨false,626⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6357843392852⟩,⟨false,6360196949121⟩⟩,
        ⟨⟨true,505615585080⟩,⟨true,504977040060⟩⟩,
        ⟨⟨false,48111179263⟩,⟨false,48204994001⟩⟩, ⟨⟨true,4734508602⟩,⟨true,4721775917⟩⟩,
        ⟨⟨false,482536356⟩,⟨false,484205456⟩⟩, ⟨⟨true,50436317⟩,⟨true,50221537⟩⟩,
        ⟨⟨false,5321022⟩,⟨false,5348507⟩⟩, ⟨⟨true,574013⟩,⟨true,570320⟩⟩,
        ⟨⟨false,61683⟩,⟨false,62379⟩⟩, ⟨⟨true,6937⟩,⟨true,6605⟩⟩,
        ⟨⟨false,631⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6396546617811⟩,⟨false,6398916973613⟩⟩, [
        ⟨⟨false,6372418416400⟩,⟨false,6374800090179⟩⟩,
        ⟨⟨true,500449448652⟩,⟨true,499808956842⟩⟩,
        ⟨⟨false,48077444211⟩,⟨false,48171353643⟩⟩, ⟨⟨true,4693892438⟩,⟨true,4681170757⟩⟩,
        ⟨⟨false,481056059⟩,⟨false,482721309⟩⟩, ⟨⟨true,50060215⟩,⟨true,49846125⟩⟩,
        ⟨⟨false,5297186⟩,⟨false,5324618⟩⟩, ⟨⟨true,570095⟩,⟨true,566368⟩⟩,
        ⟨⟨false,61329⟩,⟨false,62075⟩⟩, ⟨⟨true,6914⟩,⟨true,6533⟩⟩,
        ⟨⟨false,610⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6396546617811⟩,⟨false,6398916973613⟩⟩,
        ⟨⟨true,502799927436⟩,⟨true,502158519340⟩⟩,
        ⟨⟨false,48318906561⟩,⟨false,48413109908⟩⟩, ⟨⟨true,4718966064⟩,⟨true,4706192591⟩⟩,
        ⟨⟨false,483715336⟩,⟨false,485388367⟩⟩, ⟨⟨true,50345725⟩,⟨true,50130532⟩⟩,
        ⟨⟨false,5328049⟩,⟨false,5355614⟩⟩, ⟨⟨true,573480⟩,⟨true,569736⟩⟩,
        ⟨⟨false,61702⟩,⟨false,62447⟩⟩, ⟨⟨true,6953⟩,⟨true,6573⟩⟩,
        ⟨⟨false,615⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6413070299693⟩,⟨false,6415449613038⟩⟩, [
        ⟨⟨false,6388853171547⟩,⟨false,6391243874985⟩⟩,
        ⟨⟨true,498749105996⟩,⟨true,498107037042⟩⟩,
        ⟨⟨false,48254604860⟩,⟨false,48348770263⟩⟩, ⟨⟨true,4675302324⟩,⟨true,4662542703⟩⟩,
        ⟨⟨false,483020750⟩,⟨false,484691098⟩⟩, ⟨⟨true,49851123⟩,⟨true,49636359⟩⟩,
        ⟨⟨false,5319572⟩,⟨false,5347130⟩⟩, ⟨⟨true,567702⟩,⟨true,563917⟩⟩,
        ⟨⟨false,61568⟩,⟨false,62362⟩⟩, ⟨⟨true,6910⟩,⟨true,6481⟩⟩,
        ⟨⟨false,594⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6413070299693⟩,⟨false,6415449613038⟩⟩,
        ⟨⟨true,501090252492⟩,⟨true,500447270294⟩⟩,
        ⟨⟨false,48497053450⟩,⟨false,48591513152⟩⟩, ⟨⟨true,4700270977⟩,⟨true,4687459474⟩⟩,
        ⟨⟨false,485691275⟩,⟨false,487369422⟩⟩, ⟨⟨true,50135418⟩,⟨true,49919549⟩⟩,
        ⟨⟨false,5350566⟩,⟨false,5378258⟩⟩, ⟨⟨true,571072⟩,⟨true,567270⟩⟩,
        ⟨⟨false,61941⟩,⟨false,62738⟩⟩, ⟨⟨true,6949⟩,⟨true,6521⟩⟩,
        ⟨⟨false,599⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,581472495458⟩,⟨false,592044722649⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,581472495458⟩,⟨false,592044722649⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z79B1
