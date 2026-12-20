import Discharge.CalEarly.P2Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z10B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z10D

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

private def midA : Iv := ⟨⟨false,14578744144333⟩,⟨false,14580824306267⟩⟩
private def halfA : Iv := ⟨⟨false,3794118927106⟩,⟨false,3794167107441⟩⟩
private def midB : Iv := ⟨⟨false,22378478491996⟩,⟨false,22380675142098⟩⟩
private def halfB : Iv := ⟨⟨false,4005615420551⟩,⟨false,4005683728395⟩⟩
private def midDiff : Iv := ⟨⟨true,7799850835833⟩,⟨true,7799734347661⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884551725291⟩,⟨true,3884492293068⟩⟩,
    ⟨⟨false,129382158549⟩,⟨false,129382593914⟩⟩, ⟨⟨false,813370707⟩,⟨false,813468859⟩⟩,
    ⟨⟨true,15772098⟩,⟨true,15771062⟩⟩, ⟨⟨true,770147⟩,⟨true,770079⟩⟩,
    ⟨⟨false,15082⟩,⟨false,15087⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884489179825⟩,⟨false,3884554871089⟩⟩,
    ⟨⟨false,131910071640⟩,⟨false,131911073628⟩⟩, ⟨⟨false,1166097111⟩,⟨false,1166195051⟩⟩,
    ⟨⟨true,13630778⟩,⟨true,13630633⟩⟩, ⟨⟨true,1034858⟩,⟨true,1034758⟩⟩,
    ⟨⟨false,11002⟩,⟨false,11007⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1140600252305⟩,⟨false,1140922370948⟩⟩, [
        ⟨⟨false,1134481193452⟩,⟨false,1134806917555⟩⟩,
        ⟨⟨true,117337184237⟩,⟨true,117234036420⟩⟩,
        ⟨⟨false,12191584378⟩,⟨false,12210081859⟩⟩, ⟨⟨true,1278473307⟩,⟨true,1275667817⟩⟩,
        ⟨⟨false,134273704⟩,⟨false,134666599⟩⟩, ⟨⟨true,14266440⟩,⟨true,14213851⟩⟩,
        ⟨⟨false,1512790⟩,⟨false,1519650⟩⟩, ⟨⟨true,162723⟩,⟨true,161820⟩⟩,
        ⟨⟨false,17381⟩,⟨false,17522⟩⟩, ⟨⟨true,1915⟩,⟨true,1856⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1140600252305⟩,⟨false,1140922370948⟩⟩,
        ⟨⟨true,117977533763⟩,⟨true,117874323740⟩⟩,
        ⟨⟨false,12258981473⟩,⟨false,12277534610⟩⟩, ⟨⟨true,1285619388⟩,⟨true,1282802509⟩⟩,
        ⟨⟨false,135033085⟩,⟨false,135427812⟩⟩, ⟨⟨true,14347946⟩,⟨true,14295094⟩⟩,
        ⟨⟨false,1521521⟩,⟨false,1528421⟩⟩, ⟨⟨true,163671⟩,⟨true,162764⟩⟩,
        ⟨⟨false,17482⟩,⟨false,17625⟩⟩, ⟨⟨true,1924⟩,⟨true,1866⟩⟩,
        ⟨⟨false,179⟩,⟨false,230⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1930557308309⟩,⟨false,1931052188897⟩⟩, [
        ⟨⟨false,1922214777354⟩,⟨false,1922715347991⟩⟩,
        ⟨⟨true,176136849212⟩,⟨true,175972018538⟩⟩,
        ⟨⟨false,16625545043⟩,⟨false,16652729044⟩⟩, ⟨⟨true,1618102160⟩,⟨true,1614298560⟩⟩,
        ⟨⟨false,160419592⟩,⟨false,160917481⟩⟩, ⟨⟨true,16316251⟩,⟨true,16253102⟩⟩,
        ⟨⟨false,1673310⟩,⟨false,1681231⟩⟩, ⟨⟨true,175584⟩,⟨true,174546⟩⟩,
        ⟨⟨false,18379⟩,⟨false,18574⟩⟩, ⟨⟨true,2022⟩,⟨true,1913⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1930557308309⟩,⟨false,1931052188897⟩⟩,
        ⟨⟨true,176947024993⟩,⟨true,176782120847⟩⟩,
        ⟨⟨false,16706053978⟩,⟨false,16733308613⟩⟩, ⟨⟨true,1626273278⟩,⟨true,1622455946⟩⟩,
        ⟨⟨false,161259479⟩,⟨false,161759493⟩⟩, ⟨⟨true,16404179⟩,⟨true,16340736⟩⟩,
        ⟨⟨false,1682553⟩,⟨false,1690514⟩⟩, ⟨⟨true,176571⟩,⟨true,175536⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18682⟩⟩, ⟨⟨true,2032⟩,⟨true,1924⟩⟩,
        ⟨⟨false,165⟩,⟨false,264⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2461657479994⟩,⟨false,2462234983868⟩⟩, [
        ⟨⟨false,2452743303608⟩,⟨false,2453327396625⟩⟩,
        ⟨⟨true,200364695702⟩,⟨true,200162984647⟩⟩,
        ⟨⟨false,17765496001⟩,⟨false,17796181712⟩⟩, ⟨⟨true,1673665356⟩,⟨true,1669597061⟩⟩,
        ⟨⟨false,163169628⟩,⟨false,163685884⟩⟩, ⟨⟨true,16457139⟩,⟨true,16392742⟩⟩,
        ⟨⟨false,1680509⟩,⟨false,1688545⟩⟩, ⟨⟨true,175991⟩,⟨true,174901⟩⟩,
        ⟨⟨false,18377⟩,⟨false,18622⟩⟩, ⟨⟨true,2054⟩,⟨true,1897⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2461657479994⟩,⟨false,2462234983868⟩⟩,
        ⟨⟨true,201202607446⟩,⟨true,201000816842⟩⟩,
        ⟨⟨false,17847383978⟩,⟨false,17878143267⟩⟩, ⟨⟨true,1681906799⟩,⟨true,1677824481⟩⟩,
        ⟨⟨false,164013135⟩,⟨false,164531539⟩⟩, ⟨⟨true,16545259⟩,⟨true,16480564⟩⟩,
        ⟨⟨false,1689761⟩,⟨false,1697837⟩⟩, ⟨⟨true,176978⟩,⟨true,175893⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18730⟩⟩, ⟨⟨true,2064⟩,⟨true,1908⟩⟩,
        ⟨⟨false,149⟩,⟨false,296⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2808276430847⟩,⟨false,2808886179998⟩⟩, [
        ⟨⟨false,2799302919377⟩,⟨false,2799919422060⟩⟩,
        ⟨⟨true,206083643944⟩,⟨true,205859598472⟩⟩,
        ⟨⟨false,17883519816⟩,⟨false,17915136335⟩⟩, ⟨⟨true,1676407805⟩,⟨true,1672306357⟩⟩,
        ⟨⟨false,163235430⟩,⟨false,163752858⟩⟩, ⟨⟨true,16458854⟩,⟨true,16394381⟩⟩,
        ⟨⟨false,1680532⟩,⟨false,1688616⟩⟩, ⟨⟨true,176023⟩,⟨true,174885⟩⟩,
        ⟨⟨false,18361⟩,⟨false,18654⟩⟩, ⟨⟨true,2086⟩,⟨true,1881⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2808276430847⟩,⟨false,2808886179998⟩⟩,
        ⟨⟨true,206922920304⟩,⟨true,206698792324⟩⟩,
        ⟨⟨false,17965440869⟩,⟨false,17997131213⟩⟩, ⟨⟨true,1684650093⟩,⟨true,1680534611⟩⟩,
        ⟨⟨false,164078957⟩,⟨false,164598536⟩⟩, ⟨⟨true,16546977⟩,⟨true,16482205⟩⟩,
        ⟨⟨false,1689784⟩,⟨false,1697908⟩⟩, ⟨⟨true,177010⟩,⟨true,175877⟩⟩,
        ⟨⟨false,18467⟩,⟨false,18762⟩⟩, ⟨⟨true,2096⟩,⟨true,1892⟩⟩,
        ⟨⟨false,133⟩,⟨false,328⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3027868556981⟩,⟨false,3028499553930⟩⟩, [
        ⟨⟨false,3018868930349⟩,⟨false,3019506798261⟩⟩,
        ⟨⟨true,203262783896⟩,⟨true,203024860579⟩⟩,
        ⟨⟨false,17935430203⟩,⟨false,17967439387⟩⟩, ⟨⟨true,1675316884⟩,⟨true,1671202798⟩⟩,
        ⟨⟨false,163260048⟩,⟨false,163777924⟩⟩, ⟨⟨true,16458291⟩,⟨true,16393762⟩⟩,
        ⟨⟨false,1680527⟩,⟨false,1688659⟩⟩, ⟨⟨true,176039⟩,⟨true,174853⟩⟩,
        ⟨⟨false,18345⟩,⟨false,18686⟩⟩, ⟨⟨true,2102⟩,⟨true,1849⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3027868556981⟩,⟨false,3028499553930⟩⟩,
        ⟨⟨true,204101509920⟩,⟨true,203863507388⟩⟩,
        ⟨⟨false,18017363649⟩,⟨false,18049446718⟩⟩, ⟨⟨true,1683558880⟩,⟨true,1679430757⟩⟩,
        ⟨⟨false,164103581⟩,⟨false,164623608⟩⟩, ⟨⟨true,16546413⟩,⟨true,16481586⟩⟩,
        ⟨⟨false,1689779⟩,⟨false,1697951⟩⟩, ⟨⟨true,177026⟩,⟨true,175845⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18794⟩⟩, ⟨⟨true,2112⟩,⟨true,1860⟩⟩,
        ⟨⟨false,117⟩,⟨false,360⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3162910081082⟩,⟨false,3163565121586⟩⟩, [
        ⟨⟨false,3153784031051⟩,⟨false,3154446249489⟩⟩,
        ⟨⟨true,197545219195⟩,⟨true,197298411300⟩⟩,
        ⟨⟨false,18187496250⟩,⟨false,18220180278⟩⟩, ⟨⟨true,1663795191⟩,⟨true,1659634351⟩⟩,
        ⟨⟨false,163803805⟩,⟨false,164324837⟩⟩, ⟨⟨true,16431926⟩,⟨true,16367165⟩⟩,
        ⟨⟨false,1681815⟩,⟨false,1690003⟩⟩, ⟨⟨true,175997⟩,⟨true,174763⟩⟩,
        ⟨⟨false,18329⟩,⟨false,18718⟩⟩, ⟨⟨true,2118⟩,⟨true,1817⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3162910081082⟩,⟨false,3163565121586⟩⟩,
        ⟨⟨true,198378165302⟩,⟨true,198131286350⟩⟩,
        ⟨⟨false,18269702601⟩,⟨false,18302460363⟩⟩, ⟨⟨true,1672023954⟩,⟨true,1667849046⟩⟩,
        ⟨⟨false,164647992⟩,⟨false,165171180⟩⟩, ⟨⟨true,16520016⟩,⟨true,16454956⟩⟩,
        ⟨⟨false,1691068⟩,⟨false,1699296⟩⟩, ⟨⟨true,176984⟩,⟨true,175755⟩⟩,
        ⟨⟨false,18435⟩,⟨false,18826⟩⟩, ⟨⟨true,2128⟩,⟨true,1828⟩⟩,
        ⟨⟨false,101⟩,⟨false,392⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3243525943370⟩,⟨false,3244201999872⟩⟩, [
        ⟨⟨false,3234187421568⟩,⟨false,3234870953802⟩⟩,
        ⟨⟨true,191749138314⟩,⟨true,191496518402⟩⟩,
        ⟨⟨false,18611174624⟩,⟨false,18644611704⟩⟩, ⟨⟨true,1632397930⟩,⟨true,1628160000⟩⟩,
        ⟨⟨false,166161190⟩,⟨false,166690064⟩⟩, ⟨⟨true,16252722⟩,⟨true,16187154⟩⟩,
        ⟨⟨false,1695582⟩,⟨false,1703879⟩⟩, ⟨⟨true,174949⟩,⟨true,173660⟩⟩,
        ⟨⟨false,18389⟩,⟨false,18826⟩⟩, ⟨⟨true,2133⟩,⟨true,1784⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3243525943370⟩,⟨false,3244201999872⟩⟩,
        ⟨⟨true,192566339699⟩,⟨true,192313657445⟩⟩,
        ⟨⟨false,18694563355⟩,⟨false,18728074172⟩⟩, ⟨⟨true,1640536788⟩,⟨true,1636284724⟩⟩,
        ⟨⟨false,167012292⟩,⟨false,167543336⟩⟩, ⟨⟨true,16340275⟩,⟨true,16274407⟩⟩,
        ⟨⟨false,1704878⟩,⟨false,1713214⟩⟩, ⟨⟨true,175930⟩,⟨true,174650⟩⟩,
        ⟨⟨false,18495⟩,⟨false,18935⟩⟩, ⟨⟨true,2143⟩,⟨true,1795⟩⟩, ⟨⟨false,85⟩,⟨false,424⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3290243081860⟩,⟨false,3290935241976⟩⟩, [
        ⟨⟨false,3280660337003⟩,⟨false,3281360186358⟩⟩,
        ⟨⟨true,187010447771⟩,⟨true,186753985291⟩⟩,
        ⟨⟨false,19097753935⟩,⟨false,19131869986⟩⟩, ⟨⟨true,1582081333⟩,⟨true,1577746628⟩⟩,
        ⟨⟨false,171400647⟩,⟨false,171942205⟩⟩, ⟨⟨true,15703471⟩,⟨true,15636204⟩⟩,
        ⟨⟨false,1753527⟩,⟨false,1762070⟩⟩, ⟨⟨true,168817⟩,⟨true,167454⟩⟩,
        ⟨⟨false,19023⟩,⟨false,19512⟩⟩, ⟨⟨true,2086⟩,⟨true,1689⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3290243081860⟩,⟨false,3290935241976⟩⟩,
        ⟨⟨true,187802394785⟩,⟨true,187545875960⟩⟩,
        ⟨⟨false,19183772516⟩,⟨false,19217962948⟩⟩, ⟨⟨true,1589944459⟩,⟨true,1585595438⟩⟩,
        ⟨⟨false,172280848⟩,⟨false,172824613⟩⟩, ⟨⟨true,15787934⟩,⟨true,15720360⟩⟩,
        ⟨⟨false,1763155⟩,⟨false,1771735⟩⟩, ⟨⟨true,169761⟩,⟨true,168408⟩⟩,
        ⟨⟨false,19135⟩,⟨false,19624⟩⟩, ⟨⟨true,2096⟩,⟨true,1699⟩⟩, ⟨⟨false,70⟩,⟨false,457⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3050325306960⟩,⟨false,3051614152267⟩⟩, [
        ⟨⟨false,3033151049786⟩,⟨false,3034447678150⟩⟩,
        ⟨⟨true,321505876781⟩,⟨true,321147541664⟩⟩,
        ⟨⟨false,34210016730⟩,⟨false,34273235271⟩⟩, ⟨⟨true,3675238500⟩,⟨true,3665619334⟩⟩,
        ⟨⟨false,394985574⟩,⟨false,396346202⟩⟩, ⟨⟨true,42974172⟩,⟨true,42789716⟩⟩,
        ⟨⟨false,4659062⟩,⟨false,4683420⟩⟩, ⟨⟨true,512894⟩,⟨true,509711⟩⟩,
        ⟨⟨false,55999⟩,⟨false,56439⟩⟩, ⟨⟨true,6254⟩,⟨true,6162⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3050325306960⟩,⟨false,3051614152267⟩⟩,
        ⟨⟨true,323346759328⟩,⟨true,322987828014⟩⟩,
        ⟨⟨false,34408321266⟩,⟨false,34471766459⟩⟩, ⟨⟨true,3696765016⟩,⟨true,3687102797⟩⟩,
        ⟨⟨false,397324831⟩,⟨false,398692263⟩⟩, ⟨⟨true,43231093⟩,⟨true,43045648⟩⟩,
        ⟨⟨false,4687189⟩,⟨false,4711685⟩⟩, ⟨⟨true,516015⟩,⟨true,512812⟩⟩,
        ⟨⟨false,56343⟩,⟨false,56785⟩⟩, ⟨⟨true,6291⟩,⟨true,6200⟩⟩,
        ⟨⟨false,666⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4658430081098⟩,⟨false,4660284075108⟩⟩, [
        ⟨⟨false,4636458259867⟩,⟨false,4638323876660⟩⟩,
        ⟨⟨true,444782091350⟩,⟨true,444262382024⟩⟩,
        ⟨⟨false,43775133285⟩,⟨false,43860781923⟩⟩, ⟨⟨true,4429208699⟩,⟨true,4416992008⟩⟩,
        ⟨⟨false,454616277⟩,⟨false,456254056⟩⟩, ⟨⟨true,47779729⟩,⟨true,47566973⟩⟩,
        ⟨⟨false,5045083⟩,⟨false,5072277⟩⟩, ⟨⟨true,544625⟩,⟨true,541134⟩⟩,
        ⟨⟨false,58559⟩,⟨false,59065⟩⟩, ⟨⟨true,6493⟩,⟨true,6352⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4658430081098⟩,⟨false,4660284075108⟩⟩,
        ⟨⟨true,446999969347⟩,⟨true,446479542943⟩⟩,
        ⟨⟨false,44003348285⟩,⟨false,44089268816⟩⟩, ⟨⟨true,4453138193⟩,⟨true,4440871794⟩⟩,
        ⟨⟨false,457149182⟩,⟨false,458794556⟩⟩, ⟨⟨true,48052508⟩,⟨true,47838677⟩⟩,
        ⟨⟨false,5074503⟩,⟨false,5101845⟩⟩, ⟨⟨true,547852⟩,⟨true,544341⟩⟩,
        ⟨⟨false,58910⟩,⟨false,59418⟩⟩, ⟨⟨true,6531⟩,⟨true,6390⟩⟩,
        ⟨⟨false,662⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5478613428339⟩,⟨false,5480697960831⟩⟩, [
        ⟨⟨false,5455688506152⟩,⟨false,5457786017714⟩⟩,
        ⟨⟨true,483703846572⟩,⟨true,483112507430⟩⟩,
        ⟨⟨false,45675351685⟩,⟨false,45767790733⟩⟩, ⟨⟨true,4525210355⟩,⟨true,4512471826⟩⟩,
        ⟨⟨false,459525004⟩,⟨false,461199740⟩⟩, ⟨⟨true,48039507⟩,⟨true,47824208⟩⟩,
        ⟨⟨false,5058763⟩,⟨false,5086158⟩⟩, ⟨⟨true,545398⟩,⟨true,541849⟩⟩,
        ⟨⟨false,58579⟩,⟨false,59133⟩⟩, ⟨⟨true,6525⟩,⟨true,6336⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5478613428339⟩,⟨false,5480697960831⟩⟩,
        ⟨⟨true,485969639854⟩,⟨true,485377558304⟩⟩,
        ⟨⟨false,45906028793⟩,⟨false,45998746160⟩⟩, ⟨⟨true,4549269509⟩,⟨true,4536480644⟩⟩,
        ⟨⟨false,462064781⟩,⟨false,463747161⟩⟩, ⟨⟨true,48312662⟩,⟨true,48096282⟩⟩,
        ⟨⟨false,5088204⟩,⟨false,5115748⟩⟩, ⟨⟨true,548625⟩,⟨true,545058⟩⟩,
        ⟨⟨false,58930⟩,⟨false,59486⟩⟩, ⟨⟨true,6563⟩,⟨true,6374⟩⟩,
        ⟨⟨false,646⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5883315930958⟩,⟨false,5885486041261⟩⟩, [
        ⟨⟨false,5860312038801⟩,⟨false,5862495337892⟩⟩,
        ⟨⟨true,490932342434⟩,⟨true,490309286182⟩⟩,
        ⟨⟨false,45832377947⟩,⟨false,45926177097⟩⟩, ⟨⟨true,4529022509⟩,⟨true,4516233775⟩⟩,
        ⟨⟨false,459619956⟩,⟨false,461296512⟩⟩, ⟨⟨true,48042069⟩,⟨true,47826670⟩⟩,
        ⟨⟨false,5058810⟩,⟨false,5086253⟩⟩, ⟨⟨true,545430⟩,⟨true,541833⟩⟩,
        ⟨⟨false,58563⟩,⟨false,59165⟩⟩, ⟨⟨true,6557⟩,⟨true,6320⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5883315930958⟩,⟨false,5885486041261⟩⟩,
        ⟨⟨true,493200031959⟩,⟨true,492576228469⟩⟩,
        ⟨⟨false,46063102804⟩,⟨false,46157180652⟩⟩, ⟨⟨true,4553082928⟩,⟨true,4540243838⟩⟩,
        ⟨⟨false,462159766⟩,⟨false,463843966⟩⟩, ⟨⟨true,48315225⟩,⟨true,48098744⟩⟩,
        ⟨⟨false,5088251⟩,⟨false,5115843⟩⟩, ⟨⟨true,548657⟩,⟨true,545042⟩⟩,
        ⟨⟨false,58914⟩,⟨false,59518⟩⟩, ⟨⟨true,6595⟩,⟨true,6358⟩⟩,
        ⟨⟨false,630⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6076500656930⟩,⟨false,6078712806164⟩⟩, [
        ⟨⟨false,6053475543702⟩,⟨false,6055701000227⟩⟩,
        ⟨⟨true,488605884961⟩,⟨true,487968570829⟩⟩,
        ⟨⟨false,45874521524⟩,⟨false,45968670855⟩⟩, ⟨⟨true,4528143188⟩,⟨true,4515343614⟩⟩,
        ⟨⟨false,459639755⟩,⟨false,461316695⟩⟩, ⟨⟨true,48041621⟩,⟨true,47826169⟩⟩,
        ⟨⟨false,5058802⟩,⟨false,5086293⟩⟩, ⟨⟨true,545447⟩,⟨true,541802⟩⟩,
        ⟨⟨false,58547⟩,⟨false,59197⟩⟩, ⟨⟨true,6574⟩,⟨true,6289⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6076500656930⟩,⟨false,6078712806164⟩⟩,
        ⟨⟨true,490873130728⟩,⟨true,490235072023⟩⟩,
        ⟨⟨false,46105256376⟩,⟨false,46199684409⟩⟩, ⟨⟨true,4552203369⟩,⟨true,4539353438⟩⟩,
        ⟨⟨false,462179572⟩,⟨false,463864157⟩⟩, ⟨⟨true,48314777⟩,⟨true,48098243⟩⟩,
        ⟨⟨false,5088243⟩,⟨false,5115883⟩⟩, ⟨⟨true,548674⟩,⟨true,545011⟩⟩,
        ⟨⟨false,58898⟩,⟨false,59550⟩⟩, ⟨⟨true,6612⟩,⟨true,6327⟩⟩,
        ⟨⟨false,614⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6165711335805⟩,⟨false,6167952137297⟩⟩, [
        ⟨⟨false,6142603207240⟩,⟨false,6144857551309⟩⟩,
        ⟨⟨true,484843334889⟩,⟨true,484199432769⟩⟩,
        ⟨⟨false,46039968821⟩,⟨false,46134635136⟩⟩, ⟨⟨true,4520584513⟩,⟨true,4507751966⟩⟩,
        ⟨⟨false,459997035⟩,⟨false,461676172⟩⟩, ⟨⟨true,48024239⟩,⟨true,47808617⟩⟩,
        ⟨⟨false,5059647⟩,⟨false,5087195⟩⟩, ⟨⟨true,545425⟩,⟨true,541732⟩⟩,
        ⟨⟨false,58531⟩,⟨false,59229⟩⟩, ⟨⟨true,6590⟩,⟨true,6257⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6165711335805⟩,⟨false,6167952137297⟩⟩,
        ⟨⟨true,487106788386⟩,⟨true,486462146721⟩⟩,
        ⟨⟨false,46270883014⟩,⟨false,46365827943⟩⟩, ⟨⟨true,4544635964⟩,⟨true,4531753045⟩⟩,
        ⟨⟨false,462537293⟩,⟨false,464224073⟩⟩, ⟨⟨true,48297373⟩,⟨true,48080668⟩⟩,
        ⟨⟨false,5089089⟩,⟨false,5116785⟩⟩, ⟨⟨true,548652⟩,⟨true,544941⟩⟩,
        ⟨⟨false,58882⟩,⟨false,59582⟩⟩, ⟨⟨true,6628⟩,⟨true,6295⟩⟩,
        ⟨⟨false,598⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6205566876399⟩,⟨false,6207824682150⟩⟩, [
        ⟨⟨false,6182352043702⟩,⟨false,6184623558180⟩⟩,
        ⟨⟨true,481955795188⟩,⟨true,481308742202⟩⟩,
        ⟨⟨false,46252694998⟩,⟨false,46347789617⟩⟩, ⟨⟨true,4504690502⟩,⟨true,4491812963⟩⟩,
        ⟨⟨false,461200972⟩,⟨false,462884449⟩⟩, ⟨⟨true,47931865⟩,⟨true,47715783⟩⟩,
        ⟨⟨false,5066805⟩,⟨false,5094436⟩⟩, ⟨⟨true,544886⟩,⟨true,541141⟩⟩,
        ⟨⟨false,58551⟩,⟨false,59297⟩⟩, ⟨⟨true,6606⟩,⟨true,6225⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6205566876399⟩,⟨false,6207824682150⟩⟩,
        ⟨⟨true,484211276397⟩,⟨true,483563488771⟩⟩,
        ⟨⟨false,46484213087⟩,⟨false,46579586435⟩⟩, ⟨⟨true,4528695596⟩,⟨true,4515767654⟩⟩,
        ⟨⟨false,463744831⟩,⟨false,465435958⟩⟩, ⟨⟨true,48204714⟩,⟨true,47987550⟩⟩,
        ⟨⟨false,5096270⟩,⟨false,5124049⟩⟩, ⟨⟨true,548111⟩,⟨true,544347⟩⟩,
        ⟨⟨false,58902⟩,⟨false,59650⟩⟩, ⟨⟨true,6644⟩,⟨true,6263⟩⟩,
        ⟨⟨false,582⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6222793027973⟩,⟨false,6225060032997⟩⟩, [
        ⟨⟨false,6199485726972⟩,⟨false,6201766525041⟩⟩,
        ⟨⟨true,480185526640⟩,⟨true,479536753508⟩⟩,
        ⟨⟨false,46436894085⟩,⟨false,46532273171⟩⟩, ⟨⟨true,4485387540⟩,⟨true,4472467813⟩⟩,
        ⟨⟨false,463238287⟩,⟨false,464927438⟩⟩, ⟨⟨true,47715331⟩,⟨true,47498501⟩⟩,
        ⟨⟨false,5089958⟩,⟨false,5117725⟩⟩, ⟨⟨true,542414⟩,⟨true,538608⟩⟩,
        ⟨⟨false,58798⟩,⟨false,59593⟩⟩, ⟨⟨true,6602⟩,⟨true,6173⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6222793027973⟩,⟨false,6225060032997⟩⟩,
        ⟨⟨true,482431316843⟩,⟨true,481781812708⟩⟩,
        ⟨⟨false,46669434963⟩,⟨false,46765093165⟩⟩, ⟨⟨true,4509283916⟩,⟨true,4496313686⟩⟩,
        ⟨⟨false,465793781⟩,⟨false,467490599⟩⟩, ⟨⟨true,47986925⟩,⟨true,47769012⟩⟩,
        ⟨⟨false,5119560⟩,⟨false,5147474⟩⟩, ⟨⟨true,545623⟩,⟨true,541798⟩⟩,
        ⟨⟨false,59150⟩,⟨false,59947⟩⟩, ⟨⟨true,6640⟩,⟨true,6210⟩⟩,
        ⟨⟨false,566⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,888067083973⟩,⟨true,877494856783⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,888067083973⟩,⟨true,877494856783⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z10B0
