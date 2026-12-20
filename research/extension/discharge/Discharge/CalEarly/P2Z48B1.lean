import Discharge.CalEarly.P2Z48D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z48B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z48D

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

private def midA : Iv := ⟨⟨false,14738661582196⟩,⟨false,14740739751734⟩⟩
private def halfA : Iv := ⟨⟨false,3797768183863⟩,⟨false,3797815890565⟩⟩
private def midB : Iv := ⟨⟨false,22547257285387⟩,⟨false,22549451097601⟩⟩
private def halfB : Iv := ⟨⟨false,4010827519323⟩,⟨false,4010895455307⟩⟩
private def midDiff : Iv := ⟨⟨true,7808711345868⟩,⟨true,7808595703188⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889142269674⟩,⟨true,3889082470048⟩⟩,
    ⟨⟨false,129414288456⟩,⟨false,129414712944⟩⟩, ⟨⟨false,820920178⟩,⟨false,821018132⟩⟩,
    ⟨⟨true,15693461⟩,⟨true,15692441⟩⟩, ⟨⟨true,775035⟩,⟨true,774967⟩⟩,
    ⟨⟨false,14950⟩,⟨false,14955⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889082226183⟩,⟨false,3889142546016⟩⟩,
    ⟨⟨false,131985702420⟩,⟨false,131986692519⟩⟩, ⟨⟨false,1173614233⟩,⟨false,1173711987⟩⟩,
    ⟨⟨true,13620728⟩,⟨true,13620599⟩⟩, ⟨⟨true,1041970⟩,⟨true,1041872⟩⟩,
    ⟨⟨false,10943⟩,⟨false,10947⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1162390965372⟩,⟨false,1162720719750⟩⟩, [
        ⟨⟨false,1156144400936⟩,⟨false,1156477851376⟩⟩,
        ⟨⟨true,119680605853⟩,⟨true,119574809393⟩⟩,
        ⟨⟨false,12445501018⟩,⟨false,12464489087⟩⟩, ⟨⟨true,1306201676⟩,⟨true,1303319840⟩⟩,
        ⟨⟨false,137296799⟩,⟨false,137700643⟩⟩, ⟨⟨true,14599703⟩,⟨true,14545616⟩⟩,
        ⟨⟨false,1549334⟩,⟨false,1556396⟩⟩, ⟨⟨true,166789⟩,⟨true,165862⟩⟩,
        ⟨⟨false,17827⟩,⟨false,17974⟩⟩, ⟨⟨true,1963⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1162390965372⟩,⟨false,1162720719750⟩⟩,
        ⟨⟨true,120334843101⟩,⟨true,120228982469⟩⟩,
        ⟨⟨false,12514416207⟩,⟨false,12533461490⟩⟩, ⟨⟨true,1313514690⟩,⟨true,1310621134⟩⟩,
        ⟨⟨false,138074531⟩,⟨false,138480259⟩⟩, ⟨⟨true,14683244⟩,⟨true,14628885⟩⟩,
        ⟨⟨false,1558293⟩,⟨false,1565390⟩⟩, ⟨⟨true,167764⟩,⟨true,166826⟩⟩,
        ⟨⟨false,17933⟩,⟨false,18081⟩⟩, ⟨⟨true,1976⟩,⟨true,1920⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1963202594976⟩,⟨false,1963708596414⟩⟩, [
        ⟨⟨false,1954696834921⟩,⟨false,1955208658515⟩⟩,
        ⟨⟨true,179357271019⟩,⟨true,179188500222⟩⟩,
        ⟨⟨false,16950653180⟩,⟨false,16978516081⟩⟩, ⟨⟨true,1651669215⟩,⟨true,1647766871⟩⟩,
        ⟨⟨false,163920356⟩,⟨false,164431634⟩⟩, ⟨⟨true,16689201⟩,⟨true,16624304⟩⟩,
        ⟨⟨false,1713128⟩,⟨false,1721275⟩⟩, ⟨⟨true,179925⟩,⟨true,178865⟩⟩,
        ⟨⟨false,18848⟩,⟨false,19049⟩⟩, ⟨⟨true,2072⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1963202594976⟩,⟨false,1963708596414⟩⟩,
        ⟨⟨true,180184253379⟩,⟨true,180015406812⟩⟩,
        ⟨⟨false,17032919894⟩,⟨false,17060855331⟩⟩, ⟨⟨true,1660027110⟩,⟨true,1656110644⟩⟩,
        ⟨⟨false,164780240⟩,⟨false,165293694⟩⟩, ⟨⟨true,16779303⟩,⟨true,16714101⟩⟩,
        ⟨⟨false,1722609⟩,⟨false,1730793⟩⟩, ⟨⟨true,180941⟩,⟨true,179869⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19158⟩⟩, ⟨⟨true,2085⟩,⟨true,1980⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2498736155099⟩,⟨false,2499326274367⟩⟩, [
        ⟨⟨false,2489651943760⟩,⟨false,2490248798385⟩⟩,
        ⟨⟨true,203831838393⟩,⟨true,203625601722⟩⟩,
        ⟨⟨false,18104161963⟩,⟨false,18135585325⟩⟩, ⟨⟨true,1707984419⟩,⟨true,1703812658⟩⟩,
        ⟨⟨false,166711790⟩,⟨false,167241781⟩⟩, ⟨⟨true,16832421⟩,⟨true,16766254⟩⟩,
        ⟨⟨false,1720457⟩,⟨false,1728719⟩⟩, ⟨⟨true,180339⟩,⟨true,179228⟩⟩,
        ⟨⟨false,18848⟩,⟨false,19097⟩⟩, ⟨⟨true,2104⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2498736155099⟩,⟨false,2499326274367⟩⟩,
        ⟨⟨true,204686931868⟩,⟨true,204480613277⟩⟩,
        ⟨⟨false,18187828492⟩,⟨false,18219327389⟩⟩, ⟨⟨true,1716413801⟩,⟨true,1712227627⟩⟩,
        ⟨⟨false,167575358⟩,⟨false,168107550⟩⟩, ⟨⟨true,16922716⟩,⟨true,16856243⟩⟩,
        ⟨⟨false,1729949⟩,⟨false,1738249⟩⟩, ⟨⟨true,181355⟩,⟨true,180232⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19206⟩⟩, ⟨⟨true,2117⟩,⟨true,1964⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2846369277076⟩,⟨false,2846992299269⟩⟩, [
        ⟨⟨false,2837225107290⟩,⟨false,2837855032164⟩⟩,
        ⟨⟨true,209594624547⟩,⟨true,209365822692⟩⟩,
        ⟨⟨false,18223423478⟩,⟨false,18255789312⟩⟩, ⟨⟨true,1710762736⟩,⟨true,1706557334⟩⟩,
        ⟨⟨false,166778614⟩,⟨false,167309801⟩⟩, ⟨⟨true,16834170⟩,⟨true,16767923⟩⟩,
        ⟨⟨false,1720480⟩,⟨false,1728791⟩⟩, ⟨⟨true,180371⟩,⟨true,179212⟩⟩,
        ⟨⟨false,18832⟩,⟨false,19129⟩⟩, ⟨⟨true,2136⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2846369277076⟩,⟨false,2846992299269⟩⟩,
        ⟨⟨true,210451100467⟩,⟨true,210222213711⟩⟩,
        ⟨⟨false,18307123597⟩,⟨false,18339565218⟩⟩, ⟨⟨true,1719192976⟩,⟨true,1714973151⟩⟩,
        ⟨⟨false,167642202⟩,⟨false,168175591⟩⟩, ⟨⟨true,16924466⟩,⟨true,16857912⟩⟩,
        ⟨⟨false,1729972⟩,⟨false,1738321⟩⟩, ⟨⟨true,181387⟩,⟨true,180216⟩⟩,
        ⟨⟨false,18941⟩,⟨false,19238⟩⟩, ⟨⟨true,2149⟩,⟨true,1948⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3065407269515⟩,⟨false,3066051854221⟩⟩, [
        ⟨⟨false,3056237247220⟩,⟨false,3056888851985⟩⟩,
        ⟨⟨true,206796427943⟩,⟨true,206553690119⟩⟩,
        ⟨⟨false,18274809153⟩,⟨false,18307566724⟩⟩, ⟨⟨true,1709685110⟩,⟨true,1705467136⟩⟩,
        ⟨⟨false,166802885⟩,⟨false,167334513⟩⟩, ⟨⟨true,16833616⟩,⟨true,16767314⟩⟩,
        ⟨⟨false,1720474⟩,⟨false,1728834⟩⟩, ⟨⟨true,180387⟩,⟨true,179180⟩⟩,
        ⟨⟨false,18816⟩,⟨false,19161⟩⟩, ⟨⟨true,2152⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3065407269515⟩,⟨false,3066051854221⟩⟩,
        ⟨⟨true,207652360207⟩,⟨true,207409540744⟩⟩,
        ⟨⟨false,18358521491⟩,⟨false,18391354904⟩⟩, ⟨⟨true,1718115061⟩,⟨true,1713882662⟩⟩,
        ⟨⟨false,167666479⟩,⟨false,168200310⟩⟩, ⟨⟨true,16923912⟩,⟨true,16857303⟩⟩,
        ⟨⟨false,1729966⟩,⟨false,1738364⟩⟩, ⟨⟨true,181403⟩,⟨true,180184⟩⟩,
        ⟨⟨false,18925⟩,⟨false,19270⟩⟩, ⟨⟨true,2165⟩,⟨true,1916⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3199368484322⟩,⟨false,3200037162853⟩⟩, [
        ⟨⟨false,3190073399352⟩,⟨false,3190749404291⟩⟩,
        ⟨⟨true,201132918492⟩,⟨true,200881317940⟩⟩,
        ⟨⟨false,18524157225⟩,⟨false,18557587508⟩⟩, ⟨⟨true,1698301530⟩,⟨true,1694037099⟩⟩,
        ⟨⟨false,167339522⟩,⟨false,167874285⟩⟩, ⟨⟨true,16807625⟩,⟨true,16741089⟩⟩,
        ⟨⟨false,1721742⟩,⟨false,1730159⟩⟩, ⟨⟨true,180345⟩,⟨true,179090⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19193⟩⟩, ⟨⟨true,2168⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3199368484322⟩,⟨false,3200037162853⟩⟩,
        ⟨⟨true,201983140048⟩,⟨true,201731465949⟩⟩,
        ⟨⟨false,18608138900⟩,⟨false,18641644877⟩⟩, ⟨⟨true,1706718439⟩,⟨true,1702439542⟩⟩,
        ⟨⟨false,168203765⟩,⟨false,168740733⟩⟩, ⟨⟨true,16897888⟩,⟨true,16831045⟩⟩,
        ⟨⟨false,1731236⟩,⟨false,1739691⟩⟩, ⟨⟨true,181361⟩,⟨true,180094⟩⟩,
        ⟨⟨false,18909⟩,⟨false,19302⟩⟩, ⟨⟨true,2181⟩,⟨true,1884⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3278895840158⟩,⟨false,3279585404924⟩⟩, [
        ⟨⟨false,3269391445139⟩,⟨false,3270088632037⟩⟩,
        ⟨⟨true,195419181331⟩,⟨true,195161823127⟩⟩,
        ⟨⟨false,18941527007⟩,⟨false,18975703886⟩⟩, ⟨⟨true,1667392309⟩,⟨true,1663051498⟩⟩,
        ⟨⟨false,169658793⟩,⟨false,170201311⟩⟩, ⟨⟨true,16631427⟩,⟨true,16564094⟩⟩,
        ⟨⟨false,1735272⟩,⟨false,1743796⟩⟩, ⟨⟨true,179316⟩,⟨true,178006⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19300⟩⟩, ⟨⟨true,2183⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3278895840158⟩,⟨false,3279585404924⟩⟩,
        ⟨⟨true,196253902784⟩,⟨true,195996479655⟩⟩,
        ⟨⟨false,19026671954⟩,⟨false,19060924531⟩⟩, ⟨⟨true,1675720822⟩,⟨true,1671365475⟩⟩,
        ⟨⟨false,170529832⟩,⟨false,171074570⟩⟩, ⟨⟨true,16721160⟩,⟨true,16653518⟩⟩,
        ⟨⟨false,1744807⟩,⟨false,1753370⟩⟩, ⟨⟨true,180329⟩,⟨true,179008⟩⟩,
        ⟨⟨false,18968⟩,⟨false,19410⟩⟩, ⟨⟨true,2196⟩,⟨true,1851⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3324723934498⟩,⟨false,3325429390731⟩⟩, [
        ⟨⟨false,3314980145495⟩,⟨false,3315693434823⟩⟩,
        ⟨⟨true,190772450700⟩,⟨true,190511311172⟩⟩,
        ⟨⟨false,19418482654⟩,⟨false,19453328454⟩⟩, ⟨⟨true,1618089087⟩,⟨true,1613652882⟩⟩,
        ⟨⟨false,174790896⟩,⟨false,175345909⟩⟩, ⟨⟨true,16093616⟩,⟨true,16024609⟩⟩,
        ⟨⟨false,1791993⟩,⟨false,1800756⟩⟩, ⟨⟨true,173315⟩,⟨true,171935⟩⟩,
        ⟨⟨false,19477⟩,⟨false,19969⟩⟩, ⟨⟨true,2136⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3324723934498⟩,⟨false,3325429390731⟩⟩,
        ⟨⟨true,191582426222⟩,⟨true,191321227820⟩⟩,
        ⟨⟨false,19506203571⟩,⟨false,19541125712⟩⟩, ⟨⟨true,1626147610⟩,⟨true,1621696691⟩⟩,
        ⟨⟨false,175690417⟩,⟨false,176247685⟩⟩, ⟨⟨true,16180325⟩,⟨true,16111003⟩⟩,
        ⟨⟨false,1801851⟩,⟨false,1810655⟩⟩, ⟨⟨true,174294⟩,⟨true,172902⟩⟩,
        ⟨⟨false,19591⟩,⟨false,20085⟩⟩, ⟨⟨true,2149⟩,⟨true,1756⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3120563269552⟩,⟨false,3121890366587⟩⟩, [
        ⟨⟨false,3102988540842⟩,⟨false,3104321905251⟩⟩,
        ⟨⟨true,328956498972⟩,⟨true,328603951773⟩⟩,
        ⟨⟨false,35010918343⟩,⟨false,35072551651⟩⟩, ⟨⟨true,3761493207⟩,⟨true,3752141072⟩⟩,
        ⟨⟨false,404383813⟩,⟨false,405705903⟩⟩, ⟨⟨true,43995176⟩,⟨true,43815873⟩⟩,
        ⟨⟨false,4771653⟩,⟨false,4795351⟩⟩, ⟨⟨true,525220⟩,⟨true,522118⟩⟩,
        ⟨⟨false,57373⟩,⟨false,57800⟩⟩, ⟨⟨true,6405⟩,⟨true,6316⟩⟩,
        ⟨⟨false,678⟩,⟨false,731⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3120563269552⟩,⟨false,3121890366587⟩⟩,
        ⟨⟨true,330840759471⟩,⟨true,330487505000⟩⟩,
        ⟨⟨false,35213923043⟩,⟨false,35275789800⟩⟩, ⟨⟨true,3783533175⟩,⟨true,3774137769⟩⟩,
        ⟨⟨false,406779389⟩,⟨false,408108247⟩⟩, ⟨⟨true,44258295⟩,⟨true,44078012⟩⟩,
        ⟨⟨false,4800464⟩,⟨false,4824299⟩⟩, ⟨⟨true,528418⟩,⟨true,525298⟩⟩,
        ⟨⟨false,57727⟩,⟨false,58156⟩⟩, ⟨⟨true,6443⟩,⟨true,6353⟩⟩,
        ⟨⟨false,682⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4755391868973⟩,⟨false,4757298247573⟩⟩, [
        ⟨⟨false,4732939387930⟩,⟨false,4734855295956⟩⟩,
        ⟨⟨true,454287493440⟩,⟨true,453778329940⟩⟩,
        ⟨⟨false,44737131328⟩,⟨false,44820403106⟩⟩, ⟨⟨true,4528109944⟩,⟨true,4516253488⟩⟩,
        ⟨⟨false,465032156⟩,⟨false,466621695⟩⟩, ⟨⟨true,48881816⟩,⟨true,48675162⟩⟩,
        ⟨⟨false,5164339⟩,⟨false,5190785⟩⟩, ⟨⟨true,557486⟩,⟨true,554086⟩⟩,
        ⟨⟨false,59976⟩,⟨false,60467⟩⟩, ⟨⟨true,6648⟩,⟨true,6507⟩⟩,
        ⟨⟨false,674⟩,⟨false,776⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4755391868973⟩,⟨false,4757298247573⟩⟩,
        ⟨⟨true,456555120589⟩,⟨true,456045100168⟩⟩,
        ⟨⟨false,44970553186⟩,⟨false,45054104720⟩⟩, ⟨⟨true,4552593738⟩,⟨true,4540687358⟩⟩,
        ⟨⟨false,467624698⟩,⟨false,469221794⟩⟩, ⟨⟨true,49161063⟩,⟨true,48953344⟩⟩,
        ⟨⟨false,5194466⟩,⟨false,5221061⟩⟩, ⟨⟨true,560793⟩,⟨true,557374⟩⟩,
        ⟨⟨false,60339⟩,⟨false,60833⟩⟩, ⟨⟨true,6686⟩,⟨true,6545⟩⟩,
        ⟨⟨false,678⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5583911007099⟩,⟨false,5586052799540⟩⟩, [
        ⟨⟨false,5560496109699⟩,⟨false,5562648601590⟩⟩,
        ⟨⟨true,493596905183⟩,⟨true,493019208021⟩⟩,
        ⟨⟨false,46656304430⟩,⟨false,46746067441⟩⟩, ⟨⟨true,4625034798⟩,⟨true,4612678370⟩⟩,
        ⟨⟨false,469989063⟩,⟨false,471614112⟩⟩, ⟨⟨true,49144003⟩,⟨true,48934900⟩⟩,
        ⟨⟨false,5178151⟩,⟨false,5204792⟩⟩, ⟨⟨true,558263⟩,⟨true,554811⟩⟩,
        ⟨⟨false,59996⟩,⟨false,60535⟩⟩, ⟨⟨true,6680⟩,⟨true,6491⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5583911007099⟩,⟨false,5586052799540⟩⟩,
        ⟨⟨true,495912917741⟩,⟨true,495334332846⟩⟩,
        ⟨⟨false,46892212090⟩,⟨false,46982261382⟩⟩, ⟨⟨true,4649649473⟩,⟨true,4637242509⟩⟩,
        ⟨⟨false,472588542⟩,⟨false,474221194⟩⟩, ⟨⟨true,49423628⟩,⟨true,49213455⟩⟩,
        ⟨⟨false,5208300⟩,⟨false,5235090⟩⟩, ⟨⟨true,561572⟩,⟨true,558100⟩⟩,
        ⟨⟨false,60359⟩,⟨false,60901⟩⟩, ⟨⟨true,6718⟩,⟨true,6529⟩⟩,
        ⟨⟨false,662⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5990095986742⟩,⟨false,5992324977052⟩⟩, [
        ⟨⟨false,5966602001243⟩,⟨false,5968841864567⟩⟩,
        ⟨⟨true,500841858140⟩,⟨true,500234234190⟩⟩,
        ⟨⟨false,46813635178⟩,⟨false,46904694119⟩⟩, ⟨⟨true,4628849499⟩,⟨true,4616444989⟩⟩,
        ⟨⟨false,470084058⟩,⟨false,471710861⟩⟩, ⟨⟨true,49146562⟩,⟨true,48937360⟩⟩,
        ⟨⟨false,5178198⟩,⟨false,5204887⟩⟩, ⟨⟨true,558295⟩,⟨true,554795⟩⟩,
        ⟨⟨false,59980⟩,⟨false,60567⟩⟩, ⟨⟨true,6712⟩,⟨true,6475⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5990095986742⟩,⟨false,5992324977052⟩⟩,
        ⟨⟨true,503159768962⟩,⟨true,502551252017⟩⟩,
        ⟨⟨false,47049590593⟩,⟨false,47140936196⟩⟩, ⟨⟨true,4653465440⟩,⟨true,4641010371⟩⟩,
        ⟨⟨false,472683571⟩,⟨false,474317975⟩⟩, ⟨⟨true,49426189⟩,⟨true,49215915⟩⟩,
        ⟨⟨false,5208347⟩,⟨false,5235185⟩⟩, ⟨⟨true,561604⟩,⟨true,558084⟩⟩,
        ⟨⟨false,60343⟩,⟨false,60933⟩⟩, ⟨⟨true,6750⟩,⟨true,6513⟩⟩,
        ⟨⟨false,646⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6182724157625⟩,⟨false,6184995704147⟩⟩, [
        ⟨⟨false,6159208921552⟩,⟨false,6161491448511⟩⟩,
        ⟨⟨true,498514110296⟩,⟨true,497893191200⟩⟩,
        ⟨⟨false,46855860460⟩,⟨false,46947246282⟩⟩, ⟨⟨true,4627966789⟩,⟨true,4615552064⟩⟩,
        ⟨⟨false,470103976⟩,⟨false,471731144⟩⟩, ⟨⟨true,49146110⟩,⟨true,48936855⟩⟩,
        ⟨⟨false,5178190⟩,⟨false,5204927⟩⟩, ⟨⟨true,558312⟩,⟨true,554764⟩⟩,
        ⟨⟨false,59964⟩,⟨false,60599⟩⟩, ⟨⟨true,6729⟩,⟨true,6444⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6182724157625⟩,⟨false,6184995704147⟩⟩,
        ⟨⟨true,500831575875⟩,⟨true,500209766341⟩⟩,
        ⟨⟨false,47091825922⟩,⟨false,47183498416⟩⟩, ⟨⟨true,4652582497⟩,⟨true,4640117205⟩⟩,
        ⟨⟨false,472703496⟩,⟨false,474338263⟩⟩, ⟨⟨true,49425737⟩,⟨true,49215410⟩⟩,
        ⟨⟨false,5208339⟩,⟨false,5235225⟩⟩, ⟨⟨true,561621⟩,⟨true,558053⟩⟩,
        ⟨⟨false,60327⟩,⟨false,60965⟩⟩, ⟨⟨true,6767⟩,⟨true,6482⟩⟩,
        ⟨⟨false,630⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6271090226491⟩,⟨false,6273390466328⟩⟩, [
        ⟨⟨false,6247492552500⟩,⟨false,6249803988141⟩⟩,
        ⟨⟨true,494781890338⟩,⟨true,494154877451⟩⟩,
        ⟨⟨false,47020193303⟩,⟨false,47112055961⟩⟩, ⟨⟨true,4620449370⟩,⟨true,4608004316⟩⟩,
        ⟨⟨false,470459757⟩,⟨false,472088959⟩⟩, ⟨⟨true,49128779⟩,⟨true,48919362⟩⟩,
        ⟨⟨false,5179034⟩,⟨false,5205825⟩⟩, ⟨⟨true,558290⟩,⟨true,554694⟩⟩,
        ⟨⟨false,59948⟩,⟨false,60631⟩⟩, ⟨⟨true,6745⟩,⟨true,6412⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6271090226491⟩,⟨false,6273390466328⟩⟩,
        ⟨⟨true,497095585170⟩,⟨true,496467686413⟩⟩,
        ⟨⟨false,47256337317⟩,⟨false,47348486553⟩⟩, ⟨⟨true,4645056374⟩,⟨true,4632560739⟩⟩,
        ⟨⟨false,473059713⟩,⟨false,474696517⟩⟩, ⟨⟨true,49408384⟩,⟨true,49197894⟩⟩,
        ⟨⟨false,5209183⟩,⟨false,5236125⟩⟩, ⟨⟨true,561599⟩,⟨true,557983⟩⟩,
        ⟨⟨false,60311⟩,⟨false,60997⟩⟩, ⟨⟨true,6783⟩,⟨true,6450⟩⟩,
        ⟨⟨false,614⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6310304279124⟩,⟨false,6312621396763⟩⟩, [
        ⟨⟨false,6286601402978⟩,⟨false,6288929866156⟩⟩,
        ⟨⟨true,491937703777⟩,⟨true,491307782167⟩⟩,
        ⟨⟨false,47229952651⟩,⟨false,47322209414⟩⟩, ⟨⟨true,4604760294⟩,⟨true,4592273922⟩⟩,
        ⟨⟨false,471649427⟩,⟨false,473282611⟩⟩, ⟨⟨true,49037401⟩,⟨true,48827562⟩⟩,
        ⟨⟨false,5186121⟩,⟨false,5212990⟩⟩, ⟨⟨true,557753⟩,⟨true,554107⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60699⟩⟩, ⟨⟨true,6761⟩,⟨true,6380⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6310304279124⟩,⟨false,6312621396763⟩⟩,
        ⟨⟨true,494243530127⟩,⟨true,493612726965⟩⟩,
        ⟨⟨false,47466693327⟩,⟨false,47559236787⟩⟩, ⟨⟨true,4629321448⟩,⟨true,4616784462⟩⟩,
        ⟨⟨false,474252952⟩,⟨false,475893738⟩⟩, ⟨⟨true,49316726⟩,⟨true,49105812⟩⟩,
        ⟨⟨false,5216295⟩,⟨false,5243315⟩⟩, ⟨⟨true,561060⟩,⟨true,557396⟩⟩,
        ⟨⟨false,60331⟩,⟨false,61065⟩⟩, ⟨⟨true,6799⟩,⟨true,6418⟩⟩,
        ⟨⟨false,598⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6327138316021⟩,⟨false,6329464490441⟩⟩, [
        ⟨⟨false,6303344907583⟩,⟨false,6305682501411⟩⟩,
        ⟨⟨true,490206040678⟩,⟨true,489574515443⟩⟩,
        ⟨⟨false,47410311558⟩,⟨false,47502829440⟩⟩, ⟨⟨true,4585841383⟩,⟨true,4573316340⟩⟩,
        ⟨⟨false,473648138⟩,⟨false,475286519⟩⟩, ⟨⟨true,48824764⟩,⟨true,48614241⟩⟩,
        ⟨⟨false,5208880⟩,⟨false,5235874⟩⟩, ⟨⟨true,555320⟩,⟨true,551617⟩⟩,
        ⟨⟨false,60214⟩,⟨false,60994⟩⟩, ⟨⟨true,6757⟩,⟨true,6328⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6327138316021⟩,⟨false,6329464490441⟩⟩,
        ⟨⟨true,492502369676⟩,⟨true,491869966008⟩⟩,
        ⟨⟨false,47648055557⟩,⟨false,47740860515⟩⟩, ⟨⟨true,4610295788⟩,⟨true,4597720035⟩⟩,
        ⟨⟨false,476263102⟩,⟨false,477909096⟩⟩, ⟨⟨true,49102856⟩,⟨true,48891254⟩⟩,
        ⟨⟨false,5239189⟩,⟨false,5266333⟩⟩, ⟨⟨true,558613⟩,⟨true,554892⟩⟩,
        ⟨⟨false,60578⟩,⟨false,61360⟩⟩, ⟨⟨true,6795⟩,⟨true,6366⟩⟩,
        ⟨⟨false,582⟩,⟨false,973⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,74005590331⟩,⟨true,63433363141⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,74005590331⟩,⟨true,63433363141⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z48B1
