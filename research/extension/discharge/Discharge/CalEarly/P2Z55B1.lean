import Discharge.CalEarly.P2Z55D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z55B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z55D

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

private def midA : Iv := ⟨⟨false,14767753769918⟩,⟨false,14769831965324⟩⟩
private def halfA : Iv := ⟨⟨false,3798435558410⟩,⟨false,3798483271256⟩⟩
private def midB : Iv := ⟨⟨false,22577967544333⟩,⟨false,22580161393375⟩⟩
private def halfB : Iv := ⟨⟨false,4011778216000⟩,⟨false,4011846156800⟩⟩
private def midDiff : Iv := ⟨⟨true,7810329428053⟩,⟨true,7810213774412⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889980417018⟩,⟨true,3889920135481⟩⟩,
    ⟨⟨false,129420218709⟩,⟨false,129420643338⟩⟩, ⟨⟨false,822291144⟩,⟨false,822389099⟩⟩,
    ⟨⟨true,15679302⟩,⟨true,15678284⟩⟩, ⟨⟨true,775922⟩,⟨true,775853⟩⟩,
    ⟨⟨false,14926⟩,⟨false,14932⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889920341050⟩,⟨false,3889980243920⟩⟩,
    ⟨⟨false,131999550682⟩,⟨false,132000540936⟩⟩, ⟨⟨false,1174982469⟩,⟨false,1175080227⟩⟩,
    ⟨⟨true,13619041⟩,⟨true,13618914⟩⟩, ⟨⟨true,1043272⟩,⟨true,1043174⟩⟩,
    ⟨⟨false,10932⟩,⟨false,10936⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1166405525658⟩,⟨false,1166736788383⟩⟩, [
        ⟨⟨false,1160136599519⟩,⟨false,1160471619813⟩⟩,
        ⟨⟨true,120101551739⟩,⟨true,119994814228⟩⟩,
        ⟨⟨false,12489945092⟩,⟨false,12509114396⟩⟩, ⟨⟨true,1310959024⟩,⟨true,1308049238⟩⟩,
        ⟨⟨false,137802777⟩,⟨false,138210540⟩⟩, ⟨⟨true,14654636⟩,⟨true,14600027⟩⟩,
        ⟨⟨false,1555216⟩,⟨false,1562341⟩⟩, ⟨⟨true,167436⟩,⟨true,166501⟩⟩,
        ⟨⟨false,17895⟩,⟨false,18044⟩⟩, ⟨⟨true,1971⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1166405525658⟩,⟨false,1166736788383⟩⟩,
        ⟨⟨true,120758166537⟩,⟨true,120651366809⟩⟩,
        ⟨⟨false,12559114854⟩,⟨false,12578341638⟩⟩, ⟨⟨true,1318299494⟩,⟨true,1315377912⟩⟩,
        ⟨⟨false,138583469⟩,⟨false,138993126⟩⟩, ⟨⟨true,14738500⟩,⟨true,14683617⟩⟩,
        ⟨⟨false,1564207⟩,⟨false,1571371⟩⟩, ⟨⟨true,168414⟩,⟨true,167471⟩⟩,
        ⟨⟨false,18003⟩,⟨false,18153⟩⟩, ⟨⟨true,1983⟩,⟨true,1925⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1969210813653⟩,⟨false,1969719014364⟩⟩, [
        ⟨⟨false,1960676697264⟩,⟨false,1961190811584⟩⟩,
        ⟨⟨true,179931748487⟩,⟨true,179761491895⟩⟩,
        ⟨⟨false,17006998320⟩,⟨false,17035121639⟩⟩, ⟨⟨true,1657370725⟩,⟨true,1653431396⟩⟩,
        ⟨⟨false,164500499⟩,⟨false,165016632⟩⟩, ⟨⟨true,16750159⟩,⟨true,16684648⟩⟩,
        ⟨⟨false,1719487⟩,⟨false,1727703⟩⟩, ⟨⟨true,180608⟩,⟨true,179538⟩⟩,
        ⟨⟨false,18918⟩,⟨false,19122⟩⟩, ⟨⟨true,2080⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1969210813653⟩,⟨false,1969719014364⟩⟩,
        ⟨⟨true,180761578572⟩,⟨true,180591248954⟩⟩,
        ⟨⟨false,17089556957⟩,⟨false,17117753131⟩⟩, ⟨⟨true,1665759075⟩,⟨true,1661805537⟩⟩,
        ⟨⟨false,165363585⟩,⟨false,165881905⟩⟩, ⟨⟨true,16840604⟩,⟨true,16774788⟩⟩,
        ⟨⟨false,1729003⟩,⟨false,1737262⟩⟩, ⟨⟨true,181631⟩,⟨true,180555⟩⟩,
        ⟨⟨false,19031⟩,⟨false,19236⟩⟩, ⟨⟨true,2092⟩,⟨true,1985⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2505556168120⟩,⟨false,2506148781394⟩⟩, [
        ⟨⟨false,2496442588109⟩,⟨false,2497042039820⟩⟩,
        ⟨⟨true,204446382774⟩,⟨true,204238349622⟩⟩,
        ⟨⟨false,18162504470⟩,⟨false,18194216906⟩⟩, ⟨⟨true,1713790524⟩,⟨true,1709579698⟩⟩,
        ⟨⟨false,167297291⟩,⟨false,167832278⟩⟩, ⟨⟨true,16893672⟩,⟨true,16826880⟩⟩,
        ⟨⟨false,1726831⟩,⟨false,1735163⟩⟩, ⟨⟨true,181022⟩,⟨true,179901⟩⟩,
        ⟨⟨false,18918⟩,⟨false,19170⟩⟩, ⟨⟨true,2112⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2505556168120⟩,⟨false,2506148781394⟩⟩,
        ⟨⟨true,205304375679⟩,⟨true,205096263565⟩⟩,
        ⟨⟨false,18246465633⟩,⟨false,18278253931⟩⟩, ⟨⟨true,1722250511⟩,⟨true,1718025172⟩⟩,
        ⟨⟨false,168164072⟩,⟨false,168701262⟩⟩, ⟨⟨true,16984313⟩,⟨true,16917213⟩⟩,
        ⟨⟨false,1736358⟩,⟨false,1744733⟩⟩, ⟨⟨true,182046⟩,⟨true,180919⟩⟩,
        ⟨⟨false,19031⟩,⟨false,19284⟩⟩, ⟨⟨true,2124⟩,⟨true,1969⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2853374466978⟩,⟨false,2854000108489⟩⟩, [
        ⟨⟨false,2844200869996⟩,⟨false,2844833519820⟩⟩,
        ⟨⟨true,210213824396⟩,⟨true,209983052686⟩⟩,
        ⟨⟨false,18281877419⟩,⟨false,18314538382⟩⟩, ⟨⟨true,1716571937⟩,⟨true,1712327272⟩⟩,
        ⟨⟨false,167364191⟩,⟨false,167900384⟩⟩, ⟨⟨true,16895423⟩,⟨true,16828552⟩⟩,
        ⟨⟨false,1726854⟩,⟨false,1735235⟩⟩, ⟨⟨true,181054⟩,⟨true,179885⟩⟩,
        ⟨⟨false,18902⟩,⟨false,19202⟩⟩, ⟨⟨true,2144⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2853374466978⟩,⟨false,2854000108489⟩⟩,
        ⟨⟨true,211073201234⟩,⟨true,210842347597⟩⟩,
        ⟨⟨false,18365872218⟩,⟨false,18398609285⟩⟩, ⟨⟨true,1725032785⟩,⟨true,1720773596⟩⟩,
        ⟨⟨false,168230996⟩,⟨false,168769388⟩⟩, ⟨⟨true,16986065⟩,⟨true,16918885⟩⟩,
        ⟨⟨false,1736381⟩,⟨false,1744805⟩⟩, ⟨⟨true,182078⟩,⟨true,180903⟩⟩,
        ⟨⟨false,19015⟩,⟨false,19316⟩⟩, ⟨⟨true,2156⟩,⟨true,1953⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3072311707622⟩,⟨false,3072958971691⟩⟩, [
        ⟨⟨false,3063112277514⟩,⟨false,3063766668449⟩⟩,
        ⟨⟨true,207417629675⟩,⟨true,207172828756⟩⟩,
        ⟨⟨false,18333222082⟩,⟨false,18366276931⟩⟩, ⟨⟨true,1715495225⟩,⟨true,1711237934⟩⟩,
        ⟨⟨false,167388439⟩,⟨false,167925076⟩⟩, ⟨⟨true,16894869⟩,⟨true,16827943⟩⟩,
        ⟨⟨false,1726848⟩,⟨false,1735278⟩⟩, ⟨⟨true,181070⟩,⟨true,179853⟩⟩,
        ⟨⟨false,18886⟩,⟨false,19234⟩⟩, ⟨⟨true,2160⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3072311707622⟩,⟨false,3072958971691⟩⟩,
        ⟨⟨true,208276463295⟩,⟨true,208031583723⟩⟩,
        ⟨⟨false,18417229087⟩,⟨false,18450360102⟩⟩, ⟨⟨true,1723955787⟩,⟨true,1719683966⟩⟩,
        ⟨⟨false,168255254⟩,⟨false,168794088⟩⟩, ⟨⟨true,16985511⟩,⟨true,16918276⟩⟩,
        ⟨⟨false,1736375⟩,⟨false,1744848⟩⟩, ⟨⟨true,182094⟩,⟨true,180871⟩⟩,
        ⟨⟨false,18999⟩,⟨false,19348⟩⟩, ⟨⟨true,2172⟩,⟨true,1921⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3206077060108⟩,⟨false,3206748431992⟩⟩, [
        ⟨⟨false,3196752756700⟩,⟨false,3197431563885⟩⟩,
        ⟨⟨true,201762621755⟩,⟨true,201508911226⟩⟩,
        ⟨⟨false,18582187493⟩,⟨false,18615919128⟩⟩, ⟨⟨true,1704129411⟩,⟨true,1699825404⟩⟩,
        ⟨⟨false,167924231⟩,⟨false,168464011⟩⟩, ⟨⟨true,16868918⟩,⟨true,16801761⟩⟩,
        ⟨⟨false,1728114⟩,⟨false,1736602⟩⟩, ⟨⟨true,181028⟩,⟨true,179763⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19266⟩⟩, ⟨⟨true,2176⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3206077060108⟩,⟨false,3206748431992⟩⟩,
        ⟨⟨true,202615753471⟩,⟨true,202361972421⟩⟩,
        ⟨⟨false,18666463420⟩,⟨false,18700271064⟩⟩, ⟨⟨true,1712576948⟩,⟨true,1708258376⟩⟩,
        ⟨⟨false,168791689⟩,⟨false,169333677⟩⟩, ⟨⟨true,16959527⟩,⟨true,16892060⟩⟩,
        ⟨⟨false,1737643⟩,⟨false,1746173⟩⟩, ⟨⟨true,182052⟩,⟨true,180781⟩⟩,
        ⟨⟨false,18983⟩,⟨false,19380⟩⟩, ⟨⟨true,2188⟩,⟨true,1889⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3285407697340⟩,⟨false,3286099936885⟩⟩, [
        ⟨⟨false,3275874597344⟩,⟨false,3276574569714⟩⟩,
        ⟨⟨true,196062996768⟩,⟨true,195803507903⟩⟩,
        ⟨⟨false,18998528325⟩,⟨false,19033009844⟩⟩, ⟨⟨true,1673296200⟩,⟨true,1668915436⟩⟩,
        ⟨⟨false,170237820⟩,⟨false,170785389⟩⟩, ⟨⟨true,16693148⟩,⟨true,16625193⟩⟩,
        ⟨⟨false,1741611⟩,⟨false,1750207⟩⟩, ⟨⟨true,179999⟩,⟨true,178684⟩⟩,
        ⟨⟨false,18929⟩,⟨false,19373⟩⟩, ⟨⟨true,2191⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3285407697340⟩,⟨false,3286099936885⟩⟩,
        ⟨⟨true,196900666317⟩,⟨true,196641115613⟩⟩,
        ⟨⟨false,19083964684⟩,⟨false,19118522217⟩⟩, ⟨⟨true,1681655552⟩,⟨true,1677260160⟩⟩,
        ⟨⟨false,171112059⟩,⟨false,171661847⟩⟩, ⟨⟨true,16783232⟩,⟨true,16714964⟩⟩,
        ⟨⟨false,1751180⟩,⟨false,1759819⟩⟩, ⟨⟨true,181023⟩,⟨true,179696⟩⟩,
        ⟨⟨false,19042⟩,⟨false,19487⟩⟩, ⟨⟨true,2203⟩,⟨true,1856⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3331075646007⟩,⟨false,3331783742809⟩⟩, [
        ⟨⟨false,3321303974758⟩,⟨false,3322020016640⟩⟩,
        ⟨⟨true,191432390932⟩,⟨true,191169113812⟩⟩,
        ⟨⟨false,19473840666⟩,⟨false,19508992942⟩⟩, ⟨⟨true,1624161603⟩,⟨true,1619685124⟩⟩,
        ⟨⟨false,175352503⟩,⟨false,175912616⟩⟩, ⟨⟨true,16157147⟩,⟨true,16087514⟩⟩,
        ⟨⟨false,1798142⟩,⟨false,1806979⟩⟩, ⟨⟨true,174017⟩,⟨true,172631⟩⟩,
        ⟨⟨false,19546⟩,⟨false,20039⟩⟩, ⟨⟨true,2144⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3331075646007⟩,⟨false,3331783742809⟩⟩,
        ⟨⟨true,192245398916⟩,⟨true,191982066187⟩⟩,
        ⟨⟨false,19561844276⟩,⟨false,19597073206⟩⟩, ⟨⟨true,1632251872⟩,⟨true,1627760582⟩⟩,
        ⟨⟨false,176255132⟩,⟨false,176817497⟩⟩, ⟨⟨true,16244217⟩,⟨true,16174264⟩⟩,
        ⟨⟨false,1808032⟩,⟨false,1816913⟩⟩, ⟨⟨true,175008⟩,⟨true,173610⟩⟩,
        ⟨⟨false,19662⟩,⟨false,20158⟩⟩, ⟨⟨true,2156⟩,⟨true,1761⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3133538599657⟩,⟨false,3134873147157⟩⟩, [
        ⟨⟨false,3115886523571⟩,⟨false,3117227221526⟩⟩,
        ⟨⟨true,330364365569⟩,⟨true,330011253107⟩⟩,
        ⟨⟨false,35165232772⟩,⟨false,35226917549⟩⟩, ⟨⟨true,3778501524⟩,⟨true,3769143285⟩⟩,
        ⟨⟨false,406265720⟩,⟨false,407588698⟩⟩, ⟨⟨true,44204528⟩,⟨true,44025085⟩⟩,
        ⟨⟨false,4795005⟩,⟨false,4818726⟩⟩, ⟨⟨true,527843⟩,⟨true,524734⟩⟩,
        ⟨⟨false,57667⟩,⟨false,58094⟩⟩, ⟨⟨true,6436⟩,⟨true,6349⟩⟩,
        ⟨⟨false,681⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3133538599657⟩,⟨false,3134873147157⟩⟩,
        ⟨⟨true,332257161000⟩,⟨true,331903329101⟩⟩,
        ⟨⟨false,35369180899⟩,⟨false,35431100480⟩⟩, ⟨⟨true,3800646541⟩,⟨true,3791244872⟩⟩,
        ⟨⟨false,408673003⟩,⟨false,410002772⟩⟩, ⟨⟨true,44468963⟩,⟨true,44288539⟩⟩,
        ⟨⟨false,4823968⟩,⟨false,4847823⟩⟩, ⟨⟨true,531055⟩,⟨true,527935⟩⟩,
        ⟨⟨false,58022⟩,⟨false,58452⟩⟩, ⟨⟨true,6476⟩,⟨true,6388⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4773285961725⟩,⟨false,4775202538638⟩⟩, [
        ⟨⟨false,4750740098528⟩,⟨false,4752666044732⟩⟩,
        ⟨⟨true,456090077571⟩,⟨true,455580378033⟩⟩,
        ⟨⟨false,44923511642⟩,⟨false,45006820252⟩⟩, ⟨⟨true,4547743246⟩,⟨true,4535882324⟩⟩,
        ⟨⟨false,467130903⟩,⟨false,468721194⟩⟩, ⟨⟨true,49109191⟩,⟨true,48902404⟩⟩,
        ⟨⟨false,5189199⟩,⟨false,5215671⟩⟩, ⟨⟨true,560234⟩,⟨true,556828⟩⟩,
        ⟨⟨false,60281⟩,⟨false,60773⟩⟩, ⟨⟨true,6679⟩,⟨true,6541⟩⟩,
        ⟨⟨false,677⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4773285961725⟩,⟨false,4775202538638⟩⟩,
        ⟨⟨true,458367556268⟩,⟨true,457856984726⟩⟩,
        ⟨⟨false,45157985404⟩,⟨false,45241575324⟩⟩, ⟨⟨true,4572341127⟩,⟨true,4560430103⟩⟩,
        ⟨⟨false,469735905⟩,⟨false,471333782⟩⟩, ⟨⟨true,49389818⟩,⟨true,49181963⟩⟩,
        ⟨⟨false,5219486⟩,⟨false,5246098⟩⟩, ⟨⟨true,563557⟩,⟨true,560140⟩⟩,
        ⟨⟨false,60645⟩,⟨false,61142⟩⟩, ⟨⟨true,6721⟩,⟨true,6580⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5603333757860⟩,⟨false,5605486689019⟩⟩, [
        ⟨⟨false,5579823371703⟩,⟨false,5581986828154⟩⟩,
        ⟨⟨true,495478954232⟩,⟨true,494900862799⟩⟩,
        ⟨⟨false,46846915552⟩,⟨false,46936701962⟩⟩, ⟨⟨true,4644895936⟩,⟨true,4632535920⟩⟩,
        ⟨⟨false,472100362⟩,⟨false,473726106⟩⟩, ⟨⟨true,49372070⟩,⟨true,49162838⟩⟩,
        ⟨⟨false,5203053⟩,⟨false,5229720⟩⟩, ⟨⟨true,561015⟩,⟨true,557556⟩⟩,
        ⟨⟨false,60301⟩,⟨false,60841⟩⟩, ⟨⟨true,6711⟩,⟨true,6525⟩⟩,
        ⟨⟨false,661⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5603333757860⟩,⟨false,5605486689019⟩⟩,
        ⟨⟨true,497804932827⟩,⟨true,497225938050⟩⟩,
        ⟨⟨false,47083881371⟩,⟨false,47173955634⟩⟩, ⟨⟨true,4669625049⟩,⟨true,4657214311⟩⟩,
        ⟨⟨false,474712318⟩,⟨false,476345700⟩⟩, ⟨⟨true,49653082⟩,⟨true,49442771⟩⟩,
        ⟨⟨false,5233358⟩,⟨false,5260166⟩⟩, ⟨⟨true,564341⟩,⟨true,560869⟩⟩,
        ⟨⟨false,60665⟩,⟨false,61210⟩⟩, ⟨⟨true,6753⟩,⟨true,6564⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6009789666277⟩,⟨false,6012030100278⟩⟩, [
        ⟨⟨false,5986200097200⟩,⟨false,5988451227295⟩⟩,
        ⟨⟨true,502731020948⟩,⟨true,502123121450⟩⟩,
        ⟨⟨false,47004440524⟩,⟨false,47095519133⟩⟩, ⟨⟨true,4648715917⟩,⟨true,4636307924⟩⟩,
        ⟨⟨false,472195511⟩,⟨false,473823001⟩⟩, ⟨⟨true,49374634⟩,⟨true,49165304⟩⟩,
        ⟨⟨false,5203100⟩,⟨false,5229815⟩⟩, ⟨⟨true,561047⟩,⟨true,557540⟩⟩,
        ⟨⟨false,60285⟩,⟨false,60873⟩⟩, ⟨⟨true,6743⟩,⟨true,6509⟩⟩,
        ⟨⟨false,645⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6009789666277⟩,⟨false,6012030100278⟩⟩,
        ⟨⟨true,505058900496⟩,⟨true,504450092345⟩⟩,
        ⟨⟨false,47241454167⟩,⟨false,47332821019⟩⟩, ⟨⟨true,4673446297⟩,⟨true,4660987563⟩⟩,
        ⟨⟨false,474807500⟩,⟨false,476442632⟩⟩, ⟨⟨true,49655647⟩,⟨true,49445237⟩⟩,
        ⟨⟨false,5233405⟩,⟨false,5260261⟩⟩, ⟨⟨true,564373⟩,⟨true,560853⟩⟩,
        ⟨⟨false,60649⟩,⟨false,61242⟩⟩, ⟨⟨true,6785⟩,⟨true,6548⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6202316641424⟩,⟨false,6204599728917⟩⟩, [
        ⟨⟨false,6178705838817⟩,⟨false,6180999728897⟩⟩,
        ⟨⟨true,500404983846⟩,⟨true,499783865286⟩⟩,
        ⟨⟨false,47046633643⟩,⟨false,47138037154⟩⟩, ⟨⟨true,4647833868⟩,⟨true,4635415717⟩⟩,
        ⟨⟨false,472215415⟩,⟨false,473843270⟩⟩, ⟨⟨true,49374182⟩,⟨true,49164799⟩⟩,
        ⟨⟨false,5203092⟩,⟨false,5229855⟩⟩, ⟨⟨true,561064⟩,⟨true,557509⟩⟩,
        ⟨⟨false,60269⟩,⟨false,60905⟩⟩, ⟨⟨true,6760⟩,⟨true,6478⟩⟩,
        ⟨⟨false,629⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6202316641424⟩,⟨false,6204599728917⟩⟩,
        ⟨⟨true,502732418500⟩,⟨true,502110393833⟩⟩,
        ⟨⟨false,47283657332⟩,⟨false,47375349084⟩⟩, ⟨⟨true,4672564013⟩,⟨true,4660095117⟩⟩,
        ⟨⟨false,474827409⟩,⟨false,476462907⟩⟩, ⟨⟨true,49655195⟩,⟨true,49444732⟩⟩,
        ⟨⟨false,5233397⟩,⟨false,5260301⟩⟩, ⟨⟨true,564390⟩,⟨true,560822⟩⟩,
        ⟨⟨false,60633⟩,⟨false,61274⟩⟩, ⟨⟨true,6802⟩,⟨true,6517⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6290529662842⟩,⟨false,6292841455213⟩⟩, [
        ⟨⟨false,6266836562842⟩,⟨false,6269159371435⟩⟩,
        ⟨⟨true,496679152421⟩,⟨true,496051983751⟩⟩,
        ⟨⟨false,47210689083⟩,⟨false,47302565886⟩⟩, ⟨⟨true,4640328908⟩,⟨true,4627880663⟩⟩,
        ⟨⟨false,472570618⟩,⟨false,474200493⟩⟩, ⟨⟨true,49356877⟩,⟨true,49147333⟩⟩,
        ⟨⟨false,5203935⟩,⟨false,5230753⟩⟩, ⟨⟨true,561044⟩,⟨true,557439⟩⟩,
        ⟨⟨false,60253⟩,⟨false,60937⟩⟩, ⟨⟨true,6776⟩,⟨true,6446⟩⟩,
        ⟨⟨false,613⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6290529662842⟩,⟨false,6292841455213⟩⟩,
        ⟨⟨true,499002822643⟩,⟨true,498374752390⟩⟩,
        ⟨⟨false,47447891032⟩,⟨false,47540055989⟩⟩, ⟨⟨true,4665050363⟩,⟨true,4652551357⟩⟩,
        ⟨⟨false,475183049⟩,⟨false,476820567⟩⟩, ⟨⟨true,49637871⟩,⟨true,49427246⟩⟩,
        ⟨⟨false,5234241⟩,⟨false,5261199⟩⟩, ⟨⟨true,564368⟩,⟨true,560752⟩⟩,
        ⟨⟨false,60617⟩,⟨false,61306⟩⟩, ⟨⟨true,6818⟩,⟨true,6485⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6329627924469⟩,⟨false,6331956574863⟩⟩, [
        ⟨⟨false,6305829920904⟩,⟨false,6308169735742⟩⟩,
        ⟨⟨true,493843187427⟩,⟨true,493213133140⟩⟩,
        ⟨⟨false,47419855195⟩,⟨false,47512122851⟩⟩, ⟨⟨true,4624683207⟩,⟨true,4612193992⟩⟩,
        ⟨⟨false,473757076⟩,⟨false,475390900⟩⟩, ⟨⟨true,49265739⟩,⟨true,49055776⟩⟩,
        ⟨⟨false,5211003⟩,⟨false,5237902⟩⟩, ⟨⟨true,560508⟩,⟨true,556853⟩⟩,
        ⟨⟨false,60273⟩,⟨false,61005⟩⟩, ⟨⟨true,6792⟩,⟨true,6414⟩⟩,
        ⟨⟨false,597⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6329627924469⟩,⟨false,6331956574863⟩⟩,
        ⟨⟨true,496159010999⟩,⟨true,495528059391⟩⟩,
        ⟨⟨false,47657652191⟩,⟨false,47750208118⟩⟩, ⟨⟨true,4649358934⟩,⟨true,4636818930⟩⟩,
        ⟨⟨false,476373068⟩,⟨false,478014535⟩⟩, ⟨⟨true,49546453⟩,⟨true,49335410⟩⟩,
        ⟨⟨false,5241332⟩,⟨false,5268370⟩⟩, ⟨⟨true,563831⟩,⟨true,560165⟩⟩,
        ⟨⟨false,60637⟩,⟨false,61374⟩⟩, ⟨⟨true,6834⟩,⟨true,6453⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6346391464526⟩,⟨false,6348729147930⟩⟩, [
        ⟨⟨false,6322503293607⟩,⟨false,6324852214339⟩⟩,
        ⟨⟨true,492118635234⟩,⟨true,491486989309⟩⟩,
        ⟨⟨false,47599488339⟩,⟨false,47692014732⟩⟩, ⟨⟨true,4605838873⟩,⟨true,4593311335⟩⟩,
        ⟨⟨false,475748076⟩,⟨false,477387047⟩⟩, ⟨⟨true,49053905⟩,⟨true,48843265⟩⟩,
        ⟨⟨false,5233677⟩,⟨false,5260703⟩⟩, ⟨⟨true,558084⟩,⟨true,554372⟩⟩,
        ⟨⟨false,60517⟩,⟨false,61300⟩⟩, ⟨⟨true,6788⟩,⟨true,6362⟩⟩,
        ⟨⟨false,581⟩,⟨false,973⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6346391464526⟩,⟨false,6348729147930⟩⟩,
        ⟨⟨true,494424998956⟩,⟨true,493792458780⟩⟩,
        ⟨⟨false,47838284777⟩,⟨false,47931099824⟩⟩, ⟨⟨true,4630408248⟩,⟨true,4617829838⟩⟩,
        ⟨⟨false,478375461⟩,⟨false,480022089⟩⟩, ⟨⟨true,49333392⟩,⟨true,49121668⟩⟩,
        ⟨⟨false,5264139⟩,⟨false,5291302⟩⟩, ⟨⟨true,561390⟩,⟨true,557670⟩⟩,
        ⟨⟨false,60884⟩,⟨false,61669⟩⟩, ⟨⟨true,6830⟩,⟨true,6401⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,74005590331⟩,⟨false,84577817521⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,74005590331⟩,⟨false,84577817521⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z55B1
