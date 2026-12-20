import Discharge.CalEarly.P2Z51D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z51B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z51D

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

private def midA : Iv := ⟨⟨false,14751129125015⟩,⟨false,14753207139354⟩⟩
private def halfA : Iv := ⟨⟨false,3798054073832⟩,⟨false,3798101743668⟩⟩
private def midB : Iv := ⟨⟨false,22560418059524⟩,⟨false,22562611650780⟩⟩
private def halfB : Iv := ⟨⟨false,4011234860675⟩,⟨false,4011302767762⟩⟩
private def midDiff : Iv := ⟨⟨true,7809404511427⟩,⟨true,7809288934508⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889501264043⟩,⟨true,3889441433432⟩⟩,
    ⟨⟨false,129416827065⟩,⟨false,129417250707⟩⟩, ⟨⟨false,821507805⟩,⟨false,821605741⟩⟩,
    ⟨⟨true,15687388⟩,⟨true,15686371⟩⟩, ⟨⟨true,775415⟩,⟨true,775347⟩⟩,
    ⟨⟨false,14940⟩,⟨false,14945⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889441415387⟩,⟨false,3889501314562⟩⟩,
    ⟨⟨false,131991634187⟩,⟨false,131992623362⟩⟩, ⟨⟨false,1174200571⟩,⟨false,1174298310⟩⟩,
    ⟨⟨true,13619999⟩,⟨true,13619873⟩⟩, ⟨⟨true,1042528⟩,⟨true,1042430⟩⟩,
    ⟨⟨false,10939⟩,⟨false,10942⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1164109509294⟩,⟨false,1164439867820⟩⟩, [
        ⟨⟨false,1157853382540⟩,⟨false,1158187444446⟩⟩,
        ⟨⟨true,119860699278⟩,⟨true,119754692217⟩⟩,
        ⟨⟨false,12464544645⟩,⟨false,12483571151⟩⟩, ⟨⟨true,1308234935⟩,⟨true,1305347205⟩⟩,
        ⟨⟨false,137513790⟩,⟨false,137918463⟩⟩, ⟨⟨true,14623157⟩,⟨true,14568961⟩⟩,
        ⟨⟨false,1551857⟩,⟨false,1558932⟩⟩, ⟨⟨true,167065⟩,⟨true,166136⟩⟩,
        ⟨⟨false,17860⟩,⟨false,18006⟩⟩, ⟨⟨true,1969⟩,⟨true,1911⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1164109509294⟩,⟨false,1164439867820⟩⟩,
        ⟨⟨true,120515954677⟩,⟨true,120409883311⟩⟩,
        ⟨⟨false,12533568794⟩,⟨false,12552652628⟩⟩, ⟨⟨true,1315559692⟩,⟨true,1312660226⟩⟩,
        ⟨⟨false,138292788⟩,⟨false,138699347⟩⟩, ⟨⟨true,14706839⟩,⟨true,14652366⟩⟩,
        ⟨⟨false,1560831⟩,⟨false,1567945⟩⟩, ⟨⟨true,168038⟩,⟨true,167105⟩⟩,
        ⟨⟨false,17963⟩,⟨false,18113⟩⟩, ⟨⟨true,1977⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1965774810277⟩,⟨false,1966281691144⟩⟩, [
        ⟨⟨false,1957256926034⟩,⟨false,1957769639697⟩⟩,
        ⟨⟨true,179603036898⟩,⟨true,179433952677⟩⟩,
        ⟨⟨false,16974801937⟩,⟨false,17002717865⟩⟩, ⟨⟨true,1654105610⟩,⟨true,1650195689⟩⟩,
        ⟨⟨false,164169209⟩,⟨false,164681495⟩⟩, ⟨⟨true,16715224⟩,⟨true,16650199⟩⟩,
        ⟨⟨false,1715856⟩,⟨false,1724018⟩⟩, ⟨⟨true,180219⟩,⟨true,179155⟩⟩,
        ⟨⟨false,18883⟩,⟨false,19083⟩⟩, ⟨⟨true,2078⟩,⟨true,1971⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1965774810277⟩,⟨false,1966281691144⟩⟩,
        ⟨⟨true,180431238884⟩,⟨true,180262078746⟩⟩,
        ⟨⟨false,17057193603⟩,⟨false,17085182200⟩⟩, ⟨⟨true,1662476533⟩,⟨true,1658552471⟩⟩,
        ⟨⟨false,165030463⟩,⟨false,165544927⟩⟩, ⟨⟨true,16805475⟩,⟨true,16740141⟩⟩,
        ⟨⟨false,1725355⟩,⟨false,1733556⟩⟩, ⟨⟨true,181232⟩,⟨true,180167⟩⟩,
        ⟨⟨false,18988⟩,⟨false,19194⟩⟩, ⟨⟨true,2086⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2501656069167⟩,⟨false,2502247185754⟩⟩, [
        ⟨⟨false,2492559302055⟩,⟨false,2493157165706⟩⟩,
        ⟨⟨true,204094720955⟩,⟨true,203888124045⟩⟩,
        ⟨⟨false,18129170035⟩,⟨false,18160650830⟩⟩, ⟨⟨true,1710465326⟩,⟨true,1706285655⟩⟩,
        ⟨⟨false,166962954⟩,⟨false,167493977⟩⟩, ⟨⟨true,16858566⟩,⟨true,16792272⟩⟩,
        ⟨⟨false,1723191⟩,⟨false,1731470⟩⟩, ⟨⟨true,180633⟩,⟨true,179518⟩⟩,
        ⟨⟨false,18883⟩,⟨false,19131⟩⟩, ⟨⟨true,2110⟩,⟨true,1955⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2501656069167⟩,⟨false,2502247185754⟩⟩,
        ⟨⟨true,204951056240⟩,⟨true,204744377269⟩⟩,
        ⟨⟨false,18212962675⟩,⟨false,18244519148⟩⟩, ⟨⟨true,1718907805⟩,⟨true,1714713686⟩⟩,
        ⟨⟨false,167827894⟩,⟨false,168361123⟩⟩, ⟨⟨true,16949014⟩,⟨true,16882406⟩⟩,
        ⟨⟨false,1732700⟩,⟨false,1741018⟩⟩, ⟨⟨true,181647⟩,⟨true,180530⟩⟩,
        ⟨⟨false,18988⟩,⟨false,19242⟩⟩, ⟨⟨true,2118⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2849368523942⟩,⟨false,2849992595215⟩⟩, [
        ⟨⟨false,2840211773778⟩,⟨false,2840842759611⟩⟩,
        ⟨⟨true,209859473613⟩,⟨true,209630292851⟩⟩,
        ⟨⟨false,18248480200⟩,⟨false,18280904219⟩⟩, ⟨⟨true,1713244942⟩,⟨true,1709031601⟩⟩,
        ⟨⟨false,167029813⟩,⟨false,167562030⟩⟩, ⟨⟨true,16860316⟩,⟨true,16793941⟩⟩,
        ⟨⟨false,1723214⟩,⟨false,1731542⟩⟩, ⟨⟨true,180665⟩,⟨true,179502⟩⟩,
        ⟨⟨false,18867⟩,⟨false,19163⟩⟩, ⟨⟨true,2142⟩,⟨true,1939⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2849368523942⟩,⟨false,2849992595215⟩⟩,
        ⟨⟨true,210717191982⟩,⟨true,210487926178⟩⟩,
        ⟨⟨false,18332306449⟩,⟨false,18364806396⟩⟩, ⟨⟨true,1721688279⟩,⟨true,1717460481⟩⟩,
        ⟨⟨false,167894776⟩,⟨false,168429199⟩⟩, ⟨⟨true,16950765⟩,⟨true,16884077⟩⟩,
        ⟨⟨false,1732723⟩,⟨false,1741090⟩⟩, ⟨⟨true,181679⟩,⟨true,180514⟩⟩,
        ⟨⟨false,18972⟩,⟨false,19274⟩⟩, ⟨⟨true,2150⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3068363337516⟩,⟨false,3069008995992⟩⟩, [
        ⟨⟨false,3059180743380⟩,⟨false,3059833433841⟩⟩,
        ⟨⟨true,207062117577⟩,⟨true,206818995893⟩⟩,
        ⟨⟨false,18299848741⟩,⟨false,18332664520⟩⟩, ⟨⟨true,1712167697⟩,⟨true,1707941782⟩⟩,
        ⟨⟨false,167054075⟩,⟨false,167586734⟩⟩, ⟨⟨true,16859762⟩,⟨true,16793332⟩⟩,
        ⟨⟨false,1723208⟩,⟨false,1731585⟩⟩, ⟨⟨true,180681⟩,⟨true,179470⟩⟩,
        ⟨⟨false,18851⟩,⟨false,19195⟩⟩, ⟨⟨true,2158⟩,⟨true,1907⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3068363337516⟩,⟨false,3069008995992⟩⟩,
        ⟨⟨true,207919292482⟩,⟨true,207676089017⟩⟩,
        ⟨⟨false,18383687206⟩,⟨false,18416578970⟩⟩, ⟨⟨true,1720610745⟩,⟨true,1716370372⟩⟩,
        ⟨⟨false,167919043⟩,⟨false,168453910⟩⟩, ⟨⟨true,16950211⟩,⟨true,16883468⟩⟩,
        ⟨⟨false,1732717⟩,⟨false,1741133⟩⟩, ⟨⟨true,181695⟩,⟨true,180482⟩⟩,
        ⟨⟨false,18956⟩,⟨false,19306⟩⟩, ⟨⟨true,2166⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3202240591272⟩,⟨false,3202910347520⟩⟩, [
        ⟨⟨false,3192933016099⟩,⟨false,3193610110671⟩⟩,
        ⟨⟨true,201402241968⟩,⟨true,201150258982⟩⟩,
        ⟨⟨false,18549033668⟩,⟨false,18582522087⟩⟩, ⟨⟨true,1700791673⟩,⟨true,1696519308⟩⟩,
        ⟨⟨false,167590355⟩,⟨false,168126143⟩⟩, ⟨⟨true,16833788⟩,⟨true,16767123⟩⟩,
        ⟨⟨false,1724475⟩,⟨false,1732909⟩⟩, ⟨⟨true,180639⟩,⟨true,179380⟩⟩,
        ⟨⟨false,18835⟩,⟨false,19227⟩⟩, ⟨⟨true,2174⟩,⟨true,1875⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3202240591272⟩,⟨false,3202910347520⟩⟩,
        ⟨⟨true,202253709954⟩,⟨true,202001653269⟩⟩,
        ⟨⟨false,18633141293⟩,⟨false,18666705543⟩⟩, ⟨⟨true,1709221687⟩,⟨true,1704934830⟩⟩,
        ⟨⟨false,168455970⟩,⟨false,168993970⟩⟩, ⟨⟨true,16924206⟩,⟨true,16857228⟩⟩,
        ⟨⟨false,1733987⟩,⟨false,1742458⟩⟩, ⟨⟨true,181653⟩,⟨true,180392⟩⟩,
        ⟨⟨false,18940⟩,⟨false,19338⟩⟩, ⟨⟨true,2182⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3281683595310⟩,⟨false,3282374227716⟩⟩, [
        ⟨⟨false,3272166930719⟩,⟨false,3272865197042⟩⟩,
        ⟨⟨true,195694549770⟩,⟨true,195436813163⟩⟩,
        ⟨⟨false,18965963141⟩,⟨false,19000197720⟩⟩, ⟨⟨true,1669914947⟩,⟨true,1665566241⟩⟩,
        ⟨⟨false,169907200⟩,⟨false,170450738⟩⟩, ⟨⟨true,16657772⟩,⟨true,16590310⟩⟩,
        ⟨⟨false,1737989⟩,⟨false,1746532⟩⟩, ⟨⟨true,179610⟩,⟨true,178300⟩⟩,
        ⟨⟨false,18894⟩,⟨false,19334⟩⟩, ⟨⟨true,2189⟩,⟨true,1842⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3281683595310⟩,⟨false,3282374227716⟩⟩,
        ⟨⟨true,196530533938⟩,⟨true,196272732242⟩⟩,
        ⟨⟨false,19051232818⟩,⟨false,19085543235⟩⟩, ⟨⟨true,1678256655⟩,⟨true,1673893391⟩⟩,
        ⟨⟨false,170779601⟩,⟨false,171325367⟩⟩, ⟨⟨true,16747664⟩,⟨true,16679886⟩⟩,
        ⟨⟨false,1747544⟩,⟨false,1756124⟩⟩, ⟨⟨true,180622⟩,⟨true,179307⟩⟩,
        ⟨⟨false,18999⟩,⟨false,19446⟩⟩, ⟨⟨true,2197⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3327443000371⟩,⟨false,3328149507818⟩⟩, [
        ⟨⟨false,3317687295058⟩,⟨false,3318401647203⟩⟩,
        ⟨⟨true,191054731704⟩,⟨true,190793218349⟩⟩,
        ⟨⟨false,19442214684⟩,⟨false,19477117458⟩⟩, ⟨⟨true,1620683938⟩,⟨true,1616239932⟩⟩,
        ⟨⟨false,175031849⟩,⟨false,175587870⟩⟩, ⟨⟨true,16120735⟩,⟨true,16051601⟩⟩,
        ⟨⟨false,1794627⟩,⟨false,1803410⟩⟩, ⟨⟨true,173617⟩,⟨true,172236⟩⟩,
        ⟨⟨false,19511⟩,⟨false,20002⟩⟩, ⟨⟨true,2142⟩,⟨true,1747⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3327443000371⟩,⟨false,3328149507818⟩⟩,
        ⟨⟨true,191866006146⟩,⟨true,191604433796⟩⟩,
        ⟨⟨false,19530056591⟩,⟨false,19565035843⟩⟩, ⟨⟨true,1628756047⟩,⟨true,1624297300⟩⟩,
        ⟨⟨false,175932693⟩,⟨false,176490974⟩⟩, ⟨⟨true,16207609⟩,⟨true,16138151⟩⟩,
        ⟨⟨false,1804506⟩,⟨false,1813328⟩⟩, ⟨⟨true,174597⟩,⟨true,173208⟩⟩,
        ⟨⟨false,19621⟩,⟨false,20117⟩⟩, ⟨⟨true,2150⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3126116394126⟩,⟨false,3127446526970⟩⟩, [
        ⟨⟨false,3108508601920⟩,⟨false,3109844880264⟩⟩,
        ⟨⟨true,329558641435⟩,⟨true,329206562602⟩⟩,
        ⟨⟨false,35077028399⟩,⟨false,35138535738⟩⟩, ⟨⟨true,3768759522⟩,⟨true,3759428311⟩⟩,
        ⟨⟨false,405190753⟩,⟨false,406509861⟩⟩, ⟨⟨true,44084525⟩,⟨true,43905617⟩⟩,
        ⟨⟨false,4781672⟩,⟨false,4805324⟩⟩, ⟨⟨true,526336⟩,⟨true,523241⟩⟩,
        ⟨⟨false,57500⟩,⟨false,57926⟩⟩, ⟨⟨true,6419⟩,⟨true,6329⟩⟩,
        ⟨⟨false,678⟩,⟨false,734⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3126116394126⟩,⟨false,3127446526970⟩⟩,
        ⟨⟨true,331446556036⟩,⟨true,331093760957⟩⟩,
        ⟨⟨false,35280436794⟩,⟨false,35342178150⟩⟩, ⟨⟨true,3790844422⟩,⟨true,3781469906⟩⟩,
        ⟨⟨false,407591341⟩,⟨false,408917221⟩⟩, ⟨⟨true,44348206⟩,⟨true,44168320⟩⟩,
        ⟨⟨false,4810554⟩,⟨false,4834333⟩⟩, ⟨⟨true,529543⟩,⟨true,526429⟩⟩,
        ⟨⟨false,57855⟩,⟨false,58280⟩⟩, ⟨⟨true,6457⟩,⟨true,6370⟩⟩,
        ⟨⟨false,683⟩,⟨false,738⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4763050784978⟩,⟨false,4764961318174⟩⟩, [
        ⟨⟨false,4740558390268⟩,⟨false,4742478284997⟩⟩,
        ⟨⟨true,455058425559⟩,⟨true,454550109590⟩⟩,
        ⟨⟨false,44816995556⟩,⟨false,44900079247⟩⟩, ⟨⟨true,4536496617⟩,⟨true,4524668278⟩⟩,
        ⟨⟨false,465932249⟩,⟨false,467518066⟩⟩, ⟨⟨true,48978844⟩,⟨true,48772657⟩⟩,
        ⟨⟨false,5175005⟩,⟨false,5201404⟩⟩, ⟨⟨true,558658⟩,⟨true,555264⟩⟩,
        ⟨⟨false,60107⟩,⟨false,60595⟩⟩, ⟨⟨true,6662⟩,⟨true,6520⟩⟩,
        ⟨⟨false,674⟩,⟨false,779⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4763050784978⟩,⟨false,4764961318174⟩⟩,
        ⟨⟨true,457330270911⟩,⟨true,456821086741⟩⟩,
        ⟨⟨false,45050867538⟩,⟨false,45134231636⟩⟩, ⟨⟨true,4561029203⟩,⟨true,4549150910⟩⟩,
        ⟨⟨false,468530124⟩,⟨false,470123505⟩⟩, ⟨⟨true,49258682⟩,⟨true,49051431⟩⟩,
        ⟨⟨false,5205207⟩,⟨false,5231739⟩⟩, ⟨⟨true,561972⟩,⟨true,558558⟩⟩,
        ⟨⟨false,60472⟩,⟨false,60962⟩⟩, ⟨⟨true,6702⟩,⟨true,6562⟩⟩,
        ⟨⟨false,679⟩,⟨false,783⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5592224575203⟩,⟨false,5594370907107⟩⟩, [
        ⟨⟨false,5568768866443⟩,⟨false,5570925715240⟩⟩,
        ⟨⟨true,494401773724⟩,⟨true,493825168668⟩⟩,
        ⟨⟨false,46737988949⟩,⟨false,46827540725⟩⟩, ⟨⟨true,4633518384⟩,⟨true,4621191724⟩⟩,
        ⟨⟨false,470894570⟩,⟨false,472515791⟩⟩, ⟨⟨true,49241325⟩,⟨true,49032697⟩⟩,
        ⟨⟨false,5188835⟩,⟨false,5215427⟩⟩, ⟨⟨true,559437⟩,⟨true,555990⟩⟩,
        ⟨⟨false,60127⟩,⟨false,60663⟩⟩, ⟨⟨true,6694⟩,⟨true,6504⟩⟩,
        ⟨⟨false,658⟩,⟨false,811⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5592224575203⟩,⟨false,5594370907107⟩⟩,
        ⟨⟨true,496722053609⟩,⟨true,496144549105⟩⟩,
        ⟨⟨false,46974349411⟩,⟨false,47064188131⟩⟩, ⟨⟨true,4658182001⟩,⟨true,4645804771⟩⟩,
        ⟨⟨false,473499393⟩,⟨false,475128220⟩⟩, ⟨⟨true,49521543⟩,⟨true,49311845⟩⟩,
        ⟨⟨false,5219059⟩,⟨false,5245783⟩⟩, ⟨⟨true,562752⟩,⟨true,559286⟩⟩,
        ⟨⟨false,60492⟩,⟨false,61030⟩⟩, ⟨⟨true,6734⟩,⟨true,6546⟩⟩,
        ⟨⟨false,663⟩,⟨false,815⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5998525616132⟩,⟨false,6000759273371⟩⟩, [
        ⟨⟨false,5974990779457⟩,⟨false,5977235124379⟩⟩,
        ⟨⟨true,501649729000⟩,⟨true,501043337592⟩⟩,
        ⟨⟨false,46895404476⟩,⟨false,46986247396⟩⟩, ⟨⟨true,4637335295⟩,⟨true,4624960700⟩⟩,
        ⟨⟨false,470989633⟩,⟨false,472612602⟩⟩, ⟨⟨true,49243887⟩,⟨true,49035159⟩⟩,
        ⟨⟨false,5188882⟩,⟨false,5215522⟩⟩, ⟨⟨true,559469⟩,⟨true,555974⟩⟩,
        ⟨⟨false,60111⟩,⟨false,60695⟩⟩, ⟨⟨true,6726⟩,⟨true,6488⟩⟩,
        ⟨⟨false,642⟩,⟨false,843⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5998525616132⟩,⟨false,6000759273371⟩⟩,
        ⟨⟨true,503971908304⟩,⟨true,503364612156⟩⟩,
        ⟨⟨false,47131812724⟩,⟨false,47222942969⟩⟩, ⟨⟨true,4662000176⟩,⟨true,4649574994⟩⟩,
        ⟨⟨false,473594489⟩,⟨false,475225063⟩⟩, ⟨⟨true,49524106⟩,⟨true,49314309⟩⟩,
        ⟨⟨false,5219106⟩,⟨false,5245878⟩⟩, ⟨⟨true,562784⟩,⟨true,559270⟩⟩,
        ⟨⟨false,60476⟩,⟨false,61062⟩⟩, ⟨⟨true,6766⟩,⟨true,6530⟩⟩,
        ⟨⟨false,647⟩,⟨false,847⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6191110418070⟩,⟨false,6193386672039⟩⟩, [
        ⟨⟨false,6167554338393⟩,⟨false,6169841386545⟩⟩,
        ⟨⟨true,499322693173⟩,⟨true,498703081679⟩⟩,
        ⟨⟨false,46937616488⟩,⟨false,47028784410⟩⟩, ⟨⟨true,4636452856⟩,⟨true,4624068097⟩⟩,
        ⟨⟨false,471009546⟩,⟨false,472632879⟩⟩, ⟨⟨true,49243435⟩,⟨true,49034654⟩⟩,
        ⟨⟨false,5188874⟩,⟨false,5215562⟩⟩, ⟨⟨true,559486⟩,⟨true,555943⟩⟩,
        ⟨⟨false,60095⟩,⟨false,60727⟩⟩, ⟨⟨true,6743⟩,⟨true,6457⟩⟩,
        ⟨⟨false,626⟩,⟨false,875⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6191110418070⟩,⟨false,6193386672039⟩⟩,
        ⟨⟨true,501644427390⟩,⟨true,501023913695⟩⟩,
        ⟨⟨false,47174034780⟩,⟨false,47265490031⟩⟩, ⟨⟨true,4661117497⟩,⟨true,4648682151⟩⟩,
        ⟨⟨false,473614407⟩,⟨false,475245346⟩⟩, ⟨⟨true,49523654⟩,⟨true,49313804⟩⟩,
        ⟨⟨false,5219098⟩,⟨false,5245918⟩⟩, ⟨⟨true,562801⟩,⟨true,559239⟩⟩,
        ⟨⟨false,60460⟩,⟨false,61094⟩⟩, ⟨⟨true,6783⟩,⟨true,6499⟩⟩,
        ⟨⟨false,631⟩,⟨false,879⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6279410876456⟩,⟨false,6281715826917⟩⟩, [
        ⟨⟨false,6255772419518⟩,⟨false,6258088377963⟩⟩,
        ⟨⟨true,495593202251⟩,⟨true,494967535260⟩⟩,
        ⟨⟨false,47101831232⟩,⟨false,47193472813⟩⟩, ⟨⟨true,4628940726⟩,⟨true,4616525844⟩⟩,
        ⟨⟨false,471365083⟩,⟨false,472990436⟩⟩, ⟨⟨true,49226116⟩,⟨true,49017175⟩⟩,
        ⟨⟨false,5189717⟩,⟨false,5216460⟩⟩, ⟨⟨true,559465⟩,⟨true,555873⟩⟩,
        ⟨⟨false,60079⟩,⟨false,60759⟩⟩, ⟨⟨true,6759⟩,⟨true,6425⟩⟩,
        ⟨⟨false,610⟩,⟨false,907⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6279410876456⟩,⟨false,6281715826917⟩⟩,
        ⟨⟨true,497911168432⟩,⟨true,497284603779⟩⟩,
        ⟨⟨false,47338427947⟩,⟨false,47430356773⟩⟩, ⟨⟨true,4653596670⟩,⟨true,4641131185⟩⟩,
        ⟨⟨false,473970377⟩,⟨false,475603340⟩⟩, ⟨⟨true,49506311⟩,⟨true,49296300⟩⟩,
        ⟨⟨false,5219942⟩,⟨false,5246817⟩⟩, ⟨⟨true,562779⟩,⟨true,559169⟩⟩,
        ⟨⟨false,60444⟩,⟨false,61126⟩⟩, ⟨⟨true,6799⟩,⟨true,6467⟩⟩,
        ⟨⟨false,615⟩,⟨false,911⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6318575273300⟩,⟨false,6320897091721⟩⟩, [
        ⟨⟨false,6294831742563⟩,⟨false,6297164717440⟩⟩,
        ⟨⟨true,492752537076⟩,⟨true,492123980044⟩⟩,
        ⟨⟨false,47311336806⟩,⟨false,47403369831⟩⟩, ⟨⟨true,4613270184⟩,⟨true,4600814269⟩⟩,
        ⟨⟨false,472553384⟩,⟨false,474182689⟩⟩, ⟨⟨true,49134840⟩,⟨true,48925480⟩⟩,
        ⟨⟨false,5196795⟩,⟨false,5223618⟩⟩, ⟨⟨true,558928⟩,⟨true,555286⟩⟩,
        ⟨⟨false,60099⟩,⟨false,60827⟩⟩, ⟨⟨true,6775⟩,⟨true,6393⟩⟩,
        ⟨⟨false,594⟩,⟨false,939⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6318575273300⟩,⟨false,6320897091721⟩⟩,
        ⟨⟨true,495062644147⟩,⟨true,494433193731⟩⟩,
        ⟨⟨false,47548529490⟩,⟨false,47640849881⟩⟩, ⟨⟨true,4637880326⟩,⟨true,4625373782⟩⟩,
        ⟨⟨false,475162242⟩,⟨false,476799159⟩⟩, ⟨⟨true,49414756⟩,⟨true,49204325⟩⟩,
        ⟨⟨false,5227045⟩,⟨false,5254002⟩⟩, ⟨⟨true,562240⟩,⟨true,558582⟩⟩,
        ⟨⟨false,60464⟩,⟨false,61194⟩⟩, ⟨⟨true,6815⟩,⟨true,6435⟩⟩,
        ⟨⟨false,599⟩,⟨false,943⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6335379067775⟩,⟨false,6337709931947⟩⟩, [
        ⟨⟨false,6311545161485⟩,⟨false,6313887255186⟩⟩,
        ⟨⟨true,491023922577⟩,⟨true,490393770879⟩⟩,
        ⟨⟨false,47491384763⟩,⟨false,47583677103⟩⟩, ⟨⟨true,4594383204⟩,⟨true,4581888892⟩⟩,
        ⟨⟨false,474548795⟩,⟨false,476183259⟩⟩, ⟨⟨true,48922547⟩,⟨true,48712506⟩⟩,
        ⟨⟨false,5219518⟩,⟨false,5246466⟩⟩, ⟨⟨true,556499⟩,⟨true,552798⟩⟩,
        ⟨⟨false,60344⟩,⟨false,61122⟩⟩, ⟨⟨true,6771⟩,⟨true,6341⟩⟩,
        ⟨⟨false,578⟩,⟨false,971⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6335379067775⟩,⟨false,6337709931947⟩⟩,
        ⟨⟨true,493324548392⟩,⟨true,492693506389⟩⟩,
        ⟨⟨false,47729579104⟩,⟨false,47822159192⟩⟩, ⟨⟨true,4618886767⟩,⟨true,4606341732⟩⟩,
        ⟨⟨false,477169074⟩,⟨false,478811162⟩⟩, ⟨⟨true,49201232⟩,⟨true,48990118⟩⟩,
        ⟨⟨false,5249901⟩,⟨false,5276983⟩⟩, ⟨⟨true,559797⟩,⟨true,556081⟩⟩,
        ⟨⟨false,60711⟩,⟨false,61489⟩⟩, ⟨⟨true,6811⟩,⟨true,6383⟩⟩,
        ⟨⟨false,583⟩,⟨false,975⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,10572227190⟩,⟨false,0⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,10572227190⟩,⟨false,0⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z51B1
