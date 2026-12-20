import Discharge.CalEarly.P2Z59D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z59B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z59D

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

private def midA : Iv := ⟨⟨false,14782301680677⟩,⟨false,14784380057154⟩⟩
private def halfA : Iv := ⟨⟨false,3798769677132⟩,⟨false,3798817432991⟩⟩
private def midB : Iv := ⟨⟨false,22593325260165⟩,⟨false,22595519367015⟩⟩
private def halfB : Iv := ⟨⟨false,4012253902351⟩,⟨false,4012321876875⟩⟩
private def midDiff : Iv := ⟨⟨true,7811139309863⟩,⟨true,7811023579485⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890399974804⟩,⟨true,3890339242397⟩⟩,
    ⟨⟨false,129423193742⟩,⟨false,129423619359⟩⟩, ⟨⟨false,822976431⟩,⟨false,823074404⟩⟩,
    ⟨⟨true,15672241⟩,⟨true,15671219⟩⟩, ⟨⟨true,776366⟩,⟨true,776297⟩⟩,
    ⟨⟨false,14914⟩,⟨false,14920⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890339671508⟩,⟨false,3890399578160⟩⟩,
    ⟨⟨false,132006485632⟩,⟨false,132007476966⟩⟩, ⟨⟨false,1175666756⟩,⟨false,1175764530⟩⟩,
    ⟨⟨true,13618215⟩,⟨true,13618085⟩⟩, ⟨⟨true,1043925⟩,⟨true,1043827⟩⟩,
    ⟨⟨false,10927⟩,⟨false,10931⟩⟩, ⟨⟨false,1353⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1168418927981⟩,⟨false,1168750989926⟩⟩, [
        ⟨⟨false,1162145326359⟩,⟨false,1162481198393⟩⟩,
        ⟨⟨true,120250129845⟩,⟨true,120142708174⟩⟩,
        ⟨⟨false,12499188040⟩,⟨false,12518483556⟩⟩, ⟨⟨true,1311308948⟩,⟨true,1308380985⟩⟩,
        ⟨⟨false,137771467⟩,⟨false,138181576⟩⟩, ⟨⟨true,14644656⟩,⟨true,14589765⟩⟩,
        ⟨⟨false,1553388⟩,⟨false,1560546⟩⟩, ⟨⟨true,167166⟩,⟨true,166226⟩⟩,
        ⟨⟨false,17859⟩,⟨false,18007⟩⟩, ⟨⟨true,1969⟩,⟨true,1910⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1168418927981⟩,⟨false,1168750989926⟩⟩,
        ⟨⟨true,120906912652⟩,⟨true,120799431037⟩⟩,
        ⟨⟨false,12568342479⟩,⟨false,12587695531⟩⟩, ⟨⟨true,1318644339⟩,⟨true,1315704550⟩⟩,
        ⟨⟨false,138551245⟩,⟨false,138963256⟩⟩, ⟨⟨true,14728386⟩,⟨true,14673216⟩⟩,
        ⟨⟨false,1562363⟩,⟨false,1569563⟩⟩, ⟨⟨true,168140⟩,⟨true,167195⟩⟩,
        ⟨⟨false,17965⟩,⟨false,18115⟩⟩, ⟨⟨true,1977⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1972223377324⟩,⟨false,1972732744555⟩⟩, [
        ⟨⟨false,1963684837408⟩,⟨false,1964200195787⟩⟩,
        ⟨⟨true,180113912876⟩,⟨true,179942552587⟩⟩,
        ⟨⟨false,17015693875⟩,⟨false,17043999304⟩⟩, ⟨⟨true,1657456319⟩,⟨true,1653493129⟩⟩,
        ⟨⟨false,164431041⟩,⟨false,164950033⟩⟩, ⟨⟨true,16735918⟩,⟨true,16670081⟩⟩,
        ⟨⟨false,1717218⟩,⟨false,1725472⟩⟩, ⟨⟨true,180298⟩,⟨true,179222⟩⟩,
        ⟨⟨false,18878⟩,⟨false,19081⟩⟩, ⟨⟨true,2078⟩,⟨true,1970⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1972223377324⟩,⟨false,1972732744555⟩⟩,
        ⟨⟨true,180943776434⟩,⟨true,180772346220⟩⟩,
        ⟨⟨false,17098218186⟩,⟨false,17126596529⟩⟩, ⟨⟨true,1665837446⟩,⟨true,1661860015⟩⟩,
        ⟨⟨false,165292994⟩,⟨false,165814178⟩⟩, ⟨⟨true,16826207⟩,⟨true,16760059⟩⟩,
        ⟨⟨false,1726715⟩,⟨false,1735014⟩⟩, ⟨⟨true,181315⟩,⟨true,180236⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19191⟩⟩, ⟨⟨true,2086⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2508975290734⟩,⟨false,2509569226713⟩⟩, [
        ⟨⟨false,2499858113611⟩,⟨false,2500458974862⟩⟩,
        ⟨⟨true,204619505551⟩,⟨true,204410114451⟩⟩,
        ⟨⟨false,18169530478⟩,⟨false,18201444655⟩⟩, ⟨⟨true,1713739556⟩,⟨true,1709503746⟩⟩,
        ⟨⟨false,167218275⟩,⟨false,167756170⟩⟩, ⟨⟨true,16878812⟩,⟨true,16811695⟩⟩,
        ⟨⟨false,1724523⟩,⟨false,1732894⟩⟩, ⟨⟨true,180710⟩,⟨true,179583⟩⟩,
        ⟨⟨false,18878⟩,⟨false,19129⟩⟩, ⟨⟨true,2110⟩,⟨true,1954⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2508975290734⟩,⟨false,2509569226713⟩⟩,
        ⟨⟨true,205477463185⟩,⟨true,205267996433⟩⟩,
        ⟨⟨false,18253452545⟩,⟨false,18285442643⟩⟩, ⟨⟨true,1722192008⟩,⟨true,1717941659⟩⟩,
        ⟨⟨false,168083899⟩,⟨false,168624013⟩⟩, ⟨⟨true,16969299⟩,⟨true,16901864⟩⟩,
        ⟨⟨false,1734030⟩,⟨false,1742444⟩⟩, ⟨⟨true,181729⟩,⟨true,180598⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19239⟩⟩, ⟨⟨true,2118⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2856886268007⟩,⟨false,2857513296939⟩⟩, [
        ⟨⟨false,2847709357804⟩,⟨false,2848343483414⟩⟩,
        ⟨⟨true,210370357954⟩,⟨true,210138076807⟩⟩,
        ⟨⟨false,18288332904⟩,⟨false,18321198337⟩⟩, ⟨⟨true,1716502928⟩,⟨true,1712233265⟩⟩,
        ⟨⟨false,167284615⟩,⟨false,167823713⟩⟩, ⟨⟨true,16880544⟩,⟨true,16813350⟩⟩,
        ⟨⟨false,1724546⟩,⟨false,1732965⟩⟩, ⟨⟨true,180742⟩,⟨true,179567⟩⟩,
        ⟨⟨false,18862⟩,⟨false,19161⟩⟩, ⟨⟨true,2142⟩,⟨true,1938⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2856886268007⟩,⟨false,2857513296939⟩⟩,
        ⟨⟨true,211229690481⟩,⟨true,210997330745⟩⟩,
        ⟨⟨false,18372288321⟩,⟨false,18405229924⟩⟩, ⟨⟨true,1724956231⟩,⟨true,1720672019⟩⟩,
        ⟨⟨false,168150263⟩,⟨false,168691579⟩⟩, ⟨⟨true,16971032⟩,⟨true,16903519⟩⟩,
        ⟨⟨false,1734053⟩,⟨false,1742515⟩⟩, ⟨⟨true,181761⟩,⟨true,180582⟩⟩,
        ⟨⟨false,18971⟩,⟨false,19271⟩⟩, ⟨⟨true,2150⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3075773132329⟩,⟨false,3076421814943⟩⟩, [
        ⟨⟨false,3066570244993⟩,⟨false,3067226144725⟩⟩,
        ⟨⟨true,207563258970⟩,⟨true,207316860541⟩⟩,
        ⟨⟨false,18339961997⟩,⟨false,18373224606⟩⟩, ⟨⟨true,1715418280⟩,⟨true,1711135859⟩⟩,
        ⟨⟨false,167309087⟩,⟨false,167848634⟩⟩, ⟨⟨true,16879983⟩,⟨true,16812735⟩⟩,
        ⟨⟨false,1724541⟩,⟨false,1733008⟩⟩, ⟨⟨true,180758⟩,⟨true,179535⟩⟩,
        ⟨⟨false,18846⟩,⟨false,19193⟩⟩, ⟨⟨true,2158⟩,⟨true,1906⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3075773132329⟩,⟨false,3076421814943⟩⟩,
        ⟨⟨true,208422044270⟩,⟨true,208175570543⟩⟩,
        ⟨⟨false,18423929734⟩,⟨false,18457268574⟩⟩, ⟨⟨true,1723871289⟩,⟨true,1719574320⟩⟩,
        ⟨⟨false,168174744⟩,⟨false,168716506⟩⟩, ⟨⟨true,16970471⟩,⟨true,16902904⟩⟩,
        ⟨⟨false,1734048⟩,⟨false,1742558⟩⟩, ⟨⟨true,181777⟩,⟨true,180550⟩⟩,
        ⟨⟨false,18955⟩,⟨false,19303⟩⟩, ⟨⟨true,2166⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3209440617178⟩,⟨false,3210113416685⟩⟩, [
        ⟨⟨false,3200112641992⟩,⟨false,3200792969587⟩⟩,
        ⟨⟨true,201905246359⟩,⟨true,201649889019⟩⟩,
        ⟨⟨false,18589350895⟩,⟨false,18623295411⟩⟩, ⟨⟨true,1704020710⟩,⟨true,1699691198⟩⟩,
        ⟨⟨false,167846932⟩,⟨false,168389647⟩⟩, ⟨⟨true,16853907⟩,⟨true,16786423⟩⟩,
        ⟨⟨false,1725816⟩,⟨false,1734340⟩⟩, ⟨⟨true,180716⟩,⟨true,179445⟩⟩,
        ⟨⟨false,18830⟩,⟨false,19225⟩⟩, ⟨⟨true,2174⟩,⟨true,1874⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3209440617178⟩,⟨false,3210113416685⟩⟩,
        ⟨⟨true,202758313741⟩,⟨true,202502889289⟩⟩,
        ⟨⟨false,18673588583⟩,⟨false,18707609180⟩⟩, ⟨⟨true,1712460632⟩,⟨true,1708116542⟩⟩,
        ⟨⟨false,168713233⟩,⟨false,169258176⟩⟩, ⟨⟨true,16944362⟩,⟨true,16876562⟩⟩,
        ⟨⟨false,1735324⟩,⟨false,1743891⟩⟩, ⟨⟨true,181735⟩,⟨true,180460⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19335⟩⟩, ⟨⟨true,2182⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3288673031435⟩,⟨false,3289366691448⟩⟩, [
        ⟨⟨false,3279136204843⟩,⟨false,3279837692661⟩⟩,
        ⟨⟨true,196208390496⟩,⟨true,195947228752⟩⟩,
        ⟨⟨false,19005795956⟩,⟨false,19040494828⟩⟩, ⟨⟨true,1673157650⟩,⟨true,1668750839⟩⟩,
        ⟨⟨false,170164382⟩,⟨false,170714945⟩⟩, ⟨⟨true,16677724⟩,⟨true,16609434⟩⟩,
        ⟨⟨false,1739354⟩,⟨false,1747988⟩⟩, ⟨⟨true,179686⟩,⟨true,178360⟩⟩,
        ⟨⟨false,18889⟩,⟨false,19332⟩⟩, ⟨⟨true,2189⟩,⟨true,1841⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3288673031435⟩,⟨false,3289366691448⟩⟩,
        ⟨⟨true,197045980556⟩,⟨true,196784760463⟩⟩,
        ⟨⟨false,19091196030⟩,⟨false,19125970986⟩⟩, ⟨⟨true,1681509178⟩,⟨true,1677087725⟩⟩,
        ⟨⟨false,171037487⟩,⟨false,171590286⟩⟩, ⟨⟨true,16767650⟩,⟨true,16699042⟩⟩,
        ⟨⟨false,1748902⟩,⟨false,1757581⟩⟩, ⟨⟨true,180703⟩,⟨true,179373⟩⟩,
        ⟨⟨false,18998⟩,⟨false,19443⟩⟩, ⟨⟨true,2197⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3334261078657⟩,⟨false,3334970580615⟩⟩, [
        ⟨⟨false,3324485838704⟩,⟨false,3325203382314⟩⟩,
        ⟨⟨true,191583388190⟩,⟨true,191318425337⟩⟩,
        ⟨⟨false,19480788854⟩,⟨false,19516161601⟩⟩, ⟨⟨true,1624029972⟩,⟨true,1619526908⟩⟩,
        ⟨⟨false,175281030⟩,⟨false,175844218⟩⟩, ⟨⟨true,16141239⟩,⟨true,16071258⟩⟩,
        ⟨⟨false,1795966⟩,⟨false,1804842⟩⟩, ⟨⟨true,173694⟩,⟨true,172295⟩⟩,
        ⟨⟨false,19506⟩,⟨false,20000⟩⟩, ⟨⟨true,2142⟩,⟨true,1746⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3334261078657⟩,⟨false,3334970580615⟩⟩,
        ⟨⟨true,192396319911⟩,⟨true,192131305018⟩⟩,
        ⟨⟨false,19568757192⟩,⟨false,19604206660⟩⟩, ⟨⟨true,1632112176⟩,⟨true,1627594281⟩⟩,
        ⟨⟨false,176182563⟩,⟨false,176748023⟩⟩, ⟨⟨true,16228145⟩,⟨true,16157840⟩⟩,
        ⟨⟨false,1805836⟩,⟨false,1814757⟩⟩, ⟨⟨true,174676⟩,⟨true,173275⟩⟩,
        ⟨⟨false,19620⟩,⟨false,20116⟩⟩, ⟨⟨true,2150⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3140050143769⟩,⟨false,3141388588158⟩⟩, [
        ⟨⟨false,3122341172691⟩,⟨false,3123685771495⟩⟩,
        ⟨⟨true,331239609339⟩,⟨true,330885513544⟩⟩,
        ⟨⟨false,35278478301⟩,⟨false,35340357766⟩⟩, ⟨⟨true,3792803263⟩,⟨true,3783411161⟩⟩,
        ⟨⟨false,408030842⟩,⟨false,409359255⟩⟩, ⟨⟨true,44421024⟩,⟨true,44240752⟩⟩,
        ⟨⟨false,4821129⟩,⟨false,4844968⟩⟩, ⟨⟨true,531004⟩,⟨true,527879⟩⟩,
        ⟨⟨false,58046⟩,⟨false,58476⟩⟩, ⟨⟨true,6483⟩,⟨true,6394⟩⟩,
        ⟨⟨false,685⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3140050143769⟩,⟨false,3141388588158⟩⟩,
        ⟨⟨true,333139576173⟩,⟨true,332784757104⟩⟩,
        ⟨⟨false,35483313095⟩,⟨false,35545428432⟩⟩, ⟨⟨true,3815056825⟩,⟨true,3805621073⟩⟩,
        ⟨⟨false,410451241⟩,⟨false,411786495⟩⟩, ⟨⟨true,44687040⟩,⟨true,44505789⟩⟩,
        ⟨⟨false,4850281⟩,⟨false,4874260⟩⟩, ⟨⟨true,534245⟩,⟨true,531097⟩⟩,
        ⟨⟨false,58399⟩,⟨false,58835⟩⟩, ⟨⟨true,6522⟩,⟨true,6432⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4782263846244⟩,⟨false,4784185757346⟩⟩, [
        ⟨⟨false,4759646172020⟩,⟨false,4761577460216⟩⟩,
        ⟨⟨true,457252159954⟩,⟨true,456741136991⟩⟩,
        ⟨⟨false,45066486766⟩,⟨false,45150048934⟩⟩, ⟨⟨true,4564964001⟩,⟨true,4553060786⟩⟩,
        ⟨⟨false,469171850⟩,⟨false,470768662⟩⟩, ⟨⟨true,49351448⟩,⟨true,49143705⟩⟩,
        ⟨⟨false,5217677⟩,⟨false,5244283⟩⟩, ⟨⟨true,563611⟩,⟨true,560191⟩⟩,
        ⟨⟨false,60679⟩,⟨false,61174⟩⟩, ⟨⟨true,6729⟩,⟨true,6588⟩⟩,
        ⟨⟨false,681⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4782263846244⟩,⟨false,4784185757346⟩⟩,
        ⟨⟨true,459538271054⟩,⟨true,459026371486⟩⟩,
        ⟨⟨false,45301985567⟩,⟨false,45385830319⟩⟩, ⟨⟨true,4589683316⟩,⟨true,4577729747⟩⟩,
        ⟨⟨false,471791152⟩,⟨false,473395598⟩⟩, ⟨⟨true,49633766⟩,⟨true,49424955⟩⟩,
        ⟨⟨false,5248159⟩,⟨false,5274915⟩⟩, ⟨⟨true,566964⟩,⟨true,563515⟩⟩,
        ⟨⟨false,61042⟩,⟨false,61545⟩⟩, ⟨⟨true,6769⟩,⟨true,6627⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5613077482856⟩,⟨false,5615236237780⟩⟩, [
        ⟨⟨false,5589492077290⟩,⟨false,5591661367177⟩⟩,
        ⟨⟨true,496726069705⟩,⟨true,496146551294⟩⟩,
        ⟨⟨false,46996290742⟩,⟨false,47086346733⟩⟩, ⟨⟨true,4662547408⟩,⟨true,4650143357⟩⟩,
        ⟨⟨false,474168674⟩,⟨false,475801104⟩⟩, ⟨⟨true,49616044⟩,⟨true,49405848⟩⟩,
        ⟨⟨false,5231636⟩,⟨false,5258436⟩⟩, ⟨⟨true,564397⟩,⟨true,560927⟩⟩,
        ⟨⟨false,60699⟩,⟨false,61242⟩⟩, ⟨⟨true,6761⟩,⟨true,6572⟩⟩,
        ⟨⟨false,665⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5613077482856⟩,⟨false,5615236237780⟩⟩,
        ⟨⟨true,499060895903⟩,⟨true,498480469418⟩⟩,
        ⟨⟨false,47234295330⟩,⟨false,47324640474⟩⟩, ⟨⟨true,4687398815⟩,⟨true,4674943787⟩⟩,
        ⟨⟨false,476794986⟩,⟨false,478435095⟩⟩, ⟨⟨true,49898746⟩,⟨true,49687477⟩⟩,
        ⟨⟨false,5262139⟩,⟨false,5289089⟩⟩, ⟨⟨true,567752⟩,⟨true,564251⟩⟩,
        ⟨⟨false,61062⟩,⟨false,61613⟩⟩, ⟨⟨true,6801⟩,⟨true,6611⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6019669015297⟩,⟨false,6021915429091⟩⟩, [
        ⟨⟨false,5996003983008⟩,⟨false,5998261103394⟩⟩,
        ⟨⟨true,504003888456⟩,⟨true,503394537973⟩⟩,
        ⟨⟨false,47154700196⟩,⟨false,47246052560⟩⟩, ⟨⟨true,4666396125⟩,⟨true,4653943841⟩⟩,
        ⟨⟨false,474264725⟩,⟨false,475898913⟩⟩, ⟨⟨true,49618635⟩,⟨true,49408341⟩⟩,
        ⟨⟨false,5231683⟩,⟨false,5258531⟩⟩, ⟨⟨true,564429⟩,⟨true,560911⟩⟩,
        ⟨⟨false,60683⟩,⟨false,61274⟩⟩, ⟨⟨true,6793⟩,⟨true,6556⟩⟩,
        ⟨⟨false,649⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6019669015297⟩,⟨false,6021915429091⟩⟩,
        ⟨⟨true,506340629924⟩,⟨true,505730366043⟩⟩,
        ⟨⟨false,47392753058⟩,⟨false,47484394970⟩⟩, ⟨⟨true,4691248807⟩,⟨true,4678745534⟩⟩,
        ⟨⟨false,476891071⟩,⟨false,478532939⟩⟩, ⟨⟨true,49901337⟩,⟨true,49689970⟩⟩,
        ⟨⟨false,5262186⟩,⟨false,5289184⟩⟩, ⟨⟨true,567784⟩,⟨true,564235⟩⟩,
        ⟨⟨false,61046⟩,⟨false,61645⟩⟩, ⟨⟨true,6833⟩,⟨true,6595⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6212145391758⟩,⟨false,6214434508904⟩⟩, [
        ⟨⟨false,6188459261327⟩,⟨false,6190759190941⟩⟩,
        ⟨⟨true,501689213417⟩,⟨true,501066643228⟩⟩,
        ⟨⟨false,47196623637⟩,⟨false,47288300048⟩⟩, ⟨⟨true,4665521298⟩,⟨true,4653058903⟩⟩,
        ⟨⟨false,474284432⟩,⟨false,475918977⟩⟩, ⟨⟨true,49618189⟩,⟨true,49407841⟩⟩,
        ⟨⟨false,5231675⟩,⟨false,5258571⟩⟩, ⟨⟨true,564446⟩,⟨true,560880⟩⟩,
        ⟨⟨false,60667⟩,⟨false,61306⟩⟩, ⟨⟨true,6810⟩,⟨true,6525⟩⟩,
        ⟨⟨false,633⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6212145391758⟩,⟨false,6214434508904⟩⟩,
        ⟨⟨true,504025513617⟩,⟨true,503402032573⟩⟩,
        ⟨⟨false,47434686440⟩,⟨false,47526652402⟩⟩, ⟨⟨true,4690373746⟩,⟨true,4677860361⟩⟩,
        ⟨⟨false,476910783⟩,⟨false,478553010⟩⟩, ⟨⟨true,49900891⟩,⟨true,49689470⟩⟩,
        ⟨⟨false,5262178⟩,⟨false,5289224⟩⟩, ⟨⟨true,567801⟩,⟨true,564204⟩⟩,
        ⟨⟨false,61030⟩,⟨false,61677⟩⟩, ⟨⟨true,6850⟩,⟨true,6564⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6300281948617⟩,⟨false,6302599778209⟩⟩, [
        ⟨⟨false,6276513793686⟩,⟨false,6278842648957⟩⟩,
        ⟨⟨true,497971373084⟩,⟨true,497342757120⟩⟩,
        ⟨⟨false,47360134682⟩,⟨false,47452283413⟩⟩, ⟨⟨true,4658049360⟩,⟨true,4645556966⟩⟩,
        ⟨⟨false,474637715⟩,⟨false,476274272⟩⟩, ⟨⟨true,49600997⟩,⟨true,49390488⟩⟩,
        ⟨⟨false,5232511⟩,⟨false,5259462⟩⟩, ⟨⟨true,564426⟩,⟨true,560811⟩⟩,
        ⟨⟨false,60651⟩,⟨false,61338⟩⟩, ⟨⟨true,6826⟩,⟨true,6493⟩⟩,
        ⟨⟨false,617⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6300281948617⟩,⟨false,6302599778209⟩⟩,
        ⟨⟨true,500303925402⟩,⟨true,499674403101⟩⟩,
        ⟨⟨false,47598374786⟩,⟨false,47690812969⟩⟩, ⟨⟨true,4682893172⟩,⟨true,4670349774⟩⟩,
        ⟨⟨false,477264497⟩,⟨false,478908736⟩⟩, ⟨⟨true,49883677⟩,⟨true,49672093⟩⟩,
        ⟨⟨false,5263015⟩,⟨false,5290115⟩⟩, ⟨⟨true,567781⟩,⟨true,564135⟩⟩,
        ⟨⟨false,61014⟩,⟨false,61709⟩⟩, ⟨⟨true,6866⟩,⟨true,6532⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6339322411268⟩,⟨false,6341657090361⟩⟩, [
        ⟨⟨false,6315449655943⟩,⟨false,6317795508640⟩⟩,
        ⟨⟨true,495141626740⟩,⟨true,494510129323⟩⟩,
        ⟨⟨false,47568696410⟩,⟨false,47661235170⟩⟩, ⟨⟨true,4642459436⟩,⟨true,4629926181⟩⟩,
        ⟨⟨false,475819167⟩,⟨false,477459658⟩⟩, ⟨⟨true,49510303⟩,⟨true,49299374⟩⟩,
        ⟨⟨false,5239542⟩,⟨false,5266572⟩⟩, ⟨⟨true,563895⟩,⟨true,560227⟩⟩,
        ⟨⟨false,60670⟩,⟨false,61406⟩⟩, ⟨⟨true,6842⟩,⟨true,6461⟩⟩,
        ⟨⟨false,601⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6339322411268⟩,⟨false,6341657090361⟩⟩,
        ⟨⟨true,497466360386⟩,⟨true,496833960883⟩⟩,
        ⟨⟨false,47807529046⟩,⟨false,47900357379⟩⟩, ⟨⟨true,4667257738⟩,⟨true,4654673453⟩⟩,
        ⟨⟨false,478449488⟩,⟨false,480097665⟩⟩, ⟨⟨true,49792704⟩,⟨true,49580702⟩⟩,
        ⟨⟨false,5270067⟩,⟨false,5297247⟩⟩, ⟨⟨true,567246⟩,⟨true,563550⟩⟩,
        ⟨⟨false,61033⟩,⟨false,61777⟩⟩, ⟨⟨true,6882⟩,⟨true,6500⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6356050793994⟩,⟨false,6358394495071⟩⟩, [
        ⟨⟨false,6332088146981⟩,⟨false,6334443094362⟩⟩,
        ⟨⟨true,493421519591⟩,⟨true,492788433646⟩⟩,
        ⟨⟨false,47747780720⟩,⟨false,47840577565⟩⟩, ⟨⟨true,4623681535⟩,⟨true,4611110075⟩⟩,
        ⟨⟨false,477802228⟩,⟨false,479447848⟩⟩, ⟨⟨true,49299410⟩,⟨true,49087806⟩⟩,
        ⟨⟨false,5262105⟩,⟨false,5289264⟩⟩, ⟨⟨true,561484⟩,⟨true,557760⟩⟩,
        ⟨⟨false,60909⟩,⟨false,61697⟩⟩, ⟨⟨true,6838⟩,⟨true,6409⟩⟩,
        ⟨⟨false,585⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6356050793994⟩,⟨false,6358394495071⟩⟩,
        ⟨⟨true,495736826752⟩,⟨true,495102841783⟩⟩,
        ⟨⟨false,47987608813⟩,⟨false,48080695609⟩⟩, ⟨⟨true,4648373962⟩,⟨true,4635751380⟩⟩,
        ⟨⟨false,480443886⟩,⟨false,482097210⟩⟩, ⟨⟨true,49580591⟩,⟨true,49367906⟩⟩,
        ⟨⟨false,5292762⟩,⟨false,5320069⟩⟩, ⟨⟨true,564821⟩,⟨true,561067⟩⟩,
        ⟨⟨false,61278⟩,⟨false,62072⟩⟩, ⟨⟨true,6878⟩,⟨true,6448⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,148011180662⟩,⟨false,158583407852⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,148011180662⟩,⟨false,158583407852⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z59B0
