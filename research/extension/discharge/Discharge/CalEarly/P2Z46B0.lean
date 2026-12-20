import Discharge.CalEarly.P2Z46D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z46B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z46D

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

private def midA : Iv := ⟨⟨false,14728272674560⟩,⟨false,14730350973434⟩⟩
private def halfA : Iv := ⟨⟨false,3797530111229⟩,⟨false,3797577848652⟩⟩
private def midB : Iv := ⟨⟨false,22536290986515⟩,⟨false,22538484982872⟩⟩
private def halfB : Iv := ⟨⟨false,4010488200721⟩,⟨false,4010556160792⟩⟩
private def midDiff : Iv := ⟨⟨true,7808134009441⟩,⟨true,7808018311952⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888843265931⟩,⟨true,3888783459667⟩⟩,
    ⟨⟨false,129412176822⟩,⟨false,129412602014⟩⟩, ⟨⟨false,820430419⟩,⟨false,820528385⟩⟩,
    ⟨⟨true,15698529⟩,⟨true,15697508⟩⟩, ⟨⟨true,774718⟩,⟨true,774650⟩⟩,
    ⟨⟨false,14958⟩,⟨false,14964⟩⟩, ⟨⟨false,815⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888783060066⟩,⟨false,3888843698006⟩⟩,
    ⟨⟨false,131980763519⟩,⟨false,131981754390⟩⟩, ⟨⟨false,1173125683⟩,⟨false,1173223450⟩⟩,
    ⟨⟨true,13621341⟩,⟨true,13621212⟩⟩, ⟨⟨true,1041506⟩,⟨true,1041406⟩⟩,
    ⟨⟨false,10947⟩,⟨false,10951⟩⟩, ⟨⟨false,1348⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1160961135238⟩,⟨false,1161290387168⟩⟩, [
        ⟨⟨false,1154729019953⟩,⟨false,1155061964244⟩⟩,
        ⟨⟨true,119468659107⟩,⟨true,119363021123⟩⟩,
        ⟨⟨false,12416740657⟩,⟨false,12435692446⟩⟩, ⟨⟨true,1302488538⟩,⟨true,1299613564⟩⟩,
        ⟨⟨false,136834107⟩,⟨false,137236792⟩⟩, ⟨⟨true,14542935⟩,⟨true,14489031⟩⟩,
        ⟨⟨false,1542509⟩,⟨false,1549545⟩⟩, ⟨⟨true,165972⟩,⟨true,165045⟩⟩,
        ⟨⟨false,17733⟩,⟨false,17879⟩⟩, ⟨⟨true,1954⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1160961135238⟩,⟨false,1161290387168⟩⟩,
        ⟨⟨true,120121034196⟩,⟨true,120015332451⟩⟩,
        ⟨⟨false,12485423450⟩,⟨false,12504432257⟩⟩, ⟨⟨true,1309773089⟩,⟨true,1306886441⟩⟩,
        ⟨⟨false,137608411⟩,⟨false,138012973⟩⟩, ⟨⟨true,14626068⟩,⟨true,14571889⟩⟩,
        ⟨⟨false,1551421⟩,⟨false,1558488⟩⟩, ⟨⟨true,166937⟩,⟨true,166007⟩⟩,
        ⟨⟨false,17835⟩,⟨false,17981⟩⟩, ⟨⟨true,1964⟩,⟨true,1906⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1961062245785⟩,⟨false,1961567515761⟩⟩, [
        ⟨⟨false,1952576305867⟩,⟨false,1953087392002⟩⟩,
        ⟨⟨true,179047529926⟩,⟨true,178878989027⟩⟩,
        ⟨⟨false,16911186202⟩,⟨false,16938997413⟩⟩, ⟨⟨true,1646887082⟩,⟨true,1642994049⟩⟩,
        ⟨⟨false,163356472⟩,⟨false,163866264⟩⟩, ⟨⟨true,16623057⟩,⟨true,16558379⟩⟩,
        ⟨⟨false,1705456⟩,⟨false,1713567⟩⟩, ⟨⟨true,179032⟩,⟨true,177970⟩⟩,
        ⟨⟨false,18746⟩,⟨false,18948⟩⟩, ⟨⟨true,2063⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1961062245785⟩,⟨false,1961567515761⟩⟩,
        ⟨⟨true,179872115027⟩,⟨true,179703498861⟩⟩,
        ⟨⟨false,16993169763⟩,⟨false,17021053258⟩⟩, ⟨⟨true,1655211819⟩,⟨true,1651304725⟩⟩,
        ⟨⟨false,164212505⟩,⟨false,164724462⟩⟩, ⟨⟨true,16712711⟩,⟨true,16647730⟩⟩,
        ⟨⟨false,1714887⟩,⟨false,1723037⟩⟩, ⟨⟨true,180036⟩,⟨true,178974⟩⟩,
        ⟨⟨false,18850⟩,⟨false,19052⟩⟩, ⟨⟨true,2073⟩,⟨true,1966⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2496306305528⟩,⟨false,2496895595254⟩⟩, [
        ⟨⟨false,2487243602122⟩,⟨false,2487839619863⟩⟩,
        ⟨⟨true,203478839074⟩,⟨true,203272860012⟩⟩,
        ⟨⟨false,18061327417⟩,⟨false,18092692793⟩⟩, ⟨⟨true,1702977014⟩,⟨true,1698815318⟩⟩,
        ⟨⟨false,166133821⟩,⟨false,166662258⟩⟩, ⟨⟨true,16765410⟩,⟨true,16699471⟩⟩,
        ⟨⟨false,1712732⟩,⟨false,1720959⟩⟩, ⟨⟨true,179443⟩,⟨true,178328⟩⟩,
        ⟨⟨false,18746⟩,⟨false,18996⟩⟩, ⟨⟨true,2095⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2496306305528⟩,⟨false,2496895595254⟩⟩,
        ⟨⟨true,204331422721⟩,⟨true,204125362267⟩⟩,
        ⟨⟨false,18144703728⟩,⟨false,18176144385⟩⟩, ⟨⟨true,1711372810⟩,⟨true,1707196757⟩⟩,
        ⟨⟨false,166993516⟩,⟨false,167524134⟩⟩, ⟨⟨true,16855258⟩,⟨true,16789009⟩⟩,
        ⟨⟨false,1722171⟩,⟨false,1730441⟩⟩, ⟨⟨true,180447⟩,⟨true,179334⟩⟩,
        ⟨⟨false,18850⟩,⟨false,19100⟩⟩, ⟨⟨true,2105⟩,⟨true,1950⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2843873350808⟩,⟨false,2844495500366⟩⟩, [
        ⟨⟨false,2834751021929⟩,⟨false,2835380066002⟩⟩,
        ⟨⟨true,209221100807⟩,⟨true,208992563622⟩⟩,
        ⟨⟨false,18179925320⟩,⟨false,18212230438⟩⟩, ⟨⟨true,1705734709⟩,⟨true,1701539537⟩⟩,
        ⟨⟨false,166200023⟩,⟨false,166729646⟩⟩, ⟨⟨true,16767139⟩,⟨true,16701123⟩⟩,
        ⟨⟨false,1712755⟩,⟨false,1721030⟩⟩, ⟨⟨true,179475⟩,⟨true,178312⟩⟩,
        ⟨⟨false,18730⟩,⟨false,19028⟩⟩, ⟨⟨true,2127⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2843873350808⟩,⟨false,2844495500366⟩⟩,
        ⟨⟨true,210075056617⟩,⟨true,209846435075⟩⟩,
        ⟨⟨false,18263334911⟩,⟨false,18295715554⟩⟩, ⟨⟨true,1714131355⟩,⟨true,1709921815⟩⟩,
        ⟨⟨false,167059738⟩,⟨false,167591546⟩⟩, ⟨⟨true,16856987⟩,⟨true,16790661⟩⟩,
        ⟨⟨false,1722194⟩,⟨false,1730512⟩⟩, ⟨⟨true,180479⟩,⟨true,179318⟩⟩,
        ⟨⟨false,18834⟩,⟨false,19132⟩⟩, ⟨⟨true,2137⟩,⟨true,1934⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3062947325664⟩,⟨false,3063591017189⟩⟩, [
        ⟨⟨false,3053798983859⟩,⟨false,3054449688046⟩⟩,
        ⟨⟨true,206410297629⟩,⟨true,206167822484⟩⟩,
        ⟨⟨false,18231630376⟩,⟨false,18264328492⟩⟩, ⟨⟨true,1704648358⟩,⟨true,1700440546⟩⟩,
        ⟨⟨false,166224536⟩,⟨false,166754605⟩⟩, ⟨⟨true,16766578⟩,⟨true,16700506⟩⟩,
        ⟨⟨false,1712750⟩,⟨false,1721073⟩⟩, ⟨⟨true,179491⟩,⟨true,178280⟩⟩,
        ⟨⟨false,18714⟩,⟨false,19060⟩⟩, ⟨⟨true,2143⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3062947325664⟩,⟨false,3063591017189⟩⟩,
        ⟨⟨true,207263705395⟩,⟨true,207021149174⟩⟩,
        ⟨⟨false,18315052303⟩,⟨false,18347826006⟩⟩, ⟨⟨true,1713044713⟩,⟨true,1708822529⟩⟩,
        ⟨⟨false,167084259⟩,⟨false,167616513⟩⟩, ⟨⟨true,16856426⟩,⟨true,16790044⟩⟩,
        ⟨⟨false,1722189⟩,⟨false,1730555⟩⟩, ⟨⟨true,180495⟩,⟨true,179286⟩⟩,
        ⟨⟨false,18818⟩,⟨false,19164⟩⟩, ⟨⟨true,2153⟩,⟨true,1902⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3196978532182⟩,⟨false,3197646314251⟩⟩, [
        ⟨⟨false,3187704750784⟩,⟨false,3188379852441⟩⟩,
        ⟨⟨true,200736492315⟩,⟨true,200485149058⟩⟩,
        ⟨⟨false,18481730363⟩,⟨false,18515102499⟩⟩, ⟨⟨true,1693217769⟩,⟨true,1688963360⟩⟩,
        ⟨⟨false,166763951⟩,⟨false,167297168⟩⟩, ⟨⟨true,16740426⟩,⟨true,16674120⟩⟩,
        ⟨⟨false,1714027⟩,⟨false,1722409⟩⟩, ⟨⟨true,179449⟩,⟨true,178190⟩⟩,
        ⟨⟨false,18698⟩,⟨false,19092⟩⟩, ⟨⟨true,2159⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3196978532182⟩,⟨false,3197646314251⟩⟩,
        ⟨⟨true,201584165808⟩,⟨true,201332749586⟩⟩,
        ⟨⟨false,18565423026⟩,⟨false,18598870593⟩⟩, ⟨⟨true,1701601002⟩,⟨true,1697332178⟩⟩,
        ⟨⟨false,167624326⟩,⟨false,168159732⟩⟩, ⟨⟨true,16830241⟩,⟨true,16763623⟩⟩,
        ⟨⟨false,1723469⟩,⟨false,1731891⟩⟩, ⟨⟨true,180453⟩,⟨true,179196⟩⟩,
        ⟨⟨false,18802⟩,⟨false,19196⟩⟩, ⟨⟨true,2169⟩,⟨true,1870⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3276576232643⟩,⟨false,3277264909340⟩⟩, [
        ⟨⟨false,3267092645753⟩,⟨false,3267788938252⟩⟩,
        ⟨⟨true,195013420513⟩,⟨true,194756313469⟩⟩,
        ⟨⟨false,18900087683⟩,⟨false,18934207734⟩⟩, ⟨⟨true,1662213396⟩,⟨true,1657882415⟩⟩,
        ⟨⟨false,169091974⟩,⟨false,169632965⟩⟩, ⟨⟨true,16563444⟩,⟨true,16496339⟩⟩,
        ⟨⟨false,1727626⟩,⟨false,1736115⟩⟩, ⟨⟨true,178412⟩,⟨true,177102⟩⟩,
        ⟨⟨false,18757⟩,⟨false,19200⟩⟩, ⟨⟨true,2174⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3276576232643⟩,⟨false,3277264909340⟩⟩,
        ⟨⟨true,195845546171⟩,⟨true,195588374803⟩⟩,
        ⟨⟨false,18984948007⟩,⟨false,19019143492⟩⟩, ⟨⟨true,1670507841⟩,⟨true,1666162375⟩⟩,
        ⟨⟨false,169959178⟩,⟨false,170502377⟩⟩, ⟨⟨true,16652725⟩,⟨true,16585306⟩⟩,
        ⟨⟨false,1737109⟩,⟨false,1745640⟩⟩, ⟨⟨true,179414⟩,⟨true,178103⟩⟩,
        ⟨⟨false,18862⟩,⟨false,19304⟩⟩, ⟨⟨true,2184⟩,⟨true,1837⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3322461632615⟩,⟨false,3323166214479⟩⟩, [
        ⟨⟨false,3312738103757⟩,⟨false,3313450512754⟩⟩,
        ⟨⟨true,190358467250⟩,⟨true,190097573237⟩⟩,
        ⟨⟨false,19378134048⟩,⟨false,19412924310⟩⟩, ⟨⟨true,1612772286⟩,⟨true,1608345678⟩⟩,
        ⟨⟨false,174241009⟩,⟨false,174794534⟩⟩, ⟨⟨true,16023591⟩,⟨true,15954805⟩⟩,
        ⟨⟨false,1784589⟩,⟨false,1793318⟩⟩, ⟨⟨true,172383⟩,⟨true,171002⟩⟩,
        ⟨⟨false,19379⟩,⟨false,19873⟩⟩, ⟨⟨true,2127⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3322461632615⟩,⟨false,3323166214479⟩⟩,
        ⟨⟨true,191165777718⟩,⟨true,190904825430⟩⟩,
        ⟨⟨false,19465578850⟩,⟨false,19500445183⟩⟩, ⟨⟨true,1620795717⟩,⟨true,1616354444⟩⟩,
        ⟨⟨false,175136819⟩,⟨false,175692586⟩⟩, ⟨⟨true,16109834⟩,⟨true,16040730⟩⟩,
        ⟨⟨false,1794397⟩,⟨false,1803170⟩⟩, ⟨⟨true,173349⟩,⟨true,171968⟩⟩,
        ⟨⟨false,19489⟩,⟨false,19981⟩⟩, ⟨⟨true,2137⟩,⟨true,1742⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3115944589052⟩,⟨false,3117269162432⟩⟩, [
        ⟨⟨false,3098379506293⟩,⟨false,3099710438410⟩⟩,
        ⟨⟨true,328622315131⟩,⟨true,328269400939⟩⟩,
        ⟨⟨false,34991437179⟩,⟨false,35053193587⟩⟩, ⟨⟨true,3761142494⟩,⟨true,3751766091⟩⟩,
        ⟨⟨false,404526093⟩,⟨false,405852235⟩⟩, ⟨⟨true,44030823⟩,⟨true,43850901⟩⟩,
        ⟨⟨false,4777586⟩,⟨false,4801370⟩⟩, ⟨⟨true,526110⟩,⟨true,522996⟩⟩,
        ⟨⟨false,57495⟩,⟨false,57925⟩⟩, ⟨⟨true,6420⟩,⟨true,6332⟩⟩,
        ⟨⟨false,678⟩,⟨false,734⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3115944589052⟩,⟨false,3117269162432⟩⟩,
        ⟨⟨true,330506395664⟩,⟨true,330152780151⟩⟩,
        ⟨⟨false,35194514830⟩,⟨false,35256504589⟩⟩, ⟨⟨true,3783200270⟩,⟨true,3773780538⟩⟩,
        ⟨⟨false,406924663⟩,⟨false,408257595⟩⟩, ⟨⟨true,44294390⟩,⟨true,44113486⟩⟩,
        ⟨⟨false,4806461⟩,⟨false,4830384⟩⟩, ⟨⟨true,529321⟩,⟨true,526187⟩⟩,
        ⟨⟨false,57850⟩,⟨false,58281⟩⟩, ⟨⟨true,6461⟩,⟨true,6371⟩⟩,
        ⟨⟨false,683⟩,⟨false,739⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4749020967690⟩,⟨false,4750923892360⟩⟩, [
        ⟨⟨false,4726577027272⟩,⟨false,4728489608717⟩⟩,
        ⟨⟨true,453900885540⟩,⟨true,453391057040⟩⟩,
        ⟨⟨false,44719771927⟩,⟨false,44803228011⟩⟩, ⟨⟨true,4528412876⟩,⟨true,4516523498⟩⟩,
        ⟨⟨false,465262897⟩,⟨false,466857552⟩⟩, ⟨⟨true,48927612⟩,⟨true,48720218⟩⟩,
        ⟨⟨false,5171318⟩,⟨false,5197865⟩⟩, ⟨⟨true,558482⟩,⟨true,555067⟩⟩,
        ⟨⟨false,60108⟩,⟨false,60604⟩⟩, ⟨⟨true,6663⟩,⟨true,6523⟩⟩,
        ⟨⟨false,674⟩,⟨false,779⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4749020967690⟩,⟨false,4750923892360⟩⟩,
        ⟨⟨true,456168657869⟩,⟨true,455657979947⟩⟩,
        ⟨⟨false,44953311359⟩,⟨false,45037047113⟩⟩, ⟨⟨true,4552919537⟩,⟨true,4540980171⟩⟩,
        ⟨⟨false,467858958⟩,⟨false,469461197⟩⟩, ⟨⟨true,49207361⟩,⟨true,48998900⟩⟩,
        ⟨⟨false,5201513⟩,⟨false,5228210⟩⟩, ⟨⟨true,561804⟩,⟨true,558370⟩⟩,
        ⟨⟨false,60471⟩,⟨false,60969⟩⟩, ⟨⟨true,6706⟩,⟨true,6564⟩⟩,
        ⟨⟨false,679⟩,⟨false,784⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5576995129871⟩,⟨false,5579133148093⟩⟩, [
        ⟨⟨false,5553587384848⟩,⟨false,5555736242226⟩⟩,
        ⟨⟨true,493226915542⟩,⟨true,492648361597⟩⟩,
        ⟨⟨false,46641692849⟩,⟨false,46731664563⟩⟩, ⟨⟨true,4625570957⟩,⟨true,4613179345⟩⟩,
        ⟨⟨false,470236282⟩,⟨false,471866629⟩⟩, ⟨⟨true,49190911⟩,⟨true,48981053⟩⟩,
        ⟨⟨false,5185204⟩,⟨false,5211943⟩⟩, ⟨⟨true,559266⟩,⟨true,555796⟩⟩,
        ⟨⟨false,60128⟩,⟨false,60672⟩⟩, ⟨⟨true,6695⟩,⟨true,6507⟩⟩,
        ⟨⟨false,658⟩,⟨false,811⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5576995129871⟩,⟨false,5579133148093⟩⟩,
        ⟨⟨true,495543189319⟩,⟨true,494963755433⟩⟩,
        ⟨⟨false,46877726371⟩,⟨false,46967984290⟩⟩, ⟨⟨true,4650209058⟩,⟨true,4637766835⟩⟩,
        ⟨⟨false,472839314⟩,⟨false,474477290⟩⟩, ⟨⟨true,49471042⟩,⟨true,49260111⟩⟩,
        ⟨⟨false,5215419⟩,⟨false,5242309⟩⟩, ⟨⟨true,562588⟩,⟨true,559099⟩⟩,
        ⟨⟨false,60491⟩,⟨false,61037⟩⟩, ⟨⟨true,6738⟩,⟨true,6548⟩⟩,
        ⟨⟨false,663⟩,⟨false,816⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5983083452021⟩,⟨false,5985308562003⟩⟩, [
        ⟨⟨false,5959596258129⟩,⟨false,5961832383760⟩⟩,
        ⟨⟨true,500491436257⟩,⟨true,499882845814⟩⟩,
        ⟨⟨false,46799738601⟩,⟨false,46891013069⟩⟩, ⟨⟨true,4629409737⟩,⟨true,4616969715⟩⟩,
        ⟨⟨false,470332045⟩,⟨false,471964156⟩⟩, ⟨⟨true,49193494⟩,⟨true,48983538⟩⟩,
        ⟨⟨false,5185251⟩,⟨false,5212038⟩⟩, ⟨⟨true,559298⟩,⟨true,555780⟩⟩,
        ⟨⟨false,60112⟩,⟨false,60704⟩⟩, ⟨⟨true,6727⟩,⟨true,6491⟩⟩,
        ⟨⟨false,642⟩,⟨false,843⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5983083452021⟩,⟨false,5985308562003⟩⟩,
        ⟨⟨true,502809620250⟩,⟨true,502200144622⟩⟩,
        ⟨⟨false,47035820261⟩,⟨false,47127381317⟩⟩, ⟨⟨true,4654049116⟩,⟨true,4641558462⟩⟩,
        ⟨⟨false,472935110⟩,⟨false,474574851⟩⟩, ⟨⟨true,49473627⟩,⟨true,49262596⟩⟩,
        ⟨⟨false,5215466⟩,⟨false,5242404⟩⟩, ⟨⟨true,562620⟩,⟨true,559083⟩⟩,
        ⟨⟨false,60475⟩,⟨false,61069⟩⟩, ⟨⟨true,6770⟩,⟨true,6532⟩⟩,
        ⟨⟨false,647⟩,⟨false,848⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6175747763592⟩,⟨false,6178015396054⟩⟩, [
        ⟨⟨false,6152239439850⟩,⟨false,6154518195471⟩⟩,
        ⟨⟨true,498173567149⟩,⟨true,497551623251⟩⟩,
        ⟨⟨false,46841722071⟩,⟨false,46933324082⟩⟩, ⟨⟨true,4628533672⟩,⟨true,4616083443⟩⟩,
        ⟨⟨false,470351776⟩,⟨false,471984252⟩⟩, ⟨⟨true,49193046⟩,⟨true,48983038⟩⟩,
        ⟨⟨false,5185243⟩,⟨false,5212078⟩⟩, ⟨⟨true,559315⟩,⟨true,555749⟩⟩,
        ⟨⟨false,60096⟩,⟨false,60736⟩⟩, ⟨⟨true,6744⟩,⟨true,6460⟩⟩,
        ⟨⟨false,626⟩,⟨false,875⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6175747763592⟩,⟨false,6178015396054⟩⟩,
        ⟨⟨true,500491309226⟩,⟨true,499868482695⟩⟩,
        ⟨⟨false,47077813691⟩,⟨false,47169702289⟩⟩, ⟨⟨true,4653172818⟩,⟨true,4640671951⟩⟩,
        ⟨⟨false,472954847⟩,⟨false,474594954⟩⟩, ⟨⟨true,49473179⟩,⟨true,49262096⟩⟩,
        ⟨⟨false,5215458⟩,⟨false,5242444⟩⟩, ⟨⟨true,562637⟩,⟨true,559052⟩⟩,
        ⟨⟨false,60459⟩,⟨false,61101⟩⟩, ⟨⟨true,6787⟩,⟨true,6501⟩⟩,
        ⟨⟨false,631⟩,⟨false,880⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6264168530330⟩,⟨false,6266464853446⟩⟩, [
        ⟨⟨false,6240577921395⟩,⟨false,6242885583965⟩⟩,
        ⟨⟨true,494443866308⟩,⟨true,493815798968⟩⟩,
        ⟨⟨false,47005748012⟩,⟨false,47097828616⟩⟩, ⟨⟨true,4621038617⟩,⟨true,4608557962⟩⟩,
        ⟨⟨false,470706127⟩,⟨false,472340640⟩⟩, ⟨⟨true,49175802⟩,⟨true,48965633⟩⟩,
        ⟨⟨false,5186083⟩,⟨false,5212970⟩⟩, ⟨⟨true,559295⟩,⟨true,555679⟩⟩,
        ⟨⟨false,60080⟩,⟨false,60768⟩⟩, ⟨⟨true,6760⟩,⟨true,6428⟩⟩,
        ⟨⟨false,610⟩,⟨false,907⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6264168530330⟩,⟨false,6266464853446⟩⟩,
        ⟨⟨true,496757848796⟩,⟨true,496128903410⟩⟩,
        ⟨⟨false,47242017475⟩,⟨false,47334384567⟩⟩, ⟨⟨true,4645669096⟩,⟨true,4633137799⟩⟩,
        ⟨⟨false,473309629⟩,⟨false,474951779⟩⟩, ⟨⟨true,49455914⟩,⟨true,49244668⟩⟩,
        ⟨⟨false,5216298⟩,⟨false,5243336⟩⟩, ⟨⟨true,562617⟩,⟨true,558982⟩⟩,
        ⟨⟨false,60443⟩,⟨false,61133⟩⟩, ⟨⟨true,6803⟩,⟨true,6469⟩⟩,
        ⟨⟨false,615⟩,⟨false,912⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6303423999196⟩,⟨false,6305737208310⟩⟩, [
        ⟨⟨false,6279728235965⟩,⟨false,6282052935163⟩⟩,
        ⟨⟨true,491598859880⟩,⟨true,490967869707⟩⟩,
        ⟨⟨false,47215410431⟩,⟨false,47307886887⟩⟩, ⟨⟨true,4605368235⟩,⟨true,4592846109⟩⟩,
        ⟨⟨false,471893535⟩,⟨false,473532041⟩⟩, ⟨⟨true,49084661⟩,⟨true,48874069⟩⟩,
        ⟨⟨false,5193146⟩,⟨false,5220115⟩⟩, ⟨⟨true,558759⟩,⟨true,555094⟩⟩,
        ⟨⟨false,60100⟩,⟨false,60836⟩⟩, ⟨⟨true,6776⟩,⟨true,6396⟩⟩,
        ⟨⟨false,594⟩,⟨false,939⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6303423999196⟩,⟨false,6305737208310⟩⟩,
        ⟨⟨true,493904983211⟩,⟨true,493273119337⟩⟩,
        ⟨⟨false,47452275427⟩,⟨false,47545038483⟩⟩, ⟨⟨true,4629952989⟩,⟨true,4617380181⟩⟩,
        ⟨⟨false,474500593⟩,⟨false,476146738⟩⟩, ⟨⟨true,49364492⟩,⟨true,49152824⟩⟩,
        ⟨⟨false,5223385⟩,⟨false,5250504⟩⟩, ⟨⟨true,562080⟩,⟨true,558395⟩⟩,
        ⟨⟨false,60463⟩,⟨false,61201⟩⟩, ⟨⟨true,6819⟩,⟨true,6437⟩⟩,
        ⟨⟨false,599⟩,⟨false,944⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6320283272417⟩,⟨false,6322605547516⟩⟩, [
        ⟨⟨false,6296496940454⟩,⟨false,6298830780113⟩⟩,
        ⟨⟨true,489865554642⟩,⟨true,489232954344⟩⟩,
        ⟨⟨false,47395841320⟩,⟨false,47488580152⟩⟩, ⟨⟨true,4586452015⟩,⟨true,4573891045⟩⟩,
        ⟨⟨false,473890896⟩,⟨false,475534617⟩⟩, ⟨⟨true,48872282⟩,⟨true,48661002⟩⟩,
        ⟨⟨false,5215864⟩,⟨false,5242960⟩⟩, ⟨⟨true,556331⟩,⟨true,552608⟩⟩,
        ⟨⟨false,60345⟩,⟨false,61131⟩⟩, ⟨⟨true,6772⟩,⟨true,6344⟩⟩,
        ⟨⟨false,578⟩,⟨false,971⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6320283272417⟩,⟨false,6322605547516⟩⟩,
        ⟨⟨true,492162181942⟩,⟨true,491528711087⟩⟩,
        ⟨⟨false,47633708962⟩,⟨false,47726734772⟩⟩, ⟨⟨true,4610930146⟩,⟨true,4598318404⟩⟩,
        ⟨⟨false,476509372⟩,⟨false,478160749⟩⟩, ⟨⟨true,49150880⟩,⟨true,48938524⟩⟩,
        ⟨⟨false,5246237⟩,⟨false,5273482⟩⟩, ⟨⟨true,559638⟩,⟨true,555896⟩⟩,
        ⟨⟨false,60710⟩,⟨false,61496⟩⟩, ⟨⟨true,6815⟩,⟨true,6385⟩⟩,
        ⟨⟨false,583⟩,⟨false,976⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,126866726282⟩,⟨true,116294499092⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,126866726282⟩,⟨true,116294499092⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z46B0
