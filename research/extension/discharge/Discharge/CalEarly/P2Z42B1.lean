import Discharge.CalEarly.P2Z42D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z42B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z42D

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

private def midA : Iv := ⟨⟨false,14713729290450⟩,⟨false,14715807770399⟩⟩
private def halfA : Iv := ⟨⟨false,3797197067741⟩,⟨false,3797244848182⟩⟩
private def midB : Iv := ⟨⟨false,22520939715440⟩,⟨false,22523133969619⟩⟩
private def halfB : Iv := ⟨⟨false,4010013357244⟩,⟨false,4010081351043⟩⟩
private def midDiff : Iv := ⟨⟨true,7807326199222⟩,⟨true,7807210424987⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888424838681⟩,⟨true,3888365101115⟩⟩,
    ⟨⟨false,129409226446⟩,⟨false,129409652627⟩⟩, ⟨⟨false,819744649⟩,⟨false,819842633⟩⟩,
    ⟨⟨true,15705632⟩,⟨true,15704609⟩⟩, ⟨⟨true,774274⟩,⟨true,774206⟩⟩,
    ⟨⟨false,14970⟩,⟨false,14976⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888364405483⟩,⟨false,3888425566793⟩⟩,
    ⟨⟨false,131973855537⟩,⟨false,131974847488⟩⟩, ⟨⟨false,1172441814⟩,⟨false,1172539597⟩⟩,
    ⟨⟨true,13622209⟩,⟨true,13622078⟩⟩, ⟨⟨true,1040855⟩,⟨true,1040757⟩⟩,
    ⟨⟨false,10953⟩,⟨false,10956⟩⟩, ⟨⟨false,1346⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1158962863061⟩,⟨false,1159291413130⟩⟩, [
        ⟨⟨false,1152735370458⟩,⟨false,1153067601988⟩⟩,
        ⟨⟨true,119321386870⟩,⟨true,119216010342⟩⟩,
        ⟨⟨false,12407518829⟩,⟨false,12426430248⟩⟩, ⟨⟨true,1302146676⟩,⟨true,1299276563⟩⟩,
        ⟨⟨false,136864070⟩,⟨false,137266263⟩⟩, ⟨⟨true,14552929⟩,⟨true,14499069⟩⟩,
        ⟨⟨false,1544301⟩,⟨false,1551336⟩⟩, ⟨⟨true,166239⟩,⟨true,165312⟩⟩,
        ⟨⟨false,17768⟩,⟨false,17916⟩⟩, ⟨⟨true,1959⟩,⟨true,1901⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1158962863061⟩,⟨false,1159291413130⟩⟩,
        ⟨⟨true,119973593576⟩,⟨true,119868153142⟩⟩,
        ⟨⟨false,12476216728⟩,⟨false,12495185121⟩⟩, ⟨⟨true,1309436260⟩,⟨true,1306554489⟩⟩,
        ⟨⟨false,137639275⟩,⟨false,138043345⟩⟩, ⟨⟨true,14636199⟩,⟨true,14582061⟩⟩,
        ⟨⟨false,1553232⟩,⟨false,1560297⟩⟩, ⟨⟨true,167209⟩,⟨true,166279⟩⟩,
        ⟨⟨false,17872⟩,⟨false,18021⟩⟩, ⟨⟨true,1970⟩,⟨true,1914⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1958070579258⟩,⟨false,1958574827379⟩⟩, [
        ⟨⟨false,1949589003516⟩,⟨false,1950099052616⟩⟩,
        ⟨⟨true,178866983300⟩,⟨true,178698837611⟩⟩,
        ⟨⟨false,16902483117⟩,⟨false,16930240270⟩⟩, ⟨⟨true,1646809777⟩,⟨true,1642922517⟩⟩,
        ⟨⟨false,163424048⟩,⟨false,163933326⟩⟩, ⟨⟨true,16637303⟩,⟨true,16572667⟩⟩,
        ⟨⟨false,1707685⟩,⟨false,1715800⟩⟩, ⟨⟨true,179342⟩,⟨true,178282⟩⟩,
        ⟨⟨false,18784⟩,⟨false,18989⟩⟩, ⟨⟨true,2068⟩,⟨true,1961⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1958070579258⟩,⟨false,1958574827379⟩⟩,
        ⟨⟨true,179691533079⟩,⟨true,179523311932⟩⟩,
        ⟨⟨false,16984500637⟩,⟨false,17012330035⟩⟩, ⟨⟨true,1655141676⟩,⟨true,1651240373⟩⟩,
        ⟨⟨false,164281200⟩,⟨false,164792643⟩⟩, ⟨⟨true,16727115⟩,⟨true,16662173⟩⟩,
        ⟨⟨false,1717134⟩,⟨false,1725285⟩⟩, ⟨⟨true,180351⟩,⟨true,179290⟩⟩,
        ⟨⟨false,18894⟩,⟨false,19096⟩⟩, ⟨⟨true,2079⟩,⟨true,1974⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2492909717696⟩,⟨false,2493497848471⟩⟩, [
        ⟨⟨false,2483850552417⟩,⟨false,2484445395228⟩⟩,
        ⟨⟨true,203307369841⟩,⟨true,203101851760⟩⟩,
        ⟨⟨false,18054276125⟩,⟨false,18085584923⟩⟩, ⟨⟨true,1703036111⟩,⟨true,1698880101⟩⟩,
        ⟨⟨false,166210866⟩,⟨false,166738806⟩⟩, ⟨⟨true,16780275⟩,⟨true,16714370⟩⟩,
        ⟨⟨false,1714999⟩,⟨false,1723232⟩⟩, ⟨⟨true,179755⟩,⟨true,178644⟩⟩,
        ⟨⟨false,18784⟩,⟨false,19037⟩⟩, ⟨⟨true,2100⟩,⟨true,1945⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2492909717696⟩,⟨false,2493497848471⟩⟩,
        ⟨⟨true,204159986427⟩,⟨true,203954386754⟩⟩,
        ⟨⟨false,18137691138⟩,⟨false,18169075183⟩⟩, ⟨⟨true,1711439379⟩,⟨true,1707269023⟩⟩,
        ⟨⟨false,167071695⟩,⟨false,167601825⟩⟩, ⟨⟨true,16870282⟩,⟨true,16804069⟩⟩,
        ⟨⟨false,1724459⟩,⟨false,1732727⟩⟩, ⟨⟨true,180765⟩,⟨true,179653⟩⟩,
        ⟨⟨false,18894⟩,⟨false,19144⟩⟩, ⟨⟨true,2111⟩,⟨true,1958⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2840384307425⟩,⟨false,2841005237800⟩⟩, [
        ⟨⟨false,2831265232847⟩,⟨false,2831893042234⟩⟩,
        ⟨⟨true,209066226939⟩,⟨true,208838180998⟩⟩,
        ⟨⟨false,18173440445⟩,⟨false,18205690224⟩⟩, ⟨⟨true,1705811837⟩,⟨true,1701622241⟩⟩,
        ⟨⟨false,166277620⟩,⟨false,166806758⟩⟩, ⟨⟨true,16782023⟩,⟨true,16716038⟩⟩,
        ⟨⟨false,1715022⟩,⟨false,1723304⟩⟩, ⟨⟨true,179787⟩,⟨true,178628⟩⟩,
        ⟨⟨false,18768⟩,⟨false,19069⟩⟩, ⟨⟨true,2132⟩,⟨true,1929⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2840384307425⟩,⟨false,2841005237800⟩⟩,
        ⟨⟨true,209920224683⟩,⟨true,209692094175⟩⟩,
        ⟨⟨false,18256889015⟩,⟨false,18289214285⟩⟩, ⟨⟨true,1714215963⟩,⟨true,1710012010⟩⟩,
        ⟨⟨false,167138471⟩,⟨false,167669798⟩⟩, ⟨⟨true,16872030⟩,⟨true,16805738⟩⟩,
        ⟨⟨false,1724482⟩,⟨false,1732799⟩⟩, ⟨⟨true,180797⟩,⟨true,179637⟩⟩,
        ⟨⟨false,18878⟩,⟨false,19176⟩⟩, ⟨⟨true,2143⟩,⟨true,1942⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3059508657742⟩,⟨false,3060151101343⟩⟩, [
        ⟨⟨false,3050363713591⟩,⟨false,3051013153448⟩⟩,
        ⟨⟨true,206266348637⟩,⟨true,206024376666⟩⟩,
        ⟨⟨false,18224860407⟩,⟨false,18257501868⟩⟩, ⟨⟨true,1704733446⟩,⟨true,1700531280⟩⟩,
        ⟨⟨false,166301910⟩,⟨false,166831487⟩⟩, ⟨⟨true,16781469⟩,⟨true,16715429⟩⟩,
        ⟨⟨false,1715016⟩,⟨false,1723347⟩⟩, ⟨⟨true,179803⟩,⟨true,178596⟩⟩,
        ⟨⟨false,18752⟩,⟨false,19101⟩⟩, ⟨⟨true,2148⟩,⟨true,1897⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3059508657742⟩,⟨false,3060151101343⟩⟩,
        ⟨⟨true,207119802346⟩,⟨true,206877749067⟩⟩,
        ⟨⟨false,18308321203⟩,⟨false,18341038212⟩⟩, ⟨⟨true,1713137286⟩,⟨true,1708920755⟩⟩,
        ⟨⟨false,167162766⟩,⟨false,167694534⟩⟩, ⟨⟨true,16871476⟩,⟨true,16805129⟩⟩,
        ⟨⟨false,1724476⟩,⟨false,1732842⟩⟩, ⟨⟨true,180813⟩,⟨true,179605⟩⟩,
        ⟨⟨false,18862⟩,⟨false,19208⟩⟩, ⟨⟨true,2159⟩,⟨true,1910⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3193637889552⟩,⟨false,3194304419112⟩⟩, [
        ⟨⟨false,3184367719329⟩,⟨false,3185041551493⟩⟩,
        ⟨⟨true,200595566577⟩,⟨true,200344729070⟩⟩,
        ⟨⟨false,18474535026⟩,⟨false,18507849337⟩⟩, ⟨⟨true,1693334746⟩,⟨true,1689086091⟩⟩,
        ⟨⟨false,166839265⟩,⟨false,167371979⟩⟩, ⟨⟨true,16755443⟩,⟨true,16689170⟩⟩,
        ⟨⟨false,1716286⟩,⟨false,1724674⟩⟩, ⟨⟨true,179761⟩,⟨true,178506⟩⟩,
        ⟨⟨false,18736⟩,⟨false,19133⟩⟩, ⟨⟨true,2164⟩,⟨true,1865⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3193637889552⟩,⟨false,3194304419112⟩⟩,
        ⟨⟨true,201443302005⟩,⟨true,201192391289⟩⟩,
        ⟨⟨false,18558265518⟩,⟨false,18591655230⟩⟩, ⟨⟨true,1701725526⟩,⟨true,1697462467⟩⟩,
        ⟨⟨false,167700769⟩,⟨false,168235680⟩⟩, ⟨⟨true,16845416⟩,⟨true,16778838⟩⟩,
        ⟨⟨false,1725749⟩,⟨false,1734171⟩⟩, ⟨⟨true,180771⟩,⟨true,179515⟩⟩,
        ⟨⟨false,18846⟩,⟨false,19240⟩⟩, ⟨⟨true,2175⟩,⟨true,1878⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3273334151102⟩,⟨false,3274021587066⟩⟩, [
        ⟨⟨false,3263854228995⟩,⟨false,3264549263550⟩⟩,
        ⟨⟨true,194869724459⟩,⟨true,194613121247⟩⟩,
        ⟨⟨false,18892786567⟩,⟨false,18926848327⟩⟩, ⟨⟨true,1662360457⟩,⟨true,1658035329⟩⟩,
        ⟨⟨false,169163401⟩,⟨false,169703874⟩⟩, ⟨⟨true,16578874⟩,⟨true,16511806⟩⟩,
        ⟨⟨false,1729844⟩,⟨false,1738340⟩⟩, ⟨⟨true,178730⟩,⟨true,177421⟩⟩,
        ⟨⟨false,18795⟩,⟨false,19241⟩⟩, ⟨⟨true,2179⟩,⟨true,1832⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3273334151102⟩,⟨false,3274021587066⟩⟩,
        ⟨⟨true,195701927176⟩,⟨true,195445259388⟩⟩,
        ⟨⟨false,18977682766⟩,⟨false,19011819931⟩⟩, ⟨⟨true,1670662653⟩,⟨true,1666323055⟩⟩,
        ⟨⟨false,170031710⟩,⟨false,170574400⟩⟩, ⟨⟨true,16668320⟩,⟨true,16600941⟩⟩,
        ⟨⟨false,1739350⟩,⟨false,1747879⟩⟩, ⟨⟨true,179736⟩,⟨true,178427⟩⟩,
        ⟨⟨false,18905⟩,⟨false,19348⟩⟩, ⟨⟨true,2190⟩,⟨true,1845⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3319299877674⟩,⟨false,3320003238007⟩⟩, [
        ⟨⟨false,3309579853739⟩,⟨false,3310291023992⟩⟩,
        ⟨⟨true,190209142953⟩,⟨true,189948749260⟩⟩,
        ⟨⟨false,19371153065⟩,⟨false,19405885203⟩⟩, ⟨⟨true,1612912539⟩,⟨true,1608491823⟩⟩,
        ⟨⟨false,174310441⟩,⟨false,174863437⟩⟩, ⟨⟨true,16039509⟩,⟨true,15970765⟩⟩,
        ⟨⟨false,1786727⟩,⟨false,1795462⟩⟩, ⟨⟨true,172710⟩,⟨true,171332⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19912⟩⟩, ⟨⟨true,2132⟩,⟨true,1737⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3319299877674⟩,⟨false,3320003238007⟩⟩,
        ⟨⟨true,191016527192⟩,⟨true,190756074887⟩⟩,
        ⟨⟨false,19458632733⟩,⟨false,19493440915⟩⟩, ⟨⟨true,1620943963⟩,⟨true,1616508602⟩⟩,
        ⟨⟨false,175207318⟩,⟨false,175762562⟩⟩, ⟨⟨true,16125927⟩,⟨true,16056859⟩⟩,
        ⟨⟨false,1796556⟩,⟨false,1805327⟩⟩, ⟨⟨true,173683⟩,⟨true,172302⟩⟩,
        ⟨⟨false,19528⟩,⟨false,20024⟩⟩, ⟨⟨true,2143⟩,⟨true,1750⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3109492032451⟩,⟨false,3110813081922⟩⟩, [
        ⟨⟨false,3091983209453⟩,⟨false,3093310768681⟩⟩,
        ⟨⟨true,327756127847⟩,⟨true,327402650872⟩⟩,
        ⟨⟨false,34879141576⟩,⟨false,34941025060⟩⟩, ⟨⟨true,3747010575⟩,⟨true,3737616898⟩⟩,
        ⟨⟨false,402775667⟩,⟨false,404103661⟩⟩, ⟨⟨true,43817118⟩,⟨true,43637039⟩⟩,
        ⟨⟨false,4751682⟩,⟨false,4775479⟩⟩, ⟨⟨true,522993⟩,⟨true,519879⟩⟩,
        ⟨⟨false,57122⟩,⟨false,57550⟩⟩, ⟨⟨true,6377⟩,⟨true,6290⟩⟩,
        ⟨⟨false,676⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3109492032451⟩,⟨false,3110813081922⟩⟩,
        ⟨⟨true,329633105352⟩,⟨true,329278938960⟩⟩,
        ⟨⟨false,35081341746⟩,⟨false,35143457552⟩⟩, ⟨⟨true,3768961018⟩,⟨true,3759524111⟩⟩,
        ⟨⟨false,405161249⟩,⟨false,406496018⟩⟩, ⟨⟨true,44079119⟩,⟨true,43898063⟩⟩,
        ⟨⟨false,4780370⟩,⟨false,4804302⟩⟩, ⟨⟨true,526175⟩,⟨true,523048⟩⟩,
        ⟨⟨false,57473⟩,⟨false,57906⟩⟩, ⟨⟨true,6414⟩,⟨true,6327⟩⟩,
        ⟨⟨false,679⟩,⟨false,733⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4740119273811⟩,⟨false,4742017374889⟩⟩, [
        ⟨⟨false,4717746362430⟩,⟨false,4719654326980⟩⟩,
        ⟨⟨true,452750401515⟩,⟨true,452239553031⟩⟩,
        ⟨⟨false,44577919459⟩,⟨false,44661565121⟩⟩, ⟨⟨true,4511392793⟩,⟨true,4499480469⟩⟩,
        ⟨⟨false,463238244⟩,⟨false,464835153⟩⟩, ⟨⟨true,48688446⟩,⟨true,48480872⟩⟩,
        ⟨⟨false,5143075⟩,⟨false,5169633⟩⟩, ⟨⟨true,555154⟩,⟨true,551739⟩⟩,
        ⟨⟨false,59715⟩,⟨false,60208⟩⟩, ⟨⟨true,6619⟩,⟨true,6481⟩⟩,
        ⟨⟨false,672⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4740119273811⟩,⟨false,4742017374889⟩⟩,
        ⟨⟨true,455009620588⟩,⟨true,454497937653⟩⟩,
        ⟨⟨false,44810444203⟩,⟨false,44894368304⟩⟩, ⟨⟨true,4535779355⟩,⟨true,4523817147⟩⟩,
        ⟨⟨false,465820146⟩,⟨false,467424618⟩⟩, ⟨⟨true,48966519⟩,⟨true,48757885⟩⟩,
        ⟨⟨false,5173074⟩,⟨false,5199777⟩⟩, ⟨⟨true,558441⟩,⟨true,555015⟩⟩,
        ⟨⟨false,60077⟩,⟨false,60575⟩⟩, ⟨⟨true,6657⟩,⟨true,6518⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5567331335001⟩,⟨false,5569464082263⟩⟩, [
        ⟨⟨false,5543997799110⟩,⟨false,5546141609126⟩⟩,
        ⟨⟨true,491992065893⟩,⟨true,491412195657⟩⟩,
        ⟨⟨false,46493459229⟩,⟨false,46583642307⟩⟩, ⟨⟨true,4608124233⟩,⟨true,4595708641⟩⟩,
        ⟨⟨false,468184349⟩,⟨false,469816973⟩⟩, ⟨⟨true,48950046⟩,⟨true,48740008⟩⟩,
        ⟨⟨false,5156855⟩,⟨false,5183608⟩⟩, ⟨⟨true,555930⟩,⟨true,552460⟩⟩,
        ⟨⟨false,59735⟩,⟨false,60276⟩⟩, ⟨⟨true,6651⟩,⟨true,6465⟩⟩,
        ⟨⟨false,656⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5567331335001⟩,⟨false,5569464082263⟩⟩,
        ⟨⟨true,494299572326⟩,⟨true,493718837708⟩⟩,
        ⟨⟨false,46728464432⟩,⟨false,46818932450⟩⟩, ⟨⟨true,4632641379⟩,⟨true,4620175286⟩⟩,
        ⟨⟨false,470773167⟩,⟨false,472413410⟩⟩, ⟨⟨true,49228494⟩,⟨true,49017395⟩⟩,
        ⟨⟨false,5186874⟩,⟨false,5213773⟩⟩, ⟨⟨true,559218⟩,⟨true,555737⟩⟩,
        ⟨⟨false,60097⟩,⟨false,60643⟩⟩, ⟨⟨true,6689⟩,⟨true,6502⟩⟩,
        ⟨⟨false,659⟩,⟨false,810⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5973284428578⟩,⟨false,5975504119284⟩⟩, [
        ⟨⟨false,5949871884103⟩,⟨false,5952102816664⟩⟩,
        ⟨⟨true,499231021585⟩,⟨true,498620943850⟩⟩,
        ⟨⟨false,46650620655⟩,⟨false,46742109228⟩⟩, ⟨⟨true,4611934520⟩,⟨true,4599470550⟩⟩,
        ⟨⟨false,468279213⟩,⟨false,469913597⟩⟩, ⟨⟨true,48952603⟩,⟨true,48742465⟩⟩,
        ⟨⟨false,5156902⟩,⟨false,5183703⟩⟩, ⟨⟨true,555962⟩,⟨true,552444⟩⟩,
        ⟨⟨false,59719⟩,⟨false,60308⟩⟩, ⟨⟨true,6683⟩,⟨true,6449⟩⟩,
        ⟨⟨false,640⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5973284428578⟩,⟨false,5975504119284⟩⟩,
        ⟨⟨true,501540423960⟩,⟨true,500929476660⟩⟩,
        ⟨⟨false,46885673543⟩,⟨false,46977447445⟩⟩, ⟨⟨true,4636452929⟩,⟨true,4623938436⟩⟩,
        ⟨⟨false,470868063⟩,⟨false,472510070⟩⟩, ⟨⟨true,49231051⟩,⟨true,49019852⟩⟩,
        ⟨⟨false,5186921⟩,⟨false,5213868⟩⟩, ⟨⟨true,559250⟩,⟨true,555721⟩⟩,
        ⟨⟨false,60081⟩,⟨false,60675⟩⟩, ⟨⟨true,6721⟩,⟨true,6486⟩⟩,
        ⟨⟨false,643⟩,⟨false,842⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6165999336963⟩,⟨false,6168261502955⟩⟩, [
        ⟨⟨false,6142565526785⟩,⟨false,6144839043886⟩⟩,
        ⟨⟨true,496901849467⟩,⟨true,496278326358⟩⟩,
        ⟨⟨false,46692872483⟩,⟨false,46784691710⟩⟩, ⟨⟨true,4611051272⟩,⟨true,4598576978⟩⟩,
        ⟨⟨false,468299143⟩,⟨false,469933894⟩⟩, ⟨⟨true,48952151⟩,⟨true,48741959⟩⟩,
        ⟨⟨false,5156894⟩,⟨false,5183743⟩⟩, ⟨⟨true,555979⟩,⟨true,552413⟩⟩,
        ⟨⟨false,59703⟩,⟨false,60340⟩⟩, ⟨⟨true,6700⟩,⟨true,6418⟩⟩,
        ⟨⟨false,624⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6165999336963⟩,⟨false,6168261502955⟩⟩,
        ⟨⟨true,499210806291⟩,⟨true,498586416197⟩⟩,
        ⟨⟨false,46927935427⟩,⟨false,47020039988⟩⟩, ⟨⟨true,4635569443⟩,⟨true,4623044624⟩⟩,
        ⟨⟨false,470887999⟩,⟨false,472530373⟩⟩, ⟨⟨true,49230599⟩,⟨true,49019346⟩⟩,
        ⟨⟨false,5186913⟩,⟨false,5213908⟩⟩, ⟨⟨true,559267⟩,⟨true,555690⟩⟩,
        ⟨⟨false,60065⟩,⟨false,60707⟩⟩, ⟨⟨true,6738⟩,⟨true,6455⟩⟩,
        ⟨⟨false,627⟩,⟨false,874⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6254496715023⟩,⟨false,6256787567945⟩⟩, [
        ⟨⟨false,6230980345509⟩,⟨false,6233282768061⟩⟩,
        ⟨⟨true,493164167579⟩,⟨true,492534473913⟩⟩,
        ⟨⟨false,46857441702⟩,⟨false,46949744117⟩⟩, ⟨⟨true,4603523273⟩,⟨true,4591018222⟩⟩,
        ⟨⟨false,468655411⟩,⟨false,470292222⟩⟩, ⟨⟨true,48934797⟩,⟨true,48724443⟩⟩,
        ⟨⟨false,5157738⟩,⟨false,5184643⟩⟩, ⟨⟨true,555957⟩,⟨true,552343⟩⟩,
        ⟨⟨false,59687⟩,⟨false,60372⟩⟩, ⟨⟨true,6716⟩,⟨true,6386⟩⟩,
        ⟨⟨false,608⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6254496715023⟩,⟨false,6256787567945⟩⟩,
        ⟨⟨true,495469348217⟩,⟨true,494838792211⟩⟩,
        ⟨⟨false,47092683450⟩,⟨false,47185271106⟩⟩, ⟨⟨true,4628032725⟩,⟨true,4615477142⟩⟩,
        ⟨⟨false,471244703⟩,⟨false,472889140⟩⟩, ⟨⟨true,49213225⟩,⟨true,49001807⟩⟩,
        ⟨⟨false,5187757⟩,⟨false,5214809⟩⟩, ⟨⟨true,559245⟩,⟨true,555620⟩⟩,
        ⟨⟨false,60049⟩,⟨false,60739⟩⟩, ⟨⟨true,6754⟩,⟨true,6423⟩⟩,
        ⟨⟨false,611⟩,⟨false,906⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6293810222242⟩,⟨false,6296117972639⟩⟩, [
        ⟨⟨false,6270188393478⟩,⟨false,6272507865796⟩⟩,
        ⟨⟨true,490312928187⟩,⟨true,489680288301⟩⟩,
        ⟨⟨false,47067709314⟩,⟨false,47160411176⟩⟩, ⟨⟨true,4587797081⟩,⟨true,4575250132⟩⟩,
        ⟨⟨false,469847825⟩,⟨false,471488673⟩⟩, ⟨⟨true,48843213⟩,⟨true,48632435⟩⟩,
        ⟨⟨false,5164842⟩,⟨false,5191828⟩⟩, ⟨⟨true,555418⟩,⟨true,551756⟩⟩,
        ⟨⟨false,59707⟩,⟨false,60440⟩⟩, ⟨⟨true,6732⟩,⟨true,6354⟩⟩,
        ⟨⟨false,592⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6293810222242⟩,⟨false,6296117972639⟩⟩,
        ⟨⟨true,492610221573⟩,⟨true,491976723754⟩⟩,
        ⟨⟨false,47303549115⟩,⟨false,47396536335⟩⟩, ⟨⟨true,4612260577⟩,⟨true,4599663068⟩⟩,
        ⟨⟨false,472440692⟩,⟨false,474089173⟩⟩, ⟨⟨true,49121359⟩,⟨true,48909514⟩⟩,
        ⟨⟨false,5194880⟩,⟨false,5222016⟩⟩, ⟨⟨true,558706⟩,⟨true,555033⟩⟩,
        ⟨⟨false,60069⟩,⟨false,60807⟩⟩, ⟨⟨true,6770⟩,⟨true,6391⟩⟩,
        ⟨⟨false,595⟩,⟨false,938⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6310704878767⟩,⟨false,6313021708046⟩⟩, [
        ⟨⟨false,6286992203544⟩,⟨false,6289320830222⟩⟩,
        ⟨⟨true,488575154519⟩,⟨true,487940892988⟩⟩,
        ⟨⟨false,47248691466⟩,⟨false,47341658070⟩⟩, ⟨⟨true,4568814173⟩,⟨true,4556228006⟩⟩,
        ⟨⟨false,471853151⟩,⟨false,473499272⟩⟩, ⟨⟨true,48629887⟩,⟨true,48418417⟩⟩,
        ⟨⟨false,5187673⟩,⟨false,5214788⟩⟩, ⟨⟨true,552976⟩,⟨true,549260⟩⟩,
        ⟨⟨false,59954⟩,⟨false,60735⟩⟩, ⟨⟨true,6728⟩,⟨true,6302⟩⟩,
        ⟨⟨false,576⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6310704878767⟩,⟨false,6313021708046⟩⟩,
        ⟨⟨true,490862918291⟩,⟨true,490227802029⟩⟩,
        ⟨⟨false,47485537928⟩,⟨false,47578790264⟩⟩, ⟨⟨true,4593170572⟩,⟨true,4580533751⟩⟩,
        ⟨⟨false,474457493⟩,⟨false,476111258⟩⟩, ⟨⟨true,48906795⟩,⟨true,48694256⟩⟩,
        ⟨⟨false,5217843⟩,⟨false,5245107⟩⟩, ⟨⟨true,556252⟩,⟨true,552519⟩⟩,
        ⟨⟨false,60316⟩,⟨false,61102⟩⟩, ⟨⟨true,6766⟩,⟨true,6339⟩⟩,
        ⟨⟨false,579⟩,⟨false,970⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,200872316613⟩,⟨true,190300089423⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,200872316613⟩,⟨true,190300089423⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z42B1
