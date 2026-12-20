import Discharge.CalEarly.P2Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z23B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z23D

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

private def midA : Iv := ⟨⟨false,14634801616752⟩,⟨false,14636881079806⟩⟩
private def halfA : Iv := ⟨⟨false,3795394378533⟩,⟨false,3795442392593⟩⟩
private def midB : Iv := ⟨⟨false,22437635763606⟩,⟨false,22439831417795⟩⟩
private def halfB : Iv := ⟨⟨false,4007439768316⟩,⟨false,4007507945401⟩⟩
private def midDiff : Iv := ⟨⟨true,7802950337992⟩,⟨true,7802834146853⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886157887924⟩,⟨true,3886098347661⟩⟩,
    ⟨⟨false,129393330249⟩,⟨false,129393761792⟩⟩, ⟨⟨false,816019684⟩,⟨false,816117766⟩⟩,
    ⟨⟨true,15744380⟩,⟨true,15743348⟩⟩, ⟨⟨true,771864⟩,⟨true,771794⟩⟩,
    ⟨⟨false,15035⟩,⟨false,15041⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886096220334⟩,⟨false,3886160047742⟩⟩,
    ⟨⟨false,131936487113⟩,⟨false,131937484924⟩⟩, ⟨⟨false,1168731402⟩,⟨false,1168829278⟩⟩,
    ⟨⟨true,13627107⟩,⟨true,13626966⟩⟩, ⟨⟨true,1037342⟩,⟨true,1037242⟩⟩,
    ⟨⟨false,10982⟩,⟨false,10986⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1148185749501⟩,⟨false,1148510520848⟩⟩, [
        ⟨⟨false,1142018190156⟩,⟨false,1142346596955⟩⟩,
        ⟨⟨true,118192318676⟩,⟨true,118088260940⟩⟩,
        ⟨⟨false,12288159861⟩,⟨false,12306830554⟩⟩, ⟨⟨true,1289406320⟩,⟨true,1286573060⟩⟩,
        ⟨⟨false,135504751⟩,⟨false,135901749⟩⟩, ⟨⟨true,14406035⟩,⟨true,14352867⟩⟩,
        ⟨⟨false,1528500⟩,⟨false,1535443⟩⟩, ⟨⟨true,164512⟩,⟨true,163599⟩⟩,
        ⟨⟨false,17583⟩,⟨false,17728⟩⟩, ⟨⟨true,1939⟩,⟨true,1877⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1148185749501⟩,⟨false,1148510520848⟩⟩,
        ⟨⟨true,118838145649⟩,⟨true,118734024833⟩⟩,
        ⟨⟨false,12356175179⟩,⟨false,12374902123⟩⟩, ⟨⟨true,1296622348⟩,⟨true,1293777563⟩⟩,
        ⟨⟨false,136272022⟩,⟨false,136670871⟩⟩, ⟨⟨true,14488436⟩,⟨true,14435001⟩⟩,
        ⟨⟨false,1537334⟩,⟨false,1544314⟩⟩, ⟨⟨true,165472⟩,⟨true,164556⟩⟩,
        ⟨⟨false,17686⟩,⟨false,17829⟩⟩, ⟨⟨true,1950⟩,⟨true,1890⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1941927753564⟩,⟨false,1942426498804⟩⟩, [
        ⟨⟨false,1933522202282⟩,⟨false,1934026681793⟩⟩,
        ⟨⟨true,177325280527⟩,⟨true,177159099280⟩⟩,
        ⟨⟨false,16751058412⟩,⟨false,16778483266⟩⟩, ⟨⟨true,1631538110⟩,⟨true,1627698281⟩⟩,
        ⟨⟨false,161864724⟩,⟨false,162367683⟩⟩, ⟨⟨true,16474288⟩,⟨true,16410461⟩⟩,
        ⟨⟨false,1690593⟩,⟨false,1698601⟩⟩, ⟨⟨true,177507⟩,⟨true,176464⟩⟩,
        ⟨⟨false,18592⟩,⟨false,18791⟩⟩, ⟨⟨true,2048⟩,⟨true,1936⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1941927753564⟩,⟨false,1942426498804⟩⟩,
        ⟨⟨true,178142185486⟩,⟨true,177975929738⟩⟩,
        ⟨⟨false,16832292983⟩,⟨false,16859789205⟩⟩, ⟨⟨true,1639788399⟩,⟨true,1635934680⟩⟩,
        ⟨⟨false,162713291⟩,⟨false,163218389⟩⟩, ⟨⟨true,16563181⟩,⟨true,16499051⟩⟩,
        ⟨⟨false,1699943⟩,⟨false,1707994⟩⟩, ⟨⟨true,178510⟩,⟨true,177462⟩⟩,
        ⟨⟨false,18698⟩,⟨false,18897⟩⟩, ⟨⟨true,2059⟩,⟨true,1949⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2474576441064⟩,⟨false,2475158329742⟩⟩, [
        ⟨⟨false,2465596016595⟩,⟨false,2466184543819⟩⟩,
        ⟨⟨true,201657887847⟩,⟨true,201454629134⟩⟩,
        ⟨⟨false,17897443031⟩,⟨false,17928391757⟩⟩, ⟨⟨true,1687484402⟩,⟨true,1683377927⟩⟩,
        ⟨⟨false,164636997⟩,⟨false,165158472⟩⟩, ⟨⟨true,16616475⟩,⟨true,16551390⟩⟩,
        ⟨⟨false,1697868⟩,⟨false,1705990⟩⟩, ⟨⟨true,177918⟩,⟨true,176823⟩⟩,
        ⟨⟨false,18592⟩,⟨false,18839⟩⟩, ⟨⟨true,2080⟩,⟨true,1920⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2474576441064⟩,⟨false,2475158329742⟩⟩,
        ⟨⟨true,202502720006⟩,⟨true,202299380689⟩⟩,
        ⟨⟨false,17980067797⟩,⟨false,18011090862⟩⟩, ⟨⟨true,1695805665⟩,⟨true,1691685004⟩⟩,
        ⟨⟨false,165489221⟩,⟨false,166012860⟩⟩, ⟨⟨true,16705562⟩,⟨true,16640174⟩⟩,
        ⟨⟨false,1707227⟩,⟨false,1715395⟩⟩, ⟨⟨true,178921⟩,⟨true,177821⟩⟩,
        ⟨⟨false,18698⟩,⟨false,18945⟩⟩, ⟨⟨true,2091⟩,⟨true,1933⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2821550181782⟩,⟨false,2822164544891⟩⟩, [
        ⟨⟨false,2812510003180⟩,⟨false,2813131170683⟩⟩,
        ⟨⟨true,207404337543⟩,⟨true,207178669140⟩⟩,
        ⟨⟨false,18016300586⟩,⟨false,18048185553⟩⟩, ⟨⟨true,1690251957⟩,⟨true,1686112066⟩⟩,
        ⟨⟨false,164703538⟩,⟨false,165226198⟩⟩, ⟨⟨true,16618215⟩,⟨true,16553052⟩⟩,
        ⟨⟨false,1697891⟩,⟨false,1706061⟩⟩, ⟨⟨true,177950⟩,⟨true,176807⟩⟩,
        ⟨⟨false,18576⟩,⟨false,18871⟩⟩, ⟨⟨true,2112⟩,⟨true,1904⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2821550181782⟩,⟨false,2822164544891⟩⟩,
        ⟨⟨true,208250546817⟩,⟨true,208024794832⟩⟩,
        ⟨⟨false,18098958802⟩,⟨false,18130918352⟩⟩, ⟨⟨true,1698574075⟩,⟨true,1694419987⟩⟩,
        ⟨⟨false,165555782⟩,⟨false,166080610⟩⟩, ⟨⟨true,16707302⟩,⟨true,16641837⟩⟩,
        ⟨⟨false,1707250⟩,⟨false,1715466⟩⟩, ⟨⟨true,178953⟩,⟨true,177805⟩⟩,
        ⟨⟨false,18682⟩,⟨false,18977⟩⟩, ⟨⟨true,2123⟩,⟨true,1917⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3040948000212⟩,⟨false,3041583721046⟩⟩, [
        ⟨⟨false,3031881897893⟩,⟨false,3032524539990⟩⟩,
        ⟨⟨true,204599128933⟩,⟨true,204359566203⟩⟩,
        ⟨⟨false,18067829289⟩,⟨false,18100105759⟩⟩, ⟨⟨true,1689171149⟩,⟨true,1685018684⟩⟩,
        ⟨⟨false,164727882⟩,⟨false,165250986⟩⟩, ⟨⟨true,16617660⟩,⟨true,16552442⟩⟩,
        ⟨⟨false,1697886⟩,⟨false,1706104⟩⟩, ⟨⟨true,177966⟩,⟨true,176775⟩⟩,
        ⟨⟨false,18560⟩,⟨false,18903⟩⟩, ⟨⟨true,2128⟩,⟨true,1872⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3040948000212⟩,⟨false,3041583721046⟩⟩,
        ⟨⟨true,205444792958⟩,⟨true,205205149911⟩⟩,
        ⟨⟨false,18150499756⟩,⟨false,18182850871⟩⟩, ⟨⟨true,1697492979⟩,⟨true,1693326313⟩⟩,
        ⟨⟨false,165580133⟩,⟨false,166105404⟩⟩, ⟨⟨true,16706747⟩,⟨true,16641226⟩⟩,
        ⟨⟨false,1707245⟩,⟨false,1715509⟩⟩, ⟨⟨true,178969⟩,⟨true,177773⟩⟩,
        ⟨⟨false,18666⟩,⟨false,19009⟩⟩, ⟨⟨true,2139⟩,⟨true,1885⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3175610120936⟩,⟨false,3176269902893⟩⟩, [
        ⟨⟨false,3166418273995⟩,⟨false,3167085283584⟩⟩,
        ⟨⟨true,198905273729⟩,⟨true,198656836739⟩⟩,
        ⟨⟨false,18318540191⟩,⟨false,18351489958⟩⟩, ⟨⟨true,1677724448⟩,⟨true,1673525411⟩⟩,
        ⟨⟨false,165267526⟩,⟨false,165793770⟩⟩, ⟨⟨true,16591522⟩,⟨true,16526070⟩⟩,
        ⟨⟨false,1699162⟩,⟨false,1707439⟩⟩, ⟨⟨true,177924⟩,⟨true,176685⟩⟩,
        ⟨⟨false,18544⟩,⟨false,18935⟩⟩, ⟨⟨true,2144⟩,⟨true,1840⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3175610120936⟩,⟨false,3176269902893⟩⟩,
        ⟨⟨true,199745195421⟩,⟨true,199496686243⟩⟩,
        ⟨⟨false,18401481502⟩,⟨false,18434505761⟩⟩, ⟨⟨true,1686033157⟩,⟨true,1681819887⟩⟩,
        ⟨⟨false,166120426⟩,⟨false,166648842⟩⟩, ⟨⟨true,16680577⟩,⟨true,16614824⟩⟩,
        ⟨⟨false,1708523⟩,⟨false,1716845⟩⟩, ⟨⟨true,178927⟩,⟨true,177683⟩⟩,
        ⟨⟨false,18650⟩,⟨false,19041⟩⟩, ⟨⟨true,2155⟩,⟨true,1853⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3255843031410⟩,⟨false,3256523783762⟩⟩, [
        ⟨⟨false,3246440028438⟩,⟨false,3247128305264⟩⟩,
        ⟨⟨true,193140966826⟩,⟨true,192886738690⟩⟩,
        ⟨⟨false,18739593946⟩,⟨false,18773293878⟩⟩, ⟨⟨true,1646543336⟩,⟨true,1642267558⟩⟩,
        ⟨⟨false,167607112⟩,⟨false,168141151⟩⟩, ⟨⟨true,16413789⟩,⟨true,16347533⟩⟩,
        ⟨⟨false,1712809⟩,⟨false,1721196⟩⟩, ⟨⟨true,176885⟩,⟨true,175592⟩⟩,
        ⟨⟨false,18604⟩,⟨false,19043⟩⟩, ⟨⟨true,2159⟩,⟨true,1807⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3255843031410⟩,⟨false,3256523783762⟩⟩,
        ⟨⟨true,193965252161⟩,⟨true,193710960509⟩⟩,
        ⟨⟨false,18823708713⟩,⟨false,18857483135⟩⟩, ⟨⟨true,1654762876⟩,⟨true,1650472798⟩⟩,
        ⟨⟨false,168466864⟩,⟨false,169003092⟩⟩, ⟨⟨true,16502311⟩,⟨true,16435753⟩⟩,
        ⟨⟨false,1722210⟩,⟨false,1730641⟩⟩, ⟨⟨true,177885⟩,⟨true,176588⟩⟩,
        ⟨⟨false,18710⟩,⟨false,19149⟩⟩, ⟨⟨true,2170⟩,⟨true,1820⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3302246831467⟩,⟨false,3302943612760⟩⟩, [
        ⟨⟨false,3292601473464⟩,⟨false,3293305991711⟩⟩,
        ⟨⟨true,188436297230⟩,⟨true,188178249285⟩⟩,
        ⟨⟨false,19222451474⟩,⟨false,19256826398⟩⟩, ⟨⟨true,1596634796⟩,⟨true,1592262826⟩⟩,
        ⟨⟨false,172801713⟩,⟨false,173348351⟩⟩, ⟨⟨true,15869486⟩,⟨true,15801540⟩⟩,
        ⟨⟨false,1770208⟩,⟨false,1778837⟩⟩, ⟨⟨true,170815⟩,⟨true,169451⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19720⟩⟩, ⟨⟨true,2112⟩,⟨true,1712⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3302246831467⟩,⟨false,3302943612760⟩⟩,
        ⟨⟨true,189235533005⟩,⟨true,188977427511⟩⟩,
        ⟨⟨false,19309173570⟩,⟨false,19343623626⟩⟩, ⟨⟨true,1604581089⟩,⟨true,1600194635⟩⟩,
        ⟨⟨false,173690287⟩,⟨false,174239151⟩⟩, ⟨⟨true,15954948⟩,⟨true,15886695⟩⟩,
        ⟨⟨false,1779936⟩,⟨false,1788610⟩⟩, ⟨⟨true,171781⟩,⟨true,170408⟩⟩,
        ⟨⟨false,19341⟩,⟨false,19831⟩⟩, ⟨⟨true,2123⟩,⟨true,1725⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3074738830919⟩,⟨false,3076040940669⟩⟩, [
        ⟨⟨false,3057436778073⟩,⟨false,3058746153434⟩⟩,
        ⟨⟨true,323989120110⟩,⟨true,323632759216⟩⟩,
        ⟨⟨false,34465718002⟩,⟨false,34528378529⟩⟩, ⟨⟨true,3701585242⟩,⟨true,3692062596⟩⟩,
        ⟨⟨false,397733158⟩,⟨false,399079469⟩⟩, ⟨⟨true,43258923⟩,⟨true,43076441⟩⟩,
        ⟨⟨false,4689101⟩,⟨false,4713198⟩⟩, ⟨⟨true,516016⟩,⟨true,512865⟩⟩,
        ⟨⟨false,56332⟩,⟨false,56766⟩⟩, ⟨⟨true,6287⟩,⟨true,6198⟩⟩,
        ⟨⟨false,663⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3074738830919⟩,⟨false,3076040940669⟩⟩,
        ⟨⟨true,325843254720⟩,⟨true,325486260149⟩⟩,
        ⟨⟨false,34665395440⟩,⟨false,34728284743⟩⟩, ⟨⟨true,3723255040⟩,⟨true,3713689309⟩⟩,
        ⟨⟨false,400087418⟩,⟨false,401440518⟩⟩, ⟨⟨true,43517417⟩,⟨true,43333948⟩⟩,
        ⟨⟨false,4717392⟩,⟨false,4741628⟩⟩, ⟨⟨true,519157⟩,⟨true,515990⟩⟩,
        ⟨⟨false,56678⟩,⟨false,57112⟩⟩, ⟨⟨true,6326⟩,⟨true,6234⟩⟩,
        ⟨⟨false,668⟩,⟨false,724⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4692151189700⟩,⟨false,4694023356680⟩⟩, [
        ⟨⟨false,4670027999863⟩,⟨false,4671911073057⟩⟩,
        ⟨⟨true,447924617380⟩,⟨true,447408520815⟩⟩,
        ⟨⟨false,44078258286⟩,⟨false,44163068004⟩⟩, ⟨⟨true,4458945585⟩,⟨true,4446859499⟩⟩,
        ⟨⟨false,457612173⟩,⟨false,459231971⟩⟩, ⟨⟨true,48082151⟩,⟨true,47871741⟩⟩,
        ⟨⟨false,5076429⟩,⟨false,5103329⟩⟩, ⟨⟨true,547837⟩,⟨true,544381⟩⟩,
        ⟨⟨false,58897⟩,⟨false,59398⟩⟩, ⟨⟨true,6526⟩,⟨true,6388⟩⟩,
        ⟨⟨false,659⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4692151189700⟩,⟨false,4694023356680⟩⟩,
        ⟨⟨true,450157458158⟩,⟨true,449640597279⟩⟩,
        ⟨⟨false,44307969432⟩,⟨false,44393053480⟩⟩, ⟨⟨true,4483027293⟩,⟨true,4470891484⟩⟩,
        ⟨⟨false,460160730⟩,⟨false,461788102⟩⟩, ⟨⟨true,48356548⟩,⟨true,48145065⟩⟩,
        ⟨⟨false,5106018⟩,⟨false,5133067⟩⟩, ⟨⟨true,551083⟩,⟨true,547613⟩⟩,
        ⟨⟨false,59253⟩,⟨false,59750⟩⟩, ⟨⟨true,6566⟩,⟨true,6424⟩⟩,
        ⟨⟨false,664⟩,⟨false,769⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5515243682626⟩,⟨false,5517348084042⟩⟩, [
        ⟨⟨false,5492165511267⟩,⟨false,5494282110084⟩⟩,
        ⟨⟨true,486952847233⟩,⟨true,486366192609⟩⟩,
        ⟨⟨false,45982355987⟩,⟨false,46073848353⟩⟩, ⟨⟨true,4555068128⟩,⟨true,4542468420⟩⟩,
        ⟨⟨false,462524269⟩,⟨false,464180454⟩⟩, ⟨⟨true,48341901⟩,⟨true,48128985⟩⟩,
        ⟨⟨false,5090102⟩,⟨false,5117199⟩⟩, ⟨⟨true,548608⟩,⟨true,545095⟩⟩,
        ⟨⟨false,58917⟩,⟨false,59466⟩⟩, ⟨⟨true,6558⟩,⟨true,6372⟩⟩,
        ⟨⟨false,643⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5515243682626⟩,⟨false,5517348084042⟩⟩,
        ⟨⟨true,489233666727⟩,⟨true,488646220595⟩⟩,
        ⟨⟨false,46214530761⟩,⟨false,46306303918⟩⟩, ⟨⟨true,4579279487⟩,⟨true,4566629434⟩⟩,
        ⟨⟨false,465079692⟩,⟨false,466743502⟩⟩, ⟨⟨true,48616673⟩,⟨true,48402679⟩⟩,
        ⟨⟨false,5119712⟩,⟨false,5146958⟩⟩, ⟨⟨true,551856⟩,⟨true,548329⟩⟩,
        ⟨⟨false,59273⟩,⟨false,59818⟩⟩, ⟨⟨true,6598⟩,⟨true,6408⟩⟩,
        ⟨⟨false,648⟩,⟨false,801⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5920464545042⟩,⟨false,5922655088972⟩⟩, [
        ⟨⟨false,5897307615915⟩,⟨false,5899510553877⟩⟩,
        ⟨⟨true,494172876223⟩,⟨true,493555126635⟩⟩,
        ⟨⟨false,46138983269⟩,⟨false,46231811335⟩⟩, ⟨⟨true,4558864507⟩,⟨true,4546215469⟩⟩,
        ⟨⟨false,462618710⟩,⟨false,464276684⟩⟩, ⟨⟨true,48344446⟩,⟨true,48131430⟩⟩,
        ⟨⟨false,5090149⟩,⟨false,5117294⟩⟩, ⟨⟨true,548640⟩,⟨true,545079⟩⟩,
        ⟨⟨false,58901⟩,⟨false,59498⟩⟩, ⟨⟨true,6590⟩,⟨true,6356⟩⟩,
        ⟨⟨false,627⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5920464545042⟩,⟨false,5922655088972⟩⟩,
        ⟨⟨true,496455584354⟩,⟨true,495837038295⟩⟩,
        ⟨⟨false,46371205524⟩,⟨false,46464314770⟩⟩, ⟨⟨true,4583077121⟩,⟨true,4570377722⟩⟩,
        ⟨⟨false,465174165⟩,⟨false,466839766⟩⟩, ⟨⟨true,48619219⟩,⟨true,48405125⟩⟩,
        ⟨⟨false,5119759⟩,⟨false,5147053⟩⟩, ⟨⟨true,551888⟩,⟨true,548313⟩⟩,
        ⟨⟨false,59257⟩,⟨false,59850⟩⟩, ⟨⟨true,6630⟩,⟨true,6392⟩⟩,
        ⟨⟨false,632⟩,⟨false,833⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6113454118395⟩,⟨false,6115686882101⟩⟩, [
        ⟨⟨false,6090275875596⟩,⟨false,6092521148389⟩⟩,
        ⟨⟨true,491839191840⟩,⟨true,491207520026⟩⟩,
        ⟨⟨false,46181319231⟩,⟨false,46274489926⟩⟩, ⟨⟨true,4557979554⟩,⟨true,4545319852⟩⟩,
        ⟨⟨false,462638677⟩,⟨false,464297027⟩⟩, ⟨⟨true,48343994⟩,⟨true,48130923⟩⟩,
        ⟨⟨false,5090141⟩,⟨false,5117334⟩⟩, ⟨⟨true,548657⟩,⟨true,545048⟩⟩,
        ⟨⟨false,58885⟩,⟨false,59530⟩⟩, ⟨⟨true,6607⟩,⟨true,6325⟩⟩,
        ⟨⟨false,611⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6113454118395⟩,⟨false,6115686882101⟩⟩,
        ⟨⟨true,494121453458⟩,⟨true,493488987805⟩⟩,
        ⟨⟨false,46413551559⟩,⟨false,46507003446⟩⟩, ⟨⟨true,4582191928⟩,⟨true,4569481867⟩⟩,
        ⟨⟨false,465194137⟩,⟨false,466860114⟩⟩, ⟨⟨true,48618767⟩,⟨true,48404618⟩⟩,
        ⟨⟨false,5119751⟩,⟨false,5147093⟩⟩, ⟨⟨true,551905⟩,⟨true,548282⟩⟩,
        ⟨⟨false,59241⟩,⟨false,59882⟩⟩, ⟨⟨true,6647⟩,⟨true,6361⟩⟩,
        ⟨⟨false,616⟩,⟨false,865⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6202368084521⟩,⟨false,6204629514911⟩⟩, [
        ⟨⟨false,6179106897087⟩,⟨false,6181381065095⟩⟩,
        ⟨⟨true,488084179800⟩,⟨true,487446092860⟩⟩,
        ⟨⟨false,46346638528⟩,⟨false,46440312649⟩⟩, ⟨⟨true,4550417974⟩,⟨true,4537726171⟩⟩,
        ⟨⟨false,462996492⟩,⟨false,464656984⟩⟩, ⟨⟨true,48326564⟩,⟨true,48113329⟩⟩,
        ⟨⟨false,5090991⟩,⟨false,5118237⟩⟩, ⟨⟨true,548635⟩,⟨true,544978⟩⟩,
        ⟨⟨false,58869⟩,⟨false,59562⟩⟩, ⟨⟨true,6623⟩,⟨true,6293⟩⟩,
        ⟨⟨false,595⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6202368084521⟩,⟨false,6204629514911⟩⟩,
        ⟨⟨true,490362647985⟩,⟨true,489723772077⟩⟩,
        ⟨⟨false,46579050456⟩,⟨false,46673005676⟩⟩, ⟨⟨true,4574621594⟩,⟨true,4561879419⟩⟩,
        ⟨⟨false,465552389⟩,⟨false,467220509⟩⟩, ⟨⟨true,48601316⟩,⟨true,48387000⟩⟩,
        ⟨⟨false,5120602⟩,⟨false,5147996⟩⟩, ⟨⟨true,551883⟩,⟨true,548211⟩⟩,
        ⟨⟨false,59225⟩,⟨false,59914⟩⟩, ⟨⟨true,6663⟩,⟨true,6329⟩⟩,
        ⟨⟨false,600⟩,⟨false,897⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6241997791046⟩,⟨false,6244276181298⟩⟩, [
        ⟨⟨false,6218630326984⟩,⟨false,6220921615311⟩⟩,
        ⟨⟨true,485210517831⟩,⟨true,484569364789⟩⟩,
        ⟨⟨false,46558521984⟩,⟨false,46652612628⟩⟩, ⟨⟨true,4534573787⟩,⟨true,4521838242⟩⟩,
        ⟨⟨false,464197632⟩,⟨false,465862342⟩⟩, ⟨⟨true,48234329⟩,⟨true,48020648⟩⟩,
        ⟨⟨false,5098144⟩,⟨false,5125472⟩⟩, ⟨⟨true,548096⟩,⟨true,544387⟩⟩,
        ⟨⟨false,58889⟩,⟨false,59630⟩⟩, ⟨⟨true,6639⟩,⟨true,6261⟩⟩,
        ⟨⟨false,579⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6241997791046⟩,⟨false,6244276181298⟩⟩,
        ⟨⟨true,487481039072⟩,⟨true,486839101766⟩⟩,
        ⟨⟨false,46791536378⟩,⟨false,46885908236⟩⟩, ⟨⟨true,4558731127⟩,⟨true,4545945170⟩⟩,
        ⟨⟨false,466757129⟩,⟨false,468429472⟩⟩, ⟨⟨true,48508797⟩,⟨true,48294034⟩⟩,
        ⟨⟨false,5127777⟩,⟨false,5155254⟩⟩, ⟨⟨true,551342⟩,⟨true,547618⟩⟩,
        ⟨⟨false,59245⟩,⟨false,59982⟩⟩, ⟨⟨true,6679⟩,⟨true,6297⟩⟩,
        ⟨⟨false,584⟩,⟨false,929⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6259085599353⟩,⟨false,6261373138717⟩⟩, [
        ⟨⟨false,6235626287952⟩,⟨false,6237926806041⟩⟩,
        ⟨⟨true,483453275922⟩,⟨true,482810443463⟩⟩,
        ⟨⟨false,46741489617⟩,⟨false,46835856606⟩⟩, ⟨⟨true,4515387029⟩,⟨true,4502610499⟩⟩,
        ⟨⟨false,466224026⟩,⟨false,467894246⟩⟩, ⟨⟨true,48018814⟩,⟨true,47804406⟩⟩,
        ⟨⟨false,5121205⟩,⟨false,5148661⟩⟩, ⟨⟨true,545630⟩,⟨true,541866⟩⟩,
        ⟨⟨false,59136⟩,⟨false,59925⟩⟩, ⟨⟨true,6635⟩,⟨true,6209⟩⟩,
        ⟨⟨false,563⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6259085599353⟩,⟨false,6261373138717⟩⟩,
        ⟨⟨true,485714164773⟩,⟨true,485070551510⟩⟩,
        ⟨⟨false,46975521287⟩,⟨false,47070169878⟩⟩, ⟨⟨true,4539436165⟩,⟨true,4526609126⟩⟩,
        ⟨⟨false,468795111⟩,⟨false,470472982⟩⟩, ⟨⟨true,48292033⟩,⟨true,48076540⟩⟩,
        ⟨⟨false,5150973⟩,⟨false,5178582⟩⟩, ⟨⟨true,548863⟩,⟨true,545081⟩⟩,
        ⟨⟨false,59492⟩,⟨false,60278⟩⟩, ⟨⟨true,6675⟩,⟨true,6245⟩⟩,
        ⟨⟨false,568⟩,⟨false,961⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,602616949839⟩,⟨true,592044722649⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,602616949839⟩,⟨true,592044722649⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z23B1
