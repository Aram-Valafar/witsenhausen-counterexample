import Discharge.CalEarly.P2Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z8B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z8D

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

private def midA : Iv := ⟨⟨false,14570440939232⟩,⟨false,14572521204780⟩⟩
private def halfA : Iv := ⟨⟨false,3793930353813⟩,⟨false,3793978558841⟩⟩
private def midB : Iv := ⟨⟨false,22369716741360⟩,⟨false,22371913539252⟩⟩
private def halfB : Iv := ⟨⟨false,4005345448310⟩,⟨false,4005413775637⟩⟩
private def midDiff : Iv := ⟨⟨true,7799392334474⟩,⟨true,7799275802126⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884314094962⟩,⟨true,3884254683527⟩⟩,
    ⟨⟨false,129380512147⟩,⟨false,129380948082⟩⟩, ⟨⟨false,812978102⟩,⟨false,813076265⟩⟩,
    ⟨⟨true,15776217⟩,⟨true,15775180⟩⟩, ⟨⟨true,769893⟩,⟨true,769824⟩⟩,
    ⟨⟨false,15089⟩,⟨false,15094⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884251419262⟩,⟨false,3884317391786⟩⟩,
    ⟨⟨false,131906167848⟩,⟨false,131907170455⟩⟩, ⟨⟨false,1165706989⟩,⟨false,1165804938⟩⟩,
    ⟨⟨true,13631335⟩,⟨true,13631189⟩⟩, ⟨⟨true,1034491⟩,⟨true,1034391⟩⟩,
    ⟨⟨false,11005⟩,⟨false,11010⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1139481517616⟩,⟨false,1139803245562⟩⟩, [
        ⟨⟨false,1133368666883⟩,⟨false,1133693995528⟩⟩,
        ⟨⟨true,117220105709⟩,⟨true,117117094350⟩⟩,
        ⟨⟨false,12179220587⟩,⟨false,12197693174⟩⟩, ⟨⟨true,1277154974⟩,⟨true,1274353295⟩⟩,
        ⟨⟨false,134133188⟩,⟨false,134525552⟩⟩, ⟨⟨true,14251269⟩,⟨true,14198755⟩⟩,
        ⟨⟨false,1511160⟩,⟨false,1518012⟩⟩, ⟨⟨true,162547⟩,⟨true,161645⟩⟩,
        ⟨⟨false,17361⟩,⟨false,17505⟩⟩, ⟨⟨true,1913⟩,⟨true,1855⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1139481517616⟩,⟨false,1139803245562⟩⟩,
        ⟨⟨true,117859795080⟩,⟨true,117756721608⟩⟩,
        ⟨⟨false,12246547123⟩,⟨false,12265075292⟩⟩, ⟨⟨true,1284293464⟩,⟨true,1281480405⟩⟩,
        ⟨⟨false,134891752⟩,⟨false,135285940⟩⟩, ⟨⟨true,14332684⟩,⟨true,14279905⟩⟩,
        ⟨⟨false,1519880⟩,⟨false,1526777⟩⟩, ⟨⟨true,163495⟩,⟨true,162585⟩⟩,
        ⟨⟨false,17464⟩,⟨false,17607⟩⟩, ⟨⟨true,1922⟩,⟨true,1866⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1928879773810⟩,⟨false,1929374085044⟩⟩, [
        ⟨⟨false,1920545121679⟩,⟨false,1921045116041⟩⟩,
        ⟨⟨true,175976864067⟩,⟨true,175812236896⟩⟩,
        ⟨⟨false,16609851943⟩,⟨false,16637001540⟩⟩, ⟨⟨true,1616521386⟩,⟨true,1612722686⟩⟩,
        ⟨⟨false,160258362⟩,⟨false,160755612⟩⟩, ⟨⟨true,16299413⟩,⟨true,16236349⟩⟩,
        ⟨⟨false,1671548⟩,⟨false,1679457⟩⟩, ⟨⟨true,175397⟩,⟨true,174364⟩⟩,
        ⟨⟨false,18356⟩,⟨false,18556⟩⟩, ⟨⟨true,2020⟩,⟨true,1912⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1928879773810⟩,⟨false,1929374085044⟩⟩,
        ⟨⟨true,176786248529⟩,⟨true,176621547996⟩⟩,
        ⟨⟨false,16690279925⟩,⟨false,16717500071⟩⟩, ⟨⟨true,1624684077⟩,⟨true,1620871663⟩⟩,
        ⟨⟨false,161097370⟩,⟨false,161596727⟩⟩, ⟨⟨true,16387243⟩,⟨true,16323887⟩⟩,
        ⟨⟨false,1680780⟩,⟨false,1688735⟩⟩, ⟨⟨true,176385⟩,⟨true,175345⟩⟩,
        ⟨⟨false,18463⟩,⟨false,18662⟩⟩, ⟨⟨true,2030⟩,⟨true,1924⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2459751088285⟩,⟨false,2460327946115⟩⟩, [
        ⟨⟨false,2450845073068⟩,⟨false,2451428512424⟩⟩,
        ⟨⟨true,200193480053⟩,⟨true,199992003244⟩⟩,
        ⟨⟨false,17749240716⟩,⟨false,17779889127⟩⟩, ⟨⟨true,1672055533⟩,⟨true,1667992361⟩⟩,
        ⟨⟨false,163006892⟩,⟨false,163522493⟩⟩, ⟨⟨true,16440220⟩,⟨true,16375907⟩⟩,
        ⟨⟨false,1678743⟩,⟨false,1686764⟩⟩, ⟨⟨true,175804⟩,⟨true,174719⟩⟩,
        ⟨⟨false,18354⟩,⟨false,18604⟩⟩, ⟨⟨true,2052⟩,⟨true,1896⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2459751088285⟩,⟨false,2460327946115⟩⟩,
        ⟨⟨true,201030585998⟩,⟨true,200829029756⟩⟩,
        ⟨⟨false,17831046979⟩,⟨false,17861768888⟩⟩, ⟨⟨true,1680288511⟩,⟨true,1676211327⟩⟩,
        ⟨⟨false,163849518⟩,⟨false,164367249⟩⟩, ⟨⟨true,16528243⟩,⟨true,16463636⟩⟩,
        ⟨⟨false,1687983⟩,⟨false,1696055⟩⟩, ⟨⟨true,176792⟩,⟨true,175701⟩⟩,
        ⟨⟨false,18462⟩,⟨false,18710⟩⟩, ⟨⟨true,2062⟩,⟨true,1908⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2806317553492⟩,⟨false,2806926622779⟩⟩, [
        ⟨⟨false,2797352219240⟩,⟨false,2797968034327⟩⟩,
        ⟨⟨true,205911138620⟩,⟨true,205687339778⟩⟩,
        ⟨⟨false,17867232797⟩,⟨false,17898811519⟩⟩, ⟨⟨true,1674797142⟩,⟨true,1670700831⟩⟩,
        ⟨⟨false,163072675⟩,⟨false,163589446⟩⟩, ⟨⟨true,16441935⟩,⟨true,16377545⟩⟩,
        ⟨⟨false,1678766⟩,⟨false,1686835⟩⟩, ⟨⟨true,175836⟩,⟨true,174703⟩⟩,
        ⟨⟨false,18338⟩,⟨false,18636⟩⟩, ⟨⟨true,2084⟩,⟨true,1880⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2806317553492⟩,⟨false,2806926622779⟩⟩,
        ⟨⟨true,206749608764⟩,⟨true,206525727529⟩⟩,
        ⟨⟨false,17949072122⟩,⟨false,17980724593⟩⟩, ⟨⟨true,1683030963⟩,⟨true,1678920630⟩⟩,
        ⟨⟨false,163915321⟩,⟨false,164434222⟩⟩, ⟨⟨true,16529958⟩,⟨true,16465275⟩⟩,
        ⟨⟨false,1688006⟩,⟨false,1696126⟩⟩, ⟨⟨true,176824⟩,⟨true,175685⟩⟩,
        ⟨⟨false,18446⟩,⟨false,18742⟩⟩, ⟨⟨true,2094⟩,⟨true,1892⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3025938466056⟩,⟨false,3026568766899⟩⟩, [
        ⟨⟨false,3016947010950⟩,⟨false,3017584174979⟩⟩,
        ⟨⟨true,203089719099⟩,⟨true,202852045768⟩⟩,
        ⟨⟨false,17919154618⟩,⟨false,17951125982⟩⟩, ⟨⟨true,1673705967⟩,⟨true,1669597019⟩⟩,
        ⟨⟨false,163097300⟩,⟨false,163614517⟩⟩, ⟨⟨true,16441371⟩,⟨true,16376926⟩⟩,
        ⟨⟨false,1678761⟩,⟨false,1686878⟩⟩, ⟨⟨true,175852⟩,⟨true,174671⟩⟩,
        ⟨⟨false,18322⟩,⟨false,18668⟩⟩, ⟨⟨true,2100⟩,⟨true,1848⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3025938466056⟩,⟨false,3026568766899⟩⟩,
        ⟨⟨true,203927638785⟩,⟨true,203689886349⟩⟩,
        ⟨⟨false,18001006340⟩,⟨false,18033051509⟩⟩, ⟨⟨true,1681939494⟩,⟨true,1677816520⟩⟩,
        ⟨⟨false,163939952⟩,⟨false,164459301⟩⟩, ⟨⟨true,16529394⟩,⟨true,16464656⟩⟩,
        ⟨⟨false,1688001⟩,⟨false,1696169⟩⟩, ⟨⟨true,176840⟩,⟨true,175653⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18774⟩⟩, ⟨⟨true,2110⟩,⟨true,1860⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3161036252614⟩,⟨false,3161690594424⟩⟩, [
        ⟨⟨false,3151918319280⟩,⟨false,3152579831244⟩⟩,
        ⟨⟨true,197369716420⟩,⟨true,197123157614⟩⟩,
        ⟨⟨false,18171330244⟩,⟨false,18203976498⟩⟩, ⟨⟨true,1662179193⟩,⟨true,1658023483⟩⟩,
        ⟨⟨false,163641295⟩,⟨false,164161671⟩⟩, ⟨⟨true,16414996⟩,⟨true,16350317⟩⟩,
        ⟨⟨false,1680050⟩,⟨false,1688222⟩⟩, ⟨⟨true,175810⟩,⟨true,174581⟩⟩,
        ⟨⟨false,18306⟩,⟨false,18700⟩⟩, ⟨⟨true,2116⟩,⟨true,1816⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3161036252614⟩,⟨false,3161690594424⟩⟩,
        ⟨⟨true,198201853644⟩,⟨true,197955223894⟩⟩,
        ⟨⟨false,18253454996⟩,⟨false,18286174902⟩⟩, ⟨⟨true,1670399483⟩,⟨true,1666229714⟩⟩,
        ⟨⟨false,164484606⟩,⟨false,165007117⟩⟩, ⟨⟨true,16502983⟩,⟨true,16438012⟩⟩,
        ⟨⟨false,1689291⟩,⟨false,1697515⟩⟩, ⟨⟨true,176798⟩,⟨true,175563⟩⟩,
        ⟨⟨false,18414⟩,⟨false,18806⟩⟩, ⟨⟨true,2126⟩,⟨true,1828⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3241708965228⟩,⟨false,3242384329805⟩⟩, [
        ⟨⟨false,3232378411192⟩,⟨false,3233061243811⟩⟩,
        ⟨⟨true,191569558232⟩,⟨true,191317184734⟩⟩,
        ⟨⟨false,18595305834⟩,⟨false,18628705423⟩⟩, ⟨⟨true,1630759983⟩,⟨true,1626527153⟩⟩,
        ⟨⟨false,166000319⟩,⟨false,166528541⟩⟩, ⟨⟨true,16235670⟩,⟨true,16170182⟩⟩,
        ⟨⟨false,1693829⟩,⟨false,1702110⟩⟩, ⟨⟨true,174762⟩,⟨true,173478⟩⟩,
        ⟨⟨false,18366⟩,⟨false,18808⟩⟩, ⟨⟨true,2131⟩,⟨true,1783⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3241708965228⟩,⟨false,3242384329805⟩⟩,
        ⟨⟨true,192385939734⟩,⟨true,192133504010⟩⟩,
        ⟨⟨false,18678613788⟩,⟨false,18712087034⟩⟩, ⟨⟨true,1638890304⟩,⟨true,1634643352⟩⟩,
        ⟨⟨false,166850551⟩,⟨false,167380923⟩⟩, ⟨⟨true,16323117⟩,⟨true,16257338⟩⟩,
        ⟨⟨false,1703110⟩,⟨false,1711444⟩⟩, ⟨⟨true,175744⟩,⟨true,174456⟩⟩,
        ⟨⟨false,18474⟩,⟨false,18915⟩⟩, ⟨⟨true,2141⟩,⟨true,1795⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3288472671416⟩,⟨false,3289164150699⟩⟩, [
        ⟨⟨false,3278897654607⟩,⟨false,3279596815555⟩⟩,
        ⟨⟨true,186826179081⟩,⟨true,186569959907⟩⟩,
        ⟨⟨false,19082362955⟩,⟨false,19116442000⟩⟩, ⟨⟨true,1580394361⟩,⟨true,1576064690⟩⟩,
        ⟨⟨false,171244841⟩,⟨false,171785752⟩⟩, ⟨⟨true,15685893⟩,⟨true,15618703⟩⟩,
        ⟨⟨false,1751830⟩,⟨false,1760355⟩⟩, ⟨⟨true,168624⟩,⟨true,167268⟩⟩,
        ⟨⟨false,19001⟩,⟨false,19495⟩⟩, ⟨⟨true,2084⟩,⟨true,1688⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3288472671416⟩,⟨false,3289164150699⟩⟩,
        ⟨⟨true,187617281615⟩,⟨true,187361006217⟩⟩,
        ⟨⟨false,19168303298⟩,⟨false,19202456642⟩⟩, ⟨⟨true,1588248686⟩,⟨true,1583904710⟩⟩,
        ⟨⟨false,172124199⟩,⟨false,172667300⟩⟩, ⟨⟨true,15770248⟩,⟨true,15702761⟩⟩,
        ⟨⟨false,1761440⟩,⟨false,1770016⟩⟩, ⟨⟨true,169570⟩,⟨true,168210⟩⟩,
        ⟨⟨false,19115⟩,⟨false,19604⟩⟩, ⟨⟨true,2094⟩,⟨true,1699⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3046728061028⟩,⟨false,3048014954753⟩⟩, [
        ⟨⟨false,3029575211141⟩,⟨false,3030869965374⟩⟩,
        ⟨⟨true,321115915951⟩,⟨true,320757288311⟩⟩,
        ⟨⟨false,34167215729⟩,⟨false,34230513281⟩⟩, ⟨⟨true,3670535025⟩,⟨true,3660902753⟩⟩,
        ⟨⟨false,394463439⟩,⟨false,395825930⟩⟩, ⟨⟨true,42916364⟩,⟨true,42731660⟩⟩,
        ⟨⟨false,4652581⟩,⟨false,4676970⟩⟩, ⟨⟨true,512169⟩,⟨true,508982⟩⟩,
        ⟨⟨false,55919⟩,⟨false,56355⟩⟩, ⟨⟨true,6243⟩,⟨true,6154⟩⟩,
        ⟨⟨false,660⟩,⟨false,713⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3046728061028⟩,⟨false,3048014954753⟩⟩,
        ⟨⟨true,322954433361⟩,⟨true,322595215251⟩⟩,
        ⟨⟨false,34365259028⟩,⟨false,34428782877⟩⟩, ⟨⟨true,3692032484⟩,⟨true,3682357163⟩⟩,
        ⟨⟨false,396799454⟩,⟨false,398168745⟩⟩, ⟨⟨true,43172920⟩,⟨true,42987233⟩⟩,
        ⟨⟨false,4680664⟩,⟨false,4705198⟩⟩, ⟨⟨true,515289⟩,⟨true,512081⟩⟩,
        ⟨⟨false,56261⟩,⟨false,56703⟩⟩, ⟨⟨true,6281⟩,⟨true,6190⟩⟩,
        ⟨⟨false,662⟩,⟨false,719⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4653459681694⟩,⟨false,4655311001250⟩⟩, [
        ⟨⟨false,4631513733671⟩,⟨false,4633376783042⟩⟩,
        ⟨⟨true,444282077897⟩,⟨true,443761832154⟩⟩,
        ⟨⟨false,43723366055⟩,⟨false,43809133599⟩⟩, ⟨⟨true,4423774912⟩,⟨true,4411540496⟩⟩,
        ⟨⟨false,454033442⟩,⟨false,455673547⟩⟩, ⟨⟨true,47716915⟩,⟨true,47503869⟩⟩,
        ⟨⟨false,5038178⟩,⟨false,5065409⟩⟩, ⟨⟨true,543865⟩,⟨true,540367⟩⟩,
        ⟨⟨false,58476⟩,⟨false,58977⟩⟩, ⟨⟨true,6482⟩,⟨true,6343⟩⟩,
        ⟨⟨false,656⟩,⟨false,758⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4653459681694⟩,⟨false,4655311001250⟩⟩,
        ⟨⟨true,446497223076⟩,⟨true,445976267463⟩⟩,
        ⟨⟨false,43951289553⟩,⟨false,44037328586⟩⟩, ⟨⟨true,4447672827⟩,⟨true,4435388714⟩⟩,
        ⟨⟨false,456562889⟩,⟨false,458210594⟩⟩, ⟨⟨true,47989311⟩,⟨true,47775195⟩⟩,
        ⟨⟨false,5067555⟩,⟨false,5094937⟩⟩, ⟨⟨true,547091⟩,⟨true,543574⟩⟩,
        ⟨⟨false,58825⟩,⟨false,59335⟩⟩, ⟨⟨true,6521⟩,⟨true,6380⟩⟩,
        ⟨⟨false,658⟩,⟨false,764⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5473213303715⟩,⟨false,5475294911720⟩⟩, [
        ⟨⟨false,5450314844405⟩,⟨false,5452409548073⟩⟩,
        ⟨⟨true,483181548195⟩,⟨true,482589512536⟩⟩,
        ⟨⟨false,45622388855⟩,⟨false,45714961932⟩⟩, ⟨⟨true,4519712896⟩,⟨true,4506955558⟩⟩,
        ⟨⟨false,458938609⟩,⟨false,460615743⟩⟩, ⟨⟨true,47976500⟩,⟨true,47760906⟩⟩,
        ⟨⟨false,5051847⟩,⟨false,5079280⟩⟩, ⟨⟨true,544638⟩,⟨true,541082⟩⟩,
        ⟨⟨false,58496⟩,⟨false,59045⟩⟩, ⟨⟨true,6514⟩,⟨true,6327⟩⟩,
        ⟨⟨false,640⟩,⟨false,790⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5473213303715⟩,⟨false,5475294911720⟩⟩,
        ⟨⟨true,485444576385⟩,⟨true,484851805811⟩⟩,
        ⟨⟨false,45852772697⟩,⟨false,45945623685⟩⟩, ⟨⟨true,4543740370⟩,⟨true,4530932715⟩⟩,
        ⟨⟨false,461474924⟩,⟨false,463159703⟩⟩, ⟨⟨true,48249271⟩,⟨true,48032605⟩⟩,
        ⟨⟨false,5081246⟩,⟨false,5108830⟩⟩, ⟨⟨true,547864⟩,⟨true,544291⟩⟩,
        ⟨⟨false,58845⟩,⟨false,59403⟩⟩, ⟨⟨true,6553⟩,⟨true,6364⟩⟩,
        ⟨⟨false,642⟩,⟨false,796⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5877839146813⟩,⟨false,5880006249266⟩⟩, [
        ⟨⟨false,5854861743977⟩,⟨false,5857042153654⟩⟩,
        ⟨⟨true,490408053047⟩,⟨true,489784207025⟩⟩,
        ⟨⟨false,45779358807⟩,⟨false,45873295159⟩⟩, ⟨⟨true,4523523580⟩,⟨true,4510715937⟩⟩,
        ⟨⟨false,459033516⟩,⟨false,460712473⟩⟩, ⟨⟨true,47979061⟩,⟨true,47763366⟩⟩,
        ⟨⟨false,5051894⟩,⟨false,5079375⟩⟩, ⟨⟨true,544670⟩,⟨true,541066⟩⟩,
        ⟨⟨false,58480⟩,⟨false,59077⟩⟩, ⟨⟨true,6546⟩,⟨true,6311⟩⟩,
        ⟨⟨false,624⟩,⟨false,822⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5877839146813⟩,⟨false,5880006249266⟩⟩,
        ⟨⟨true,492672976696⟩,⟨true,492048390970⟩⟩,
        ⟨⟨false,46009790375⟩,⟨false,46104005024⟩⟩, ⟨⟨true,4547552314⟩,⟨true,4534694341⟩⟩,
        ⟨⟨false,461569865⟩,⟨false,463256468⟩⟩, ⟨⟨true,48251833⟩,⟨true,48035067⟩⟩,
        ⟨⟨false,5081293⟩,⟨false,5108925⟩⟩, ⟨⟨true,547896⟩,⟨true,544275⟩⟩,
        ⟨⟨false,58829⟩,⟨false,59435⟩⟩, ⟨⟨true,6585⟩,⟨true,6348⟩⟩,
        ⟨⟨false,626⟩,⟨false,828⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6071052783954⟩,⟨false,6073261898609⟩⟩, [
        ⟨⟨false,6048054154977⟩,⟨false,6050276695965⟩⟩,
        ⟨⟨true,488081118113⟩,⟨true,487442963737⟩⟩,
        ⟨⟨false,45821511293⟩,⟨false,45915799089⟩⟩, ⟨⟨true,4522644077⟩,⟨true,4509825558⟩⟩,
        ⟨⟨false,459053320⟩,⟨false,460732662⟩⟩, ⟨⟨true,47978613⟩,⟨true,47762865⟩⟩,
        ⟨⟨false,5051886⟩,⟨false,5079415⟩⟩, ⟨⟨true,544687⟩,⟨true,541035⟩⟩,
        ⟨⟨false,58464⟩,⟨false,59109⟩⟩, ⟨⟨true,6563⟩,⟨true,6280⟩⟩,
        ⟨⟨false,608⟩,⟨false,854⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6071052783954⟩,⟨false,6073261898609⟩⟩,
        ⟨⟨true,490345597904⟩,⟨true,489706706491⟩⟩,
        ⟨⟨false,46051952855⟩,⟨false,46146518957⟩⟩, ⟨⟨true,4546672575⟩,⟨true,4533803723⟩⟩,
        ⟨⟨false,461589674⟩,⟨false,463276664⟩⟩, ⟨⟨true,48251385⟩,⟨true,48034566⟩⟩,
        ⟨⟨false,5081285⟩,⟨false,5108965⟩⟩, ⟨⟨true,547913⟩,⟨true,544244⟩⟩,
        ⟨⟨false,58813⟩,⟨false,59467⟩⟩, ⟨⟨true,6602⟩,⟨true,6317⟩⟩,
        ⟨⟨false,610⟩,⟨false,860⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6160307470828⟩,⟨false,6162545235603⟩⟩, [
        ⟨⟨false,6137225785813⟩,⟨false,6139477213276⟩⟩,
        ⟨⟨true,484316737632⟩,⟨true,483671969199⟩⟩,
        ⟨⟨false,45987037797⟩,⟨false,46081844737⟩⟩, ⟨⟨true,4515081857⟩,⟨true,4502230220⟩⟩,
        ⟨⟨false,459410765⟩,⟨false,461092310⟩⟩, ⟨⟨true,47961224⟩,⟨true,47745306⟩⟩,
        ⟨⟨false,5052732⟩,⟨false,5080317⟩⟩, ⟨⟨true,544665⟩,⟨true,540965⟩⟩,
        ⟨⟨false,58448⟩,⟨false,59141⟩⟩, ⟨⟨true,6579⟩,⟨true,6248⟩⟩,
        ⟨⟨false,592⟩,⟨false,886⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6160307470828⟩,⟨false,6162545235603⟩⟩,
        ⟨⟨true,486577423332⟩,⟨true,485931922912⟩⟩,
        ⟨⟨false,46217658790⟩,⟨false,46312743941⟩⟩, ⟨⟨true,4539101618⟩,⟨true,4526199633⟩⟩,
        ⟨⟨false,461947557⟩,⟨false,463636750⟩⟩, ⟨⟨true,48233972⟩,⟨true,48016984⟩⟩,
        ⟨⟨false,5082132⟩,⟨false,5109867⟩⟩, ⟨⟨true,547891⟩,⟨true,544174⟩⟩,
        ⟨⟨false,58797⟩,⟨false,59499⟩⟩, ⟨⟨true,6618⟩,⟨true,6285⟩⟩,
        ⟨⟨false,594⟩,⟨false,892⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6200196550878⟩,⟨false,6202451326486⟩⟩, [
        ⟨⟨false,6177008075097⟩,⟨false,6179276680431⟩⟩,
        ⟨⟨true,481426820750⟩,⟨true,480778888583⟩⟩,
        ⟨⟨false,46199935199⟩,⟨false,46295172277⟩⟩, ⟨⟨true,4499175347⟩,⟨true,4486278523⟩⟩,
        ⟨⟨false,460615623⟩,⟨false,462301528⟩⟩, ⟨⟨true,47868778⟩,⟨true,47652401⟩⟩,
        ⟨⟨false,5059894⟩,⟨false,5087562⟩⟩, ⟨⟨true,544125⟩,⟨true,540374⟩⟩,
        ⟨⟨false,58468⟩,⟨false,59209⟩⟩, ⟨⟨true,6595⟩,⟨true,6216⟩⟩,
        ⟨⟨false,576⟩,⟨false,918⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6200196550878⟩,⟨false,6202451326486⟩⟩,
        ⟨⟨true,483679527837⟩,⟨true,483030868626⟩⟩,
        ⟨⟨false,46431160555⟩,⟨false,46526675956⟩⟩, ⟨⟨true,4523148716⟩,⟨true,4510201513⟩⟩,
        ⟨⟨false,463156022⟩,⟨false,464849581⟩⟩, ⟨⟨true,48141244⟩,⟨true,47923797⟩⟩,
        ⟨⟨false,5089317⟩,⟨false,5117136⟩⟩, ⟨⟨true,547349⟩,⟨true,543580⟩⟩,
        ⟨⟨false,58817⟩,⟨false,59567⟩⟩, ⟨⟨true,6634⟩,⟨true,6253⟩⟩,
        ⟨⟨false,578⟩,⟨false,924⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6217443276065⟩,⟨false,6219707258392⟩⟩, [
        ⟨⟨false,6194162225479⟩,⟨false,6196440122408⟩⟩,
        ⟨⟨true,479654479680⟩,⟨true,479004821130⟩⟩,
        ⟨⟨false,46384345540⟩,⟨false,46479868334⟩⟩, ⟨⟨true,4479850708⟩,⟨true,4466911505⟩⟩,
        ⟨⟨false,462655176⟩,⟨false,464346781⟩⟩, ⟨⟨true,47652010⟩,⟨true,47434885⟩⟩,
        ⟨⟨false,5083072⟩,⟨false,5110875⟩⟩, ⟨⟨true,541651⟩,⟨true,537840⟩⟩,
        ⟨⟨false,58715⟩,⟨false,59505⟩⟩, ⟨⟨true,6591⟩,⟨true,6164⟩⟩,
        ⟨⟨false,560⟩,⟨false,950⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6217443276065⟩,⟨false,6219707258392⟩⟩,
        ⟨⟨true,481897484830⟩,⟨true,481247102901⟩⟩,
        ⟨⟨false,46616594815⟩,⟨false,46712396320⟩⟩, ⟨⟨true,4503715243⟩,⟨true,4490725558⟩⟩,
        ⟨⟨false,465207224⟩,⟨false,466906501⟩⟩, ⟨⟨true,47923224⟩,⟨true,47705024⟩⟩,
        ⟨⟨false,5112628⟩,⟨false,5140584⟩⟩, ⟨⟨true,544860⟩,⟨true,541031⟩⟩,
        ⟨⟨false,59065⟩,⟨false,59864⟩⟩, ⟨⟨true,6630⟩,⟨true,6198⟩⟩,
        ⟨⟨false,562⟩,⟨false,956⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,930355992734⟩,⟨true,919783765544⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,930355992734⟩,⟨true,919783765544⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z8B0
