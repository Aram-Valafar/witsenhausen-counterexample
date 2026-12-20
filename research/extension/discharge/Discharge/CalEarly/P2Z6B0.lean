import Discharge.CalEarly.P2Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z6B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z6D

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

private def midA : Iv := ⟨⟨false,14562138148570⟩,⟨false,14564218517739⟩⟩
private def halfA : Iv := ⟨⟨false,3793741879290⟩,⟨false,3793790109016⟩⟩
private def midB : Iv := ⟨⟨false,22360955581868⟩,⟨false,22363152527574⟩⟩
private def halfB : Iv := ⟨⟨false,4005075554003⟩,⟨false,4005143900824⟩⟩
private def midDiff : Iv := ⟨⟨true,7798934009837⟩,⟨true,7798817433296⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884076547830⟩,⟨true,3884017157190⟩⟩,
    ⟨⟨false,129378867981⟩,⟨false,129379304484⟩⟩, ⟨⟨false,812585455⟩,⟨false,812683628⟩⟩,
    ⟨⟨true,15780339⟩,⟨true,15779302⟩⟩, ⟨⟨true,769638⟩,⟨true,769569⟩⟩,
    ⟨⟨false,15096⟩,⟨false,15102⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884013741879⟩,⟨false,3884079995703⟩⟩,
    ⟨⟨false,131902266538⟩,⟨false,131903269764⟩⟩, ⟨⟨false,1165316903⟩,⟨false,1165414865⟩⟩,
    ⟨⟨true,13631897⟩,⟨true,13631750⟩⟩, ⟨⟨true,1034123⟩,⟨true,1034024⟩⟩,
    ⟨⟨false,11008⟩,⟨false,11013⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1138364079223⟩,⟨false,1138685417018⟩⟩, [
        ⟨⟨false,1132257429041⟩,⟨false,1132582362759⟩⟩,
        ⟨⟨true,117103166581⟩,⟨true,117000291514⟩⟩,
        ⟨⟨false,12166871910⟩,⟨false,12185319630⟩⟩, ⟨⟨true,1275838294⟩,⟨true,1273040419⟩⟩,
        ⟨⟨false,133992854⟩,⟨false,134384680⟩⟩, ⟨⟨true,14236121⟩,⟨true,14183676⟩⟩,
        ⟨⟨false,1509531⟩,⟨false,1516376⟩⟩, ⟨⟨true,162371⟩,⟨true,161467⟩⟩,
        ⟨⟨false,17343⟩,⟨false,17485⟩⟩, ⟨⟨true,1912⟩,⟨true,1853⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1138364079223⟩,⟨false,1138685417018⟩⟩,
        ⟨⟨true,117742196636⟩,⟨true,117639259527⟩⟩,
        ⟨⟨false,12234127976⟩,⟨false,12252631205⟩⟩, ⟨⟨true,1282969198⟩,⟨true,1280159957⟩⟩,
        ⟨⟨false,134750597⟩,⟨false,135144249⟩⟩, ⟨⟨true,14317447⟩,⟨true,14264737⟩⟩,
        ⟨⟨false,1518243⟩,⟨false,1525129⟩⟩, ⟨⟨true,163315⟩,⟨true,162407⟩⟩,
        ⟨⟨false,17444⟩,⟨false,17587⟩⟩, ⟨⟨true,1922⟩,⟨true,1863⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1927204032860⟩,⟨false,1927697775581⟩⟩, [
        ⟨⟨false,1918877250353⟩,⟨false,1919376669289⟩⟩,
        ⟨⟨true,175817058288⟩,⟨true,175652634382⟩⟩,
        ⟨⟨false,16594177181⟩,⟨false,16621292423⟩⟩, ⟨⟨true,1614942524⟩,⟨true,1611148731⟩⟩,
        ⟨⟨false,160097345⟩,⟨false,160593941⟩⟩, ⟨⟨true,16282603⟩,⟨true,16219617⟩⟩,
        ⟨⟨false,1669785⟩,⟨false,1677688⟩⟩, ⟨⟨true,175208⟩,⟨true,174175⟩⟩,
        ⟨⟨false,18337⟩,⟨false,18536⟩⟩, ⟨⟨true,2019⟩,⟨true,1910⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1927204032860⟩,⟨false,1927697775581⟩⟩,
        ⟨⟨true,176625652404⟩,⟨true,176461155224⟩⟩,
        ⟨⟨false,16674524315⟩,⟨false,16701710016⟩⟩, ⟨⟨true,1623096801⟩,⟨true,1619289301⟩⟩,
        ⟨⟨false,160935468⟩,⟨false,161434166⟩⟩, ⟨⟨true,16370338⟩,⟨true,16307059⟩⟩,
        ⟨⟨false,1679007⟩,⟨false,1686952⟩⟩, ⟨⟨true,176193⟩,⟨true,175155⟩⟩,
        ⟨⟨false,18442⟩,⟨false,18641⟩⟩, ⟨⟨true,2030⟩,⟨true,1921⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2457846632399⟩,⟨false,2458422845098⟩⟩, [
        ⟨⟨false,2448948768973⟩,⟨false,2449531555561⟩⟩,
        ⟨⟨true,200022451404⟩,⟨true,199821208585⟩⟩,
        ⟨⟨false,17733004180⟩,⟨false,17763615349⟩⟩, ⟨⟨true,1670447650⟩,⟨true,1666389602⟩⟩,
        ⟨⟨false,162844373⟩,⟨false,163359302⟩⟩, ⟨⟨true,16423329⟩,⟨true,16359095⟩⟩,
        ⟨⟨false,1676976⟩,⟨false,1684991⟩⟩, ⟨⟨true,175614⟩,⟨true,174530⟩⟩,
        ⟨⟨false,18335⟩,⟨false,18584⟩⟩, ⟨⟨true,2051⟩,⟨true,1894⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2457846632399⟩,⟨false,2458422845098⟩⟩,
        ⟨⟨true,200858752532⟩,⟨true,200657430376⟩⟩,
        ⟨⟨false,17814728842⟩,⟨false,17845413415⟩⟩, ⟨⟨true,1678672171⟩,⟨true,1674600122⟩⟩,
        ⟨⟨false,163686111⟩,⟨false,164203164⟩⟩, ⟨⟨true,16511257⟩,⟨true,16446726⟩⟩,
        ⟨⟨false,1686207⟩,⟨false,1694264⟩⟩, ⟨⟨true,176600⟩,⟨true,175511⟩⟩,
        ⟨⟨false,18441⟩,⟨false,18689⟩⟩, ⟨⟨true,2062⟩,⟨true,1905⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2804360631488⟩,⟨false,2804969021858⟩⟩, [
        ⟨⟨false,2795403465070⟩,⟨false,2796018593486⟩⟩,
        ⟨⟨true,205738820868⟩,⟨true,205515268402⟩⟩,
        ⟨⟨false,17850964540⟩,⟨false,17882505532⟩⟩, ⟨⟨true,1673188415⟩,⟨true,1669097250⟩⟩,
        ⟨⟨false,162910132⟩,⟨false,163426232⟩⟩, ⟨⟨true,16425043⟩,⟨true,16360733⟩⟩,
        ⟨⟨false,1676999⟩,⟨false,1685062⟩⟩, ⟨⟨true,175646⟩,⟨true,174514⟩⟩,
        ⟨⟨false,18319⟩,⟨false,18616⟩⟩, ⟨⟨true,2083⟩,⟨true,1878⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2804360631488⟩,⟨false,2804969021858⟩⟩,
        ⟨⟨true,206576485779⟩,⟨true,206352851018⟩⟩,
        ⟨⟨false,17932722256⟩,⟨false,17964336898⟩⟩, ⟨⟨true,1681413778⟩,⟨true,1677308603⟩⟩,
        ⟨⟨false,163751890⟩,⟨false,164270116⟩⟩, ⟨⟨true,16512972⟩,⟨true,16448364⟩⟩,
        ⟨⟨false,1686230⟩,⟨false,1694335⟩⟩, ⟨⟨true,176632⟩,⟨true,175495⟩⟩,
        ⟨⟨false,18425⟩,⟨false,18721⟩⟩, ⟨⟨true,2094⟩,⟨true,1889⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3024010330504⟩,⟨false,3024639936198⟩⟩, [
        ⟨⟨false,3015027037540⟩,⟨false,3015663498616⟩⟩,
        ⟨⟨true,202916841798⟩,⟨true,202679418199⟩⟩,
        ⟨⟨false,17902897800⟩,⟨false,17934831408⟩⟩, ⟨⟨true,1672096985⟩,⟨true,1667993183⟩⟩,
        ⟨⟨false,162934762⟩,⟨false,163451309⟩⟩, ⟨⟨true,16424479⟩,⟨true,16360114⟩⟩,
        ⟨⟨false,1676994⟩,⟨false,1685105⟩⟩, ⟨⟨true,175662⟩,⟨true,174482⟩⟩,
        ⟨⟨false,18303⟩,⟨false,18648⟩⟩, ⟨⟨true,2099⟩,⟨true,1846⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3024010330504⟩,⟨false,3024639936198⟩⟩,
        ⟨⟨true,203753956119⟩,⟨true,203516453516⟩⟩,
        ⟨⟨false,17984667911⟩,⟨false,18016675235⟩⟩, ⟨⟨true,1680322056⟩,⟨true,1676204239⟩⟩,
        ⟨⟨false,163776527⟩,⟨false,164295199⟩⟩, ⟨⟨true,16512408⟩,⟨true,16447745⟩⟩,
        ⟨⟨false,1686225⟩,⟨false,1694378⟩⟩, ⟨⟨true,176648⟩,⟨true,175463⟩⟩,
        ⟨⟨false,18409⟩,⟨false,18753⟩⟩, ⟨⟨true,2110⟩,⟨true,1857⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3159164393612⟩,⟨false,3159818037680⟩⟩, [
        ⟨⟨false,3150054567566⟩,⟨false,3150715373994⟩⟩,
        ⟨⟨true,197194400413⟩,⟨true,196948090444⟩⟩,
        ⟨⟨false,18155183045⟩,⟨false,18187791586⟩⟩, ⟨⟨true,1660565131⟩,⟨true,1656414559⟩⟩,
        ⟨⟨false,163479001⟩,⟨false,163998707⟩⟩, ⟨⟨true,16398092⟩,⟨true,16333493⟩⟩,
        ⟨⟨false,1678283⟩,⟨false,1686450⟩⟩, ⟨⟨true,175620⟩,⟨true,174392⟩⟩,
        ⟨⟨false,18287⟩,⟨false,18680⟩⟩, ⟨⟨true,2115⟩,⟨true,1814⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3159164393612⟩,⟨false,3159818037680⟩⟩,
        ⟨⟨true,198025729728⟩,⟨true,197779348914⟩⟩,
        ⟨⟨false,18237226308⟩,⟨false,18269908411⟩⟩, ⟨⟨true,1668776959⟩,⟨true,1664612336⟩⟩,
        ⟨⟨false,164321422⟩,⟨false,164843258⟩⟩, ⟨⟨true,16485987⟩,⟨true,16421091⟩⟩,
        ⟨⟨false,1687517⟩,⟨false,1695724⟩⟩, ⟨⟨true,176606⟩,⟨true,175373⟩⟩,
        ⟨⟨false,18393⟩,⟨false,18785⟩⟩, ⟨⟨true,2126⟩,⟨true,1825⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3239893986706⟩,⟨false,3240568660301⟩⟩, [
        ⟨⟨false,3230571390940⟩,⟨false,3231253524881⟩⟩,
        ⟨⟨true,191390162673⟩,⟨true,191138035335⟩⟩,
        ⟨⟨false,18579456018⟩,⟨false,18612818185⟩⟩, ⟨⟨true,1629123960⟩,⟨true,1624896239⟩⟩,
        ⟨⟨false,165839670⟩,⟨false,166367224⟩⟩, ⟨⟨true,16218641⟩,⟨true,16153236⟩⟩,
        ⟨⟨false,1692070⟩,⟨false,1700348⟩⟩, ⟨⟨true,174570⟩,⟨true,173289⟩⟩,
        ⟨⟨false,18347⟩,⟨false,18788⟩⟩, ⟨⟨true,2130⟩,⟨true,1781⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3239893986706⟩,⟨false,3240568660301⟩⟩,
        ⟨⟨true,192205725265⟩,⟨true,191953535801⟩⟩,
        ⟨⟨false,18662683306⟩,⟨false,18696119037⟩⟩, ⟨⟨true,1637245756⟩,⟨true,1633003923⟩⟩,
        ⟨⟨false,166689016⟩,⟨false,167218713⟩⟩, ⟨⟨true,16305998⟩,⟨true,16240291⟩⟩,
        ⟨⟨false,1701347⟩,⟨false,1709663⟩⟩, ⟨⟨true,175552⟩,⟨true,174265⟩⟩,
        ⟨⟨false,18453⟩,⟨false,18894⟩⟩, ⟨⟨true,2141⟩,⟨true,1792⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3286704298653⟩,⟨false,3287395098052⟩⟩, [
        ⟨⟨false,3277137000192⟩,⟨false,3277835473683⟩⟩,
        ⟨⟨true,186642091052⟩,⟨true,186386114924⟩⟩,
        ⟨⟨false,19066991343⟩,⟨false,19101033452⟩⟩, ⟨⟨true,1578709270⟩,⟨true,1574384645⟩⟩,
        ⟨⟨false,171089260⟩,⟨false,171629514⟩⟩, ⟨⟨true,15668336⟩,⟨true,15601230⟩⟩,
        ⟨⟨false,1750126⟩,⟨false,1758648⟩⟩, ⟨⟨true,168427⟩,⟨true,167073⟩⟩,
        ⟨⟨false,18983⟩,⟨false,19475⟩⟩, ⟨⟨true,2083⟩,⟨true,1686⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3286704298653⟩,⟨false,3287395098052⟩⟩,
        ⟨⟨true,187432350060⟩,⟨true,187176317809⟩⟩,
        ⟨⟨false,19152853563⟩,⟨false,19186969884⟩⟩, ⟨⟨true,1586554804⟩,⟨true,1582215888⟩⟩,
        ⟨⟨false,171967759⟩,⟨false,172510193⟩⟩, ⟨⟨true,15752597⟩,⟨true,15685182⟩⟩,
        ⟨⟨false,1759734⟩,⟨false,1768294⟩⟩, ⟨⟨true,169371⟩,⟨true,168014⟩⟩,
        ⟨⟨false,19094⟩,⟨false,19583⟩⟩, ⟨⟨true,2094⟩,⟨true,1696⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3043135842737⟩,⟨false,3044420788595⟩⟩, [
        ⟨⟨false,3026004368484⟩,⟨false,3027297252040⟩⟩,
        ⟨⟨true,320726517084⟩,⟨true,320367597844⟩⟩,
        ⟨⟨false,34124478360⟩,⟨false,34187854690⟩⟩, ⟨⟨true,3665838732⟩,⟨true,3656193388⟩⟩,
        ⟨⟨false,393942128⟩,⟨false,395306464⟩⟩, ⟨⟨true,42858644⟩,⟨true,42673703⟩⟩,
        ⟨⟨false,4646109⟩,⟨false,4670529⟩⟩, ⟨⟨true,511449⟩,⟨true,508259⟩⟩,
        ⟨⟨false,55837⟩,⟨false,56275⟩⟩, ⟨⟨true,6234⟩,⟨true,6144⟩⟩,
        ⟨⟨false,659⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3043135842737⟩,⟨false,3044420788595⟩⟩,
        ⟨⟨true,322562672975⟩,⟨true,322203168965⟩⟩,
        ⟨⟨false,34322260837⟩,⟨false,34385863100⟩⟩, ⟨⟨true,3687307168⟩,⟨true,3677618802⟩⟩,
        ⟨⟨false,396274904⟩,⟨false,397646046⟩⟩, ⟨⟨true,43114843⟩,⟨true,42928909⟩⟩,
        ⟨⟨false,4674156⟩,⟨false,4698714⟩⟩, ⟨⟨true,514561⟩,⟨true,511351⟩⟩,
        ⟨⟨false,56178⟩,⟨false,56623⟩⟩, ⟨⟨true,6271⟩,⟨true,6182⟩⟩,
        ⟨⟨false,661⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4648495787855⟩,⟨false,4650344437816⟩⟩, [
        ⟨⟨false,4626575676081⟩,⟨false,4628436162663⟩⟩,
        ⟨⟨true,443782750524⟩,⟨true,443261969705⟩⟩,
        ⟨⟨false,43671673036⟩,⟨false,43757559187⟩⟩, ⟨⟨true,4418349200⟩,⟨true,4406097109⟩⟩,
        ⟨⟨false,453451501⟩,⟨false,455093919⟩⟩, ⟨⟨true,47654196⟩,⟨true,47440868⟩⟩,
        ⟨⟨false,5031283⟩,⟨false,5058552⟩⟩, ⟨⟨true,543110⟩,⟨true,539611⟩⟩,
        ⟨⟨false,58390⟩,⟨false,58894⟩⟩, ⟨⟨true,6473⟩,⟨true,6333⟩⟩,
        ⟨⟨false,655⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4648495787855⟩,⟨false,4650344437816⟩⟩,
        ⟨⟨true,445995166942⟩,⟨true,445473683457⟩⟩,
        ⟨⟨false,43899305495⟩,⟨false,43985462708⟩⟩, ⟨⟨true,4442215578⟩,⟨true,4429913813⟩⟩,
        ⟨⟨false,455977499⟩,⟨false,457627524⟩⟩, ⟨⟨true,47926217⟩,⟨true,47711809⟩⟩,
        ⟨⟨false,5060620⟩,⟨false,5088034⟩⟩, ⟨⟨true,546326⟩,⟨true,542808⟩⟩,
        ⟨⟨false,58740⟩,⟨false,59249⟩⟩, ⟨⟨true,6510⟩,⟨true,6372⟩⟩,
        ⟨⟨false,657⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5467820008786⟩,⟨false,5469898697518⟩⟩, [
        ⟨⟨false,5444947974888⟩,⟨false,5447039875643⟩⟩,
        ⟨⟨true,482659954182⟩,⟨true,482067223486⟩⟩,
        ⟨⟨false,45569501285⟩,⟨false,45662208086⟩⟩, ⟨⟨true,4514223572⟩,⟨true,4501447482⟩⟩,
        ⟨⟨false,458353113⟩,⟨false,460032631⟩⟩, ⟨⟨true,47913590⟩,⟨true,47697708⟩⟩,
        ⟨⟨false,5044942⟩,⟨false,5072412⟩⟩, ⟨⟨true,543882⟩,⟨true,540326⟩⟩,
        ⟨⟨false,58410⟩,⟨false,58962⟩⟩, ⟨⟨true,6505⟩,⟨true,6317⟩⟩,
        ⟨⟨false,639⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5467820008786⟩,⟨false,5469898697518⟩⟩,
        ⟨⟨true,484920221367⟩,⟨true,484326763242⟩⟩,
        ⟨⟨false,45799592331⟩,⟨false,45892576604⟩⟩, ⟨⟨true,4538219412⟩,⟨true,4525393022⟩⟩,
        ⟨⟨false,460885971⟩,⟨false,462573146⟩⟩, ⟨⟨true,48185984⟩,⟨true,47969020⟩⟩,
        ⟨⟨false,5074299⟩,⟨false,5101915⟩⟩, ⟨⟨true,547099⟩,⟨true,543525⟩⟩,
        ⟨⟨false,58760⟩,⟨false,59317⟩⟩, ⟨⟨true,6542⟩,⟨true,6356⟩⟩,
        ⟨⟨false,641⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5872369227004⟩,⟨false,5874533326927⟩⟩, [
        ⟨⟨false,5849418276008⟩,⟨false,5851595801366⟩⟩,
        ⟨⟨true,489884469103⟩,⟨true,489259834816⟩⟩,
        ⟨⟨false,45726414957⟩,⟨false,45820488211⟩⟩, ⟨⟨true,4518032791⟩,⟨true,4505206293⟩⟩,
        ⟨⟨false,458447977⟩,⟨false,460129319⟩⟩, ⟨⟨true,47916149⟩,⟨true,47700168⟩⟩,
        ⟨⟨false,5044989⟩,⟨false,5072507⟩⟩, ⟨⟨true,543914⟩,⟨true,540310⟩⟩,
        ⟨⟨false,58394⟩,⟨false,58994⟩⟩, ⟨⟨true,6537⟩,⟨true,6301⟩⟩,
        ⟨⟨false,623⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5872369227004⟩,⟨false,5874533326927⟩⟩,
        ⟨⟨true,492146630981⟩,⟨true,491521264489⟩⟩,
        ⟨⟨false,45956553708⟩,⟨false,46050904818⟩⟩, ⟨⟨true,4542029889⟩,⟨true,4529153079⟩⟩,
        ⟨⟨false,460980866⟩,⟨false,462669868⟩⟩, ⟨⟨true,48188545⟩,⟨true,47971480⟩⟩,
        ⟨⟨false,5074346⟩,⟨false,5102010⟩⟩, ⟨⟨true,547131⟩,⟨true,543509⟩⟩,
        ⟨⟨false,58744⟩,⟨false,59349⟩⟩, ⟨⟨true,6574⟩,⟨true,6340⟩⟩,
        ⟨⟨false,625⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6065611775234⟩,⟨false,6067817860633⟩⟩, [
        ⟨⟨false,6042639593013⟩,⟨false,6044859223573⟩⟩,
        ⟨⟨true,487557056677⟩,⟨true,486918063532⟩⟩,
        ⟨⟨false,45768576347⟩,⟨false,45863002316⟩⟩, ⟨⟨true,4517153105⟩,⟨true,4504315697⟩⟩,
        ⟨⟨false,458467786⟩,⟨false,460149513⟩⟩, ⟨⟨true,47915701⟩,⟨true,47699667⟩⟩,
        ⟨⟨false,5044981⟩,⟨false,5072547⟩⟩, ⟨⟨true,543931⟩,⟨true,540279⟩⟩,
        ⟨⟨false,58378⟩,⟨false,59026⟩⟩, ⟨⟨true,6554⟩,⟨true,6270⟩⟩,
        ⟨⟨false,607⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6065611775234⟩,⟨false,6067817860633⟩⟩,
        ⟨⟨true,489818774596⟩,⟨true,489179051915⟩⟩,
        ⟨⟨false,45998725098⟩,⟨false,46093428927⟩⟩, ⟨⟨true,4541149969⟩,⟨true,4528262245⟩⟩,
        ⟨⟨false,461000681⟩,⟨false,462690067⟩⟩, ⟨⟨true,48188097⟩,⟨true,47970979⟩⟩,
        ⟨⟨false,5074338⟩,⟨false,5102050⟩⟩, ⟨⟨true,547148⟩,⟨true,543478⟩⟩,
        ⟨⟨false,58728⟩,⟨false,59381⟩⟩, ⟨⟨true,6591⟩,⟨true,6309⟩⟩,
        ⟨⟨false,609⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6154910483150⟩,⟨false,6157145216527⟩⟩, [
        ⟨⟨false,6131855204177⟩,⟨false,6134103720140⟩⟩,
        ⟨⟨true,483790845217⟩,⟨true,483145211917⟩⟩,
        ⟨⟨false,45934182090⟩,⟨false,46029129361⟩⟩, ⟨⟨true,4509587338⟩,⟨true,4496716669⟩⟩,
        ⟨⟨false,458825395⟩,⟨false,460509333⟩⟩, ⟨⟨true,47898303⟩,⟨true,47682099⟩⟩,
        ⟨⟨false,5045827⟩,⟨false,5073449⟩⟩, ⟨⟨true,543909⟩,⟨true,540209⟩⟩,
        ⟨⟨false,58362⟩,⟨false,59058⟩⟩, ⟨⟨true,6570⟩,⟨true,6238⟩⟩,
        ⟨⟨false,591⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6154910483150⟩,⟨false,6157145216527⟩⟩,
        ⟨⟨true,486048767221⟩,⟨true,485402409457⟩⟩,
        ⟨⟨false,46164510352⟩,⟨false,46259735395⟩⟩, ⟨⟨true,4533575461⟩,⟨true,4520654463⟩⟩,
        ⟨⟨false,461358724⟩,⟨false,463050327⟩⟩, ⟨⟨true,48170678⟩,⟨true,47953387⟩⟩,
        ⟨⟨false,5075185⟩,⟨false,5102953⟩⟩, ⟨⟨true,547126⟩,⟨true,543408⟩⟩,
        ⟨⟨false,58712⟩,⟨false,59413⟩⟩, ⟨⟨true,6607⟩,⟨true,6277⟩⟩,
        ⟨⟨false,593⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6194833123973⟩,⟨false,6197084874772⟩⟩, [
        ⟨⟨false,6171670967558⟩,⟨false,6173936668847⟩⟩,
        ⟨⟨true,480898549651⟩,⟨true,480249739734⟩⟩,
        ⟨⟨false,46147250827⟩,⟨false,46242630066⟩⟩, ⟨⟨true,4493668324⟩,⟨true,4480752269⟩⟩,
        ⟨⟨false,460031178⟩,⟨false,461719496⟩⟩, ⟨⟨true,47805786⟩,⟨true,47589126⟩⟩,
        ⟨⟨false,5052994⟩,⟨false,5080702⟩⟩, ⟨⟨true,543368⟩,⟨true,539618⟩⟩,
        ⟨⟨false,58382⟩,⟨false,59126⟩⟩, ⟨⟨true,6586⟩,⟨true,6206⟩⟩,
        ⟨⟨false,575⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6194833123973⟩,⟨false,6197084874772⟩⟩,
        ⟨⟨true,483148486720⟩,⟨true,482498957307⟩⟩,
        ⟨⟨false,46378183919⟩,⟨false,46473841042⟩⟩, ⟨⟨true,4517610018⟩,⟨true,4504643600⟩⟩,
        ⟨⟨false,462568114⟩,⟨false,464264104⟩⟩, ⟨⟨true,48077881⟩,⟨true,47860129⟩⟩,
        ⟨⟨false,5082375⟩,⟨false,5110229⟩⟩, ⟨⟨true,546583⟩,⟨true,542814⟩⟩,
        ⟨⟨false,58732⟩,⟨false,59481⟩⟩, ⟨⟨true,6623⟩,⟨true,6245⟩⟩,
        ⟨⟨false,577⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6212100443018⟩,⟨false,6214361407997⟩⟩, [
        ⟨⟨false,6188845605195⟩,⟨false,6191120606097⟩⟩,
        ⟨⟨true,479124134045⟩,⟨true,478473591502⟩⟩,
        ⟨⟨false,46331872623⟩,⟨false,46427538832⟩⟩, ⟨⟨true,4474321986⟩,⟨true,4461363360⟩⟩,
        ⟨⟨false,462072975⟩,⟨false,463767018⟩⟩, ⟨⟨true,47588787⟩,⟨true,47371374⟩⟩,
        ⟨⟨false,5076197⟩,⟨false,5104037⟩⟩, ⟨⟨true,540890⟩,⟨true,537081⟩⟩,
        ⟨⟨false,58629⟩,⟨false,59422⟩⟩, ⟨⟨true,6582⟩,⟨true,6154⟩⟩,
        ⟨⟨false,559⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6212100443018⟩,⟨false,6214361407997⟩⟩,
        ⟨⟨true,481364358238⟩,⟨true,480713099890⟩⟩,
        ⟨⟨false,46563830762⟩,⟨false,46659775249⟩⟩, ⟨⟨true,4498154728⟩,⟨true,4485145639⟩⟩,
        ⟨⟨false,464621572⟩,⟨false,466323302⟩⟩, ⟨⟨true,47859624⟩,⟨true,47641114⟩⟩,
        ⟨⟨false,5105713⟩,⟨false,5133702⟩⟩, ⟨⟨true,544090⟩,⟨true,540263⟩⟩,
        ⟨⟨false,58981⟩,⟨false,59778⟩⟩, ⟨⟨true,6619⟩,⟨true,6190⟩⟩,
        ⟨⟨false,561⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,972644901494⟩,⟨true,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,972644901494⟩,⟨true,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z6B0
