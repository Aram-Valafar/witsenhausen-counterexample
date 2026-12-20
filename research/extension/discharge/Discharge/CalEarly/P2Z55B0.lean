import Discharge.CalEarly.P2Z55D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z55B0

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

private def midA : Iv := ⟨⟨false,14765675600399⟩,⟨false,14767753769937⟩⟩
private def halfA : Iv := ⟨⟨false,3798387851725⟩,⟨false,3798435558426⟩⟩
private def midB : Iv := ⟨⟨false,22575773732171⟩,⟨false,22577967544385⟩⟩
private def halfB : Iv := ⟨⟨false,4011710280042⟩,⟨false,4011778216026⟩⟩
private def midDiff : Iv := ⟨⟨true,7810213774449⟩,⟨true,7810098131769⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889920519367⟩,⟨true,3889860265141⟩⟩,
    ⟨⟨false,129419794269⟩,⟨false,129420218757⟩⟩, ⟨⟨false,822193235⟩,⟨false,822291189⟩⟩,
    ⟨⟨true,15680313⟩,⟨true,15679293⟩⟩, ⟨⟨true,775858⟩,⟨true,775790⟩⟩,
    ⟨⟨false,14928⟩,⟨false,14933⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889860475874⟩,⟨false,3889920341107⟩⟩,
    ⟨⟨false,131998560591⟩,⟨false,131999550690⟩⟩, ⟨⟨false,1174884724⟩,⟨false,1174982478⟩⟩,
    ⟨⟨true,13619161⟩,⟨true,13619032⟩⟩, ⟨⟨true,1043179⟩,⟨true,1043081⟩⟩,
    ⟨⟨false,10933⟩,⟨false,10937⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1166118231509⟩,⟨false,1166449380334⟩⟩, [
        ⟨⟨false,1159857440707⟩,⟨false,1160192342300⟩⟩,
        ⟨⟨true,120008923429⟩,⟨true,119902264391⟩⟩,
        ⟨⟨false,12473771050⟩,⟨false,12492917305⟩⟩, ⟨⟨true,1308583925⟩,⟨true,1305679018⟩⟩,
        ⟨⟨false,137482677⟩,⟨false,137889560⟩⟩, ⟨⟨true,14613200⟩,⟨true,14558739⟩⟩,
        ⟨⟨false,1550037⟩,⟨false,1557145⟩⟩, ⟨⟨true,166795⟩,⟨true,165864⟩⟩,
        ⟨⟨false,17820⟩,⟨false,17967⟩⟩, ⟨⟨true,1963⟩,⟨true,1905⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1166118231509⟩,⟨false,1166449380334⟩⟩,
        ⟨⟨true,120664346708⟩,⟨true,120557625473⟩⟩,
        ⟨⟨false,12542779943⟩,⟨false,12561983582⟩⟩, ⟨⟨true,1315903621⟩,⟨true,1312986946⟩⟩,
        ⟨⟨false,138260768⟩,⟨false,138669545⟩⟩, ⟨⟨true,14696747⟩,⟨true,14642011⟩⟩,
        ⟨⟨false,1558992⟩,⟨false,1566137⟩⟩, ⟨⟨true,167769⟩,⟨true,166831⟩⟩,
        ⟨⟨false,17924⟩,⟨false,18074⟩⟩, ⟨⟨true,1975⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1968780909838⟩,⟨false,1969288944192⟩⟩, [
        ⟨⟨false,1960258613102⟩,⟨false,1960772553102⟩⟩,
        ⟨⟨true,179784784507⟩,⟨true,179614650092⟩⟩,
        ⟨⟨false,16983484829⟩,⟨false,17011573290⟩⟩, ⟨⟨true,1654190759⟩,⟨true,1650258332⟩⟩,
        ⟨⟨false,164100055⟩,⟨false,164615028⟩⟩, ⟨⟨true,16701015⟩,⟨true,16635686⟩⟩,
        ⟨⟨false,1713592⟩,⟨false,1721793⟩⟩, ⟨⟨true,179901⟩,⟨true,178842⟩⟩,
        ⟨⟨false,18835⟩,⟨false,19040⟩⟩, ⟨⟨true,2072⟩,⟨true,1965⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1968780909838⟩,⟨false,1969288944192⟩⟩,
        ⟨⟨true,180613020202⟩,⟨true,180442812744⟩⟩,
        ⟨⟨false,17065842282⟩,⟨false,17094003472⟩⟩, ⟨⟨true,1662554481⟩,⟨true,1658607874⟩⟩,
        ⟨⟨false,164960183⟩,⟨false,165477343⟩⟩, ⟨⟨true,16791110⟩,⟨true,16725471⟩⟩,
        ⟨⟨false,1723074⟩,⟨false,1731306⟩⟩, ⟨⟨true,180919⟩,⟨true,179850⟩⟩,
        ⟨⟨false,18946⟩,⟨false,19150⟩⟩, ⟨⟨true,2084⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2505068220736⟩,⟨false,2505660645360⟩⟩, [
        ⟨⟨false,2495967866428⟩,⟨false,2496567119662⟩⟩,
        ⟨⟨true,204267438042⟩,⟨true,204059550496⟩⟩,
        ⟨⟨false,18136186827⟩,⟨false,18167858561⟩⟩, ⟨⟨true,1710414104⟩,⟨true,1706210897⟩⟩,
        ⟨⟨false,166884262⟩,⟨false,167418018⟩⟩, ⟨⟨true,16843742⟩,⟨true,16777137⟩⟩,
        ⟨⟨false,1720889⟩,⟨false,1729206⟩⟩, ⟨⟨true,180313⟩,⟨true,179202⟩⟩,
        ⟨⟨false,18835⟩,⟨false,19088⟩⟩, ⟨⟨true,2104⟩,⟨true,1949⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2505068220736⟩,⟨false,2505660645360⟩⟩,
        ⟨⟨true,205123738422⟩,⟨true,204915771874⟩⟩,
        ⟨⟨false,18219940495⟩,⟨false,18251687956⟩⟩, ⟨⟨true,1718849067⟩,⟨true,1714631378⟩⟩,
        ⟨⟨false,167748058⟩,⟨false,168284024⟩⟩, ⟨⟨true,16934033⟩,⟨true,16867115⟩⟩,
        ⟨⟨false,1730380⟩,⟨false,1738729⟩⟩, ⟨⟨true,181332⟩,⟨true,180211⟩⟩,
        ⟨⟨false,18946⟩,⟨false,19198⟩⟩, ⟨⟨true,2116⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2852873284775⟩,⟨false,2853498728389⟩⟩, [
        ⟨⟨false,2843713231042⟩,⟨false,2844345672154⟩⟩,
        ⟨⟨true,210015613878⟩,⟨true,209784999716⟩⟩,
        ⟨⟨false,18254927256⟩,⟨false,18287544678⟩⟩, ⟨⟨true,1713175697⟩,⟨true,1708938813⟩⟩,
        ⟨⟨false,166950563⟩,⟨false,167485513⟩⟩, ⟨⟨true,16845474⟩,⟨true,16778791⟩⟩,
        ⟨⟨false,1720912⟩,⟨false,1729277⟩⟩, ⟨⟨true,180345⟩,⟨true,179186⟩⟩,
        ⟨⟨false,18819⟩,⟨false,19120⟩⟩, ⟨⟨true,2136⟩,⟨true,1933⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2852873284775⟩,⟨false,2853498728389⟩⟩,
        ⟨⟨true,210873288314⟩,⟨true,210642592195⟩⟩,
        ⟨⟨false,18338714254⟩,⟨false,18371407653⟩⟩, ⟨⟨true,1721611509⟩,⟨true,1717360135⟩⟩,
        ⟨⟨false,167814378⟩,⟨false,168351541⟩⟩, ⟨⟨true,16935765⟩,⟨true,16868770⟩⟩,
        ⟨⟨false,1730403⟩,⟨false,1738800⟩⟩, ⟨⟨true,181364⟩,⟨true,180195⟩⟩,
        ⟨⟨false,18930⟩,⟨false,19230⟩⟩, ⟨⟨true,2148⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3071817722030⟩,⟨false,3072464783771⟩⟩, [
        ⟨⟨false,3062631680404⟩,⟨false,3063285858879⟩⟩,
        ⟨⟨true,207207356253⟩,⟨true,206962718472⟩⟩,
        ⟨⟨false,18306580208⟩,⟨false,18339592524⟩⟩, ⟨⟨true,1712090509⟩,⟨true,1707840933⟩⟩,
        ⟨⟨false,166975050⟩,⟨false,167510442⟩⟩, ⟨⟨true,16844913⟩,⟨true,16778175⟩⟩,
        ⟨⟨false,1720907⟩,⟨false,1729320⟩⟩, ⟨⟨true,180361⟩,⟨true,179154⟩⟩,
        ⟨⟨false,18803⟩,⟨false,19152⟩⟩, ⟨⟨true,2152⟩,⟨true,1901⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3071817722030⟩,⟨false,3072464783771⟩⟩,
        ⟨⟨true,208064483207⟩,⟨true,207819766760⟩⟩,
        ⟨⟨false,18390379528⟩,⟨false,18423467886⟩⟩, ⟨⟨true,1720526030⟩,⟨true,1716261962⟩⟩,
        ⟨⟨false,167838873⟩,⟨false,168376478⟩⟩, ⟨⟨true,16935204⟩,⟨true,16868154⟩⟩,
        ⟨⟨false,1730398⟩,⟨false,1738843⟩⟩, ⟨⟨true,181380⟩,⟨true,180163⟩⟩,
        ⟨⟨false,18914⟩,⟨false,19262⟩⟩, ⟨⟨true,2164⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3205597059121⟩,⟨false,3206268227382⟩⟩, [
        ⟨⟨false,3196285821995⟩,⟨false,3196964415732⟩⟩,
        ⟨⟨true,201544475797⟩,⟨true,201290930655⟩⟩,
        ⟨⟨false,18556188731⟩,⟨false,18589878535⟩⟩, ⟨⟨true,1700682722⟩,⟨true,1696386339⟩⟩,
        ⟨⟨false,167513380⟩,⟨false,168051928⟩⟩, ⟨⟨true,16818815⟩,⟨true,16751841⟩⟩,
        ⟨⟨false,1722183⟩,⟨false,1730653⟩⟩, ⟨⟨true,180319⟩,⟨true,179064⟩⟩,
        ⟨⟨false,18787⟩,⟨false,19184⟩⟩, ⟨⟨true,2168⟩,⟨true,1869⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3205597059121⟩,⟨false,3206268227382⟩⟩,
        ⟨⟨true,202395879815⟩,⟨true,202142264153⟩⟩,
        ⟨⟨false,18640258242⟩,⟨false,18674023938⟩⟩, ⟨⟨true,1709105143⟩,⟨true,1704794235⟩⟩,
        ⟨⟨false,168377853⟩,⟨false,168918618⟩⟩, ⟨⟨true,16909072⟩,⟨true,16841789⟩⟩,
        ⟨⟨false,1731675⟩,⟨false,1740178⟩⟩, ⟨⟨true,181338⟩,⟨true,180073⟩⟩,
        ⟨⟨false,18898⟩,⟨false,19294⟩⟩, ⟨⟨true,2180⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3284941735686⟩,⟨false,3285633772625⟩⟩, [
        ⟨⟨false,3275421354465⟩,⟨false,3276121114521⟩⟩,
        ⟨⟨true,195839556420⟩,⟨true,195580233512⟩⟩,
        ⟨⟨false,18973222438⟩,⟨false,19007662594⟩⟩, ⟨⟨true,1669776126⟩,⟨true,1665402888⟩⟩,
        ⟨⟨false,169834090⟩,⟨false,170380441⟩⟩, ⟨⟨true,16642384⟩,⟨true,16574610⟩⟩,
        ⟨⟨false,1735740⟩,⟨false,1744320⟩⟩, ⟨⟨true,179288⟩,⟨true,177979⟩⟩,
        ⟨⟨false,18846⟩,⟨false,19292⟩⟩, ⟨⟨true,2183⟩,⟨true,1836⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3284941735686⟩,⟨false,3285633772625⟩⟩,
        ⟨⟨true,196675461469⟩,⟨true,196416076729⟩⟩,
        ⟨⟨false,19058455956⟩,⟨false,19092972005⟩⟩, ⟨⟨true,1678110033⟩,⟨true,1673722207⟩⟩,
        ⟨⟨false,170705373⟩,⟨false,171253953⟩⟩, ⟨⟨true,16732112⟩,⟨true,16664027⟩⟩,
        ⟨⟨false,1745272⟩,⟨false,1753883⟩⟩, ⟨⟨true,180302⟩,⟨true,178985⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19402⟩⟩, ⟨⟨true,2195⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3330621108214⟩,⟨false,3331329004596⟩⟩, [
        ⟨⟨false,3320861844575⟩,⟨false,3321577676343⟩⟩,
        ⟨⟨true,191205351433⟩,⟨true,190942240030⟩⟩,
        ⟨⟨false,19449153931⟩,⟨false,19484265178⟩⟩, ⟨⟨true,1620552065⟩,⟨true,1616083017⟩⟩,
        ⟨⟨false,174960702⟩,⟨false,175519615⟩⟩, ⟨⟨true,16104861⟩,⟨true,16035405⟩⟩,
        ⟨⟨false,1792458⟩,⟨false,1801282⟩⟩, ⟨⟨true,173283⟩,⟨true,171905⟩⟩,
        ⟨⟨false,19464⟩,⟨false,19962⟩⟩, ⟨⟨true,2136⟩,⟨true,1741⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3330621108214⟩,⟨false,3331329004596⟩⟩,
        ⟨⟨true,192016549979⟩,⟨true,191753382966⟩⟩,
        ⟨⟨false,19536960693⟩,⟨false,19572148473⟩⟩, ⟨⟨true,1628616122⟩,⟨true,1624132311⟩⟩,
        ⟨⟨false,175860468⟩,⟨false,176421643⟩⟩, ⟨⟨true,16191566⟩,⟨true,16121792⟩⟩,
        ⟨⟨false,1802318⟩,⟨false,1811169⟩⟩, ⟨⟨true,174264⟩,⟨true,172876⟩⟩,
        ⟨⟨false,19580⟩,⟨false,20078⟩⟩, ⟨⟨true,2148⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3132609685084⟩,⟨false,3133943676815⟩⟩, [
        ⟨⟨false,3114945175772⟩,⟨false,3116285305834⟩⟩,
        ⟨⟨true,330431270078⟩,⟨true,330078322290⟩⟩,
        ⟨⟨false,35189942799⟩,⟨false,35251621014⟩⟩, ⟨⟨true,3783014821⟩,⟨true,3773653529⟩⟩,
        ⟨⟨false,406950475⟩,⟨false,408274485⟩⟩, ⟨⟨true,44300273⟩,⟨true,44120608⟩⟩,
        ⟨⟨false,4807710⟩,⟨false,4831475⟩⟩, ⟨⟨true,529490⟩,⟨true,526376⟩⟩,
        ⟨⟨false,57874⟩,⟨false,58306⟩⟩, ⟨⟨true,6462⟩,⟨true,6375⟩⟩,
        ⟨⟨false,684⟩,⟨false,739⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3132609685084⟩,⟨false,3133943676815⟩⟩,
        ⟨⟨true,332326333990⟩,⟨true,331972665547⟩⟩,
        ⟨⟨false,35394235019⟩,⟨false,35456148314⟩⟩, ⟨⟨true,3805207894⟩,⟨true,3795803106⟩⟩,
        ⟨⟨false,409364142⟩,⟨false,410694962⟩⟩, ⟨⟨true,44565535⟩,⟨true,44384888⟩⟩,
        ⟨⟨false,4836779⟩,⟨false,4860678⟩⟩, ⟨⟨true,532714⟩,⟨true,529588⟩⟩,
        ⟨⟨false,58231⟩,⟨false,58664⟩⟩, ⟨⟨true,6502⟩,⟨true,6415⟩⟩,
        ⟨⟨false,687⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4772005093700⟩,⟨false,4773920909703⟩⟩, [
        ⟨⟨false,4749441104117⟩,⟨false,4751366274094⟩⟩,
        ⟨⟨true,456217202417⟩,⟨true,455707735610⟩⟩,
        ⟨⟨false,44959571977⟩,⟨false,45042876514⟩⟩, ⟨⟨true,4553663068⟩,⟨true,4541797259⟩⟩,
        ⟨⟨false,467967128⟩,⟨false,469558819⟩⟩, ⟨⟨true,49220282⟩,⟨true,49013217⟩⟩,
        ⟨⟨false,5203391⟩,⟨false,5229916⟩⟩, ⟨⟨true,562025⟩,⟨true,558616⟩⟩,
        ⟨⟨false,60501⟩,⟨false,60998⟩⟩, ⟨⟨true,6708⟩,⟨true,6569⟩⟩,
        ⟨⟨false,680⟩,⟨false,784⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4772005093700⟩,⟨false,4773920909703⟩⟩,
        ⟨⟨true,458497654472⟩,⟨true,457987314126⟩⟩,
        ⟨⟨false,45194465800⟩,⟨false,45278052013⟩⟩, ⟨⟨true,4578316685⟩,⟨true,4566400697⟩⟩,
        ⟨⟨false,470579262⟩,⟨false,472178557⟩⟩, ⟨⟨true,49501807⟩,⟨true,49293675⟩⟩,
        ⟨⟨false,5233791⟩,⟨false,5260454⟩⟩, ⟨⟨true,565360⟩,⟨true,561937⟩⟩,
        ⟨⟨false,60866⟩,⟨false,61365⟩⟩, ⟨⟨true,6748⟩,⟨true,6610⟩⟩,
        ⟨⟨false,683⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5601943566882⟩,⟨false,5604095667265⟩⟩, [
        ⟨⟨false,5578413061379⟩,⟨false,5580575671603⟩⟩,
        ⟨⟨true,495645425087⟩,⟨true,495067594550⟩⟩,
        ⟨⟨false,46886955160⟩,⟨false,46976741045⟩⟩, ⟨⟨true,4651114622⟩,⟨true,4638748954⟩⟩,
        ⟨⟨false,472956772⟩,⟨false,474584003⟩⟩, ⟨⟨true,49484477⟩,⟨true,49274957⟩⟩,
        ⟨⟨false,5217327⟩,⟨false,5244045⟩⟩, ⟨⟨true,562811⟩,⟨true,559347⟩⟩,
        ⟨⟨false,60521⟩,⟨false,61066⟩⟩, ⟨⟨true,6740⟩,⟨true,6553⟩⟩,
        ⟨⟨false,664⟩,⟨false,816⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5601943566882⟩,⟨false,5604095667265⟩⟩,
        ⟨⟨true,497974526480⟩,⟨true,497395790993⟩⟩,
        ⟨⟨false,47124351157⟩,⟨false,47214425285⟩⟩, ⟨⟨true,4675900128⟩,⟨true,4663483662⟩⟩,
        ⟨⟨false,475575904⟩,⟨false,477210791⟩⟩, ⟨⟨true,49766383⟩,⟨true,49555796⟩⟩,
        ⟨⟨false,5247747⟩,⟨false,5274603⟩⟩, ⟨⟨true,566147⟩,⟨true,562672⟩⟩,
        ⟨⟨false,60886⟩,⟨false,61433⟩⟩, ⟨⟨true,6780⟩,⟨true,6594⟩⟩,
        ⟨⟨false,667⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6008380109198⟩,⟨false,6010619690177⟩⟩, [
        ⟨⟨false,5984770032646⟩,⟨false,5987020294846⟩⟩,
        ⟨⟨true,502919097837⟩,⟨true,502311470951⟩⟩,
        ⟨⟨false,47045254306⟩,⟨false,47136335013⟩⟩, ⟨⟨true,4654960218⟩,⟨true,4642546379⟩⟩,
        ⟨⟨false,473052736⟩,⟨false,474681723⟩⟩, ⟨⟨true,49487066⟩,⟨true,49277449⟩⟩,
        ⟨⟨false,5217374⟩,⟨false,5244140⟩⟩, ⟨⟨true,562843⟩,⟨true,559331⟩⟩,
        ⟨⟨false,60505⟩,⟨false,61098⟩⟩, ⟨⟨true,6772⟩,⟨true,6537⟩⟩,
        ⟨⟨false,648⟩,⟨false,848⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6008380109198⟩,⟨false,6010619690177⟩⟩,
        ⟨⟨true,505250112951⟩,⟨true,504641575794⟩⟩,
        ⟨⟨false,47282698539⟩,⟨false,47374067874⟩⟩, ⟨⟨true,4679747003⟩,⟨true,4667282346⟩⟩,
        ⟨⟨false,475671901⟩,⟨false,477308547⟩⟩, ⟨⟨true,49768973⟩,⟨true,49558289⟩⟩,
        ⟨⟨false,5247794⟩,⟨false,5274698⟩⟩, ⟨⟨true,566179⟩,⟨true,562656⟩⟩,
        ⟨⟨false,60870⟩,⟨false,61465⟩⟩, ⟨⟨true,6812⟩,⟨true,6578⟩⟩,
        ⟨⟨false,651⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6200914312718⟩,⟨false,6203196540077⟩⟩, [
        ⟨⟨false,6177283128562⟩,⟨false,6179576142942⟩⟩,
        ⟨⟨true,500603416839⟩,⟨true,499982575846⟩⟩,
        ⟨⟨false,47087196774⟩,⟨false,47178601471⟩⟩, ⟨⟨true,4654084995⟩,⟨true,4641661046⟩⟩,
        ⟨⟨false,473072452⟩,⟨false,474701796⟩⟩, ⟨⟨true,49486620⟩,⟨true,49276949⟩⟩,
        ⟨⟨false,5217366⟩,⟨false,5244180⟩⟩, ⟨⟨true,562860⟩,⟨true,559300⟩⟩,
        ⟨⟨false,60489⟩,⟨false,61130⟩⟩, ⟨⟨true,6789⟩,⟨true,6506⟩⟩,
        ⟨⟨false,632⟩,⟨false,880⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6200914312718⟩,⟨false,6203196540077⟩⟩,
        ⟨⟨true,502933990495⟩,⟨true,502312241761⟩⟩,
        ⟨⟨false,47324650954⟩,⟨false,47416344282⟩⟩, ⟨⟨true,4678871545⟩,⟨true,4666396776⟩⟩,
        ⟨⟨false,475691623⟩,⟨false,477328626⟩⟩, ⟨⟨true,49768526⟩,⟨true,49557789⟩⟩,
        ⟨⟨false,5247786⟩,⟨false,5274738⟩⟩, ⟨⟨true,566196⟩,⟨true,562625⟩⟩,
        ⟨⟨false,60854⟩,⟨false,61497⟩⟩, ⟨⟨true,6829⟩,⟨true,6547⟩⟩,
        ⟨⟨false,635⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6289138260914⟩,⟨false,6291449192063⟩⟩, [
        ⟨⟨false,6265424972564⟩,⟨false,6267746903985⟩⟩,
        ⟨⟨true,496881918979⟩,⟨true,496255029879⟩⟩,
        ⟨⟨false,47250867033⟩,⟨false,47342744164⟩⟩, ⟨⟨true,4646605888⟩,⟨true,4634151929⟩⟩,
        ⟨⟨false,473426068⟩,⟨false,475057422⟩⟩, ⟨⟨true,49469413⟩,⟨true,49259579⟩⟩,
        ⟨⟨false,5218203⟩,⟨false,5245071⟩⟩, ⟨⟨true,562840⟩,⟨true,559231⟩⟩,
        ⟨⟨false,60473⟩,⟨false,61162⟩⟩, ⟨⟨true,6805⟩,⟨true,6474⟩⟩,
        ⟨⟨false,616⟩,⟨false,912⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6289138260914⟩,⟨false,6291449192063⟩⟩,
        ⟨⟨true,499208741162⟩,⟨true,498580948843⟩⟩,
        ⟨⟨false,47488498679⟩,⟨false,47580664346⟩⟩, ⟨⟨true,4671383799⟩,⟨true,4658879003⟩⟩,
        ⟨⟨false,476045668⟩,⟨false,477684685⟩⟩, ⟨⟨true,49751295⟩,⟨true,49540397⟩⟩,
        ⟨⟨false,5248625⟩,⟨false,5275630⟩⟩, ⟨⟨true,566176⟩,⟨true,562555⟩⟩,
        ⟨⟨false,60838⟩,⟨false,61529⟩⟩, ⟨⟨true,6845⟩,⟨true,6515⟩⟩,
        ⟨⟨false,619⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6328244784831⟩,⟨false,6330572575216⟩⟩, [
        ⟨⟨false,6304426726241⟩,⟨false,6306765664972⟩⟩,
        ⟨⟨true,494047479132⟩,⟨true,493417705519⟩⟩,
        ⟨⟨false,47459767647⟩,⟨false,47552035202⟩⟩, ⟨⟨true,4630991163⟩,⟨true,4618496315⟩⟩,
        ⟨⟨false,474609358⟩,⟨false,476244648⟩⟩, ⟨⟨true,49378580⟩,⟨true,49168328⟩⟩,
        ⟨⟨false,5225243⟩,⟨false,5252193⟩⟩, ⟨⟨true,562307⟩,⟨true,558647⟩⟩,
        ⟨⟨false,60492⟩,⟨false,61230⟩⟩, ⟨⟨true,6821⟩,⟨true,6442⟩⟩,
        ⟨⟨false,600⟩,⟨false,944⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6328244784831⟩,⟨false,6330572575216⟩⟩,
        ⟨⟨true,496366470216⟩,⟨true,495735797638⟩⟩,
        ⟨⟨false,47697992747⟩,⟨false,47790548957⟩⟩, ⟨⟨true,4655723501⟩,⟨true,4643177780⟩⟩,
        ⟨⟨false,477232501⟩,⟨false,478875458⟩⟩, ⟨⟨true,49660182⟩,⟨true,49448867⟩⟩,
        ⟨⟨false,5255688⟩,⟨false,5282772⟩⟩, ⟨⟨true,565640⟩,⟨true,561970⟩⟩,
        ⟨⟨false,60858⟩,⟨false,61597⟩⟩, ⟨⟨true,6861⟩,⟨true,6483⟩⟩,
        ⟨⟨false,603⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6345013352343⟩,⟨false,6347350177308⟩⟩, [
        ⟨⟨false,6321105194400⟩,⟨false,6323453240549⟩⟩,
        ⟨⟨true,492323317854⟩,⟨true,491691953280⟩⟩,
        ⟨⟨false,47639265824⟩,⟨false,47731791916⟩⟩, ⟨⟨true,4612170727⟩,⟨true,4599637610⟩⟩,
        ⟨⟨false,476596819⟩,⟨false,478237247⟩⟩, ⟨⟨true,49167231⟩,⟨true,48956299⟩⟩,
        ⟨⟨false,5247855⟩,⟨false,5274929⟩⟩, ⟨⟨true,559892⟩,⟨true,556173⟩⟩,
        ⟨⟨false,60734⟩,⟨false,61523⟩⟩, ⟨⟨true,6817⟩,⟨true,6390⟩⟩,
        ⟨⟨false,584⟩,⟨false,976⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6345013352343⟩,⟨false,6347350177308⟩⟩,
        ⟨⟨true,494632861110⟩,⟨true,494000600641⟩⟩,
        ⟨⟨false,47878488583⟩,⟨false,47971303720⟩⟩, ⟨⟨true,4636796958⟩,⟨true,4624212878⟩⟩,
        ⟨⟨false,479231322⟩,⟨false,480879434⟩⟩, ⟨⟨true,49447607⟩,⟨true,49235612⟩⟩,
        ⟨⟨false,5278433⟩,⟨false,5305642⟩⟩, ⟨⟨true,563210⟩,⟨true,559480⟩⟩,
        ⟨⟨false,61103⟩,⟨false,61892⟩⟩, ⟨⟨true,6857⟩,⟨true,6431⟩⟩,
        ⟨⟨false,587⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,63433363141⟩,⟨false,74005590331⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,63433363141⟩,⟨false,74005590331⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z55B0
