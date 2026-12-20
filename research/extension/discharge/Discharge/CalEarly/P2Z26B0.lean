import Discharge.CalEarly.P2Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z26B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z26D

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

private def midA : Iv := ⟨⟨false,14645184701567⟩,⟨false,14647264035253⟩⟩
private def halfA : Iv := ⟨⟨false,3795631066451⟩,⟨false,3795679049762⟩⟩
private def midB : Iv := ⟨⟨false,22448593766976⟩,⟨false,22450789236913⟩⟩
private def halfB : Iv := ⟨⟨false,4007777998953⟩,⟨false,4007846151903⟩⟩
private def midDiff : Iv := ⟨⟨true,7803525201663⟩,⟨true,7803409065407⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886455759879⟩,⟨true,3886396161067⟩⟩,
    ⟨⟨false,129395410279⟩,⟨false,129395841116⟩⟩, ⟨⟨false,816510026⟩,⟨false,816608094⟩⟩,
    ⟨⟨true,15739263⟩,⟨true,15738233⟩⟩, ⟨⟨true,772181⟩,⟨true,772112⟩⟩,
    ⟨⟨false,15026⟩,⟨false,15032⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886394254737⟩,⟨false,3886457698696⟩⟩,
    ⟨⟨false,131941391255⟩,⟨false,131942388296⟩⟩, ⟨⟨false,1169219422⟩,⟨false,1169317283⟩⟩,
    ⟨⟨true,13626445⟩,⟨true,13626305⟩⟩, ⟨⟨true,1037803⟩,⟨true,1037703⟩⟩,
    ⟨⟨false,10978⟩,⟨false,10982⟩⟩, ⟨⟨false,1339⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1149597004207⟩,⟨false,1149922269774⟩⟩, [
        ⟨⟨false,1143428005776⟩,⟨false,1143756915208⟩⟩,
        ⟨⟨true,118278854750⟩,⟨true,118174607756⟩⟩,
        ⟨⟨false,12291041110⟩,⟨false,12309739119⟩⟩, ⟨⟨true,1289079719⟩,⟨true,1286243566⟩⟩,
        ⟨⟨false,135404344⟩,⟨false,135801563⟩⟩, ⟨⟨true,14388517⟩,⟨true,14335350⟩⟩,
        ⟨⟨false,1525909⟩,⟨false,1532848⟩⟩, ⟨⟨true,164156⟩,⟨true,163244⟩⟩,
        ⟨⟨false,17537⟩,⟨false,17680⟩⟩, ⟨⟨true,1931⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1149597004207⟩,⟨false,1149922269774⟩⟩,
        ⟨⟨true,118924515404⟩,⟨true,118820205529⟩⟩,
        ⟨⟨false,12359005951⟩,⟨false,12377760221⟩⟩, ⟨⟨true,1296286944⟩,⟨true,1293439265⟩⟩,
        ⟨⟨false,136170315⟩,⟨false,136569383⟩⟩, ⟨⟨true,14470743⟩,⟨true,14417302⟩⟩,
        ⟨⟨false,1534719⟩,⟨false,1541697⟩⟩, ⟨⟨true,165113⟩,⟨true,164196⟩⟩,
        ⟨⟨false,17639⟩,⟨false,17781⟩⟩, ⟨⟨true,1943⟩,⟨true,1884⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1944042427144⟩,⟨false,1944541892184⟩⟩, [
        ⟨⟨false,1935636532257⟩,⟨false,1936141743103⟩⟩,
        ⟨⟨true,177423217143⟩,⟨true,177256747907⟩⟩,
        ⟨⟨false,16751753123⟩,⟨false,16779214085⟩⟩, ⟨⟨true,1630817707⟩,⟨true,1626974627⟩⟩,
        ⟨⟨false,161716677⟩,⟨false,162219824⟩⟩, ⟨⟨true,16451725⟩,⟨true,16387907⟩⟩,
        ⟨⟨false,1687504⟩,⟨false,1695506⟩⟩, ⟨⟨true,177101⟩,⟨true,176061⟩⟩,
        ⟨⟨false,18541⟩,⟨false,18739⟩⟩, ⟨⟨true,2040⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1944042427144⟩,⟨false,1944541892184⟩⟩,
        ⟨⟨true,178239758132⟩,⟨true,178073214657⟩⟩,
        ⟨⟨false,16832913332⟩,⟨false,16860445658⟩⟩, ⟨⟨true,1639056666⟩,⟨true,1635199694⟩⟩,
        ⟨⟨false,162563694⟩,⟨false,163068984⟩⟩, ⟨⟨true,16540414⟩,⟨true,16476295⟩⟩,
        ⟨⟨false,1696829⟩,⟨false,1704873⟩⟩, ⟨⟨true,178104⟩,⟨true,177053⟩⟩,
        ⟨⟨false,18648⟩,⟨false,18843⟩⟩, ⟨⟨true,2052⟩,⟨true,1943⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2476978591553⟩,⟨false,2477561296820⟩⟩, [
        ⟨⟨false,2467998784904⟩,⟨false,2468588140723⟩⟩,
        ⟨⟨true,201741183484⟩,⟨true,201537586806⟩⟩,
        ⟨⟨false,17896216445⟩,⟨false,17927202344⟩⟩, ⟨⟨true,1686614091⟩,⟨true,1682504555⟩⟩,
        ⟨⟨false,164478805⟩,⟨false,165000436⟩⟩, ⟨⟨true,16593263⟩,⟨true,16528191⟩⟩,
        ⟨⟨false,1694737⟩,⟨false,1702855⟩⟩, ⟨⟨true,177508⟩,⟨true,176419⟩⟩,
        ⟨⟨false,18541⟩,⟨false,18787⟩⟩, ⟨⟨true,2072⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2476978591553⟩,⟨false,2477561296820⟩⟩,
        ⟨⟨true,202585576678⟩,⟨true,202381899664⟩⟩,
        ⟨⟨false,17978761763⟩,⟨false,18009821994⟩⟩, ⟨⟨true,1694923697⟩,⟨true,1690799981⟩⟩,
        ⟨⟨false,165329457⟩,⟨false,165853258⟩⟩, ⟨⟨true,16682143⟩,⟨true,16616767⟩⟩,
        ⟨⟨false,1704074⟩,⟨false,1712230⟩⟩, ⟨⟨true,178512⟩,⟨true,177411⟩⟩,
        ⟨⟨false,18648⟩,⟨false,18891⟩⟩, ⟨⟨true,2084⟩,⟨true,1927⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2824018132091⟩,⟨false,2824633354390⟩⟩, [
        ⟨⟨false,2814978861632⟩,⟨false,2815600899810⟩⟩,
        ⟨⟨true,207470470040⟩,⟨true,207244439619⟩⟩,
        ⟨⟨false,18014494739⟩,⟨false,18046415412⟩⟩, ⟨⟨true,1689363297⟩,⟨true,1685220465⟩⟩,
        ⟨⟨false,164544782⟩,⟨false,165067594⟩⟩, ⟨⟨true,16594986⟩,⟨true,16529836⟩⟩,
        ⟨⟨false,1694760⟩,⟨false,1702926⟩⟩, ⟨⟨true,177540⟩,⟨true,176403⟩⟩,
        ⟨⟨false,18525⟩,⟨false,18819⟩⟩, ⟨⟨true,2104⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2824018132091⟩,⟨false,2824633354390⟩⟩,
        ⟨⟨true,208316231199⟩,⟨true,208090117470⟩⟩,
        ⟨⟨false,18097073224⟩,⟨false,18129068472⟩⟩, ⟨⟨true,1697673750⟩,⟨true,1693516724⟩⟩,
        ⟨⟨false,165395456⟩,⟨false,165920441⟩⟩, ⟨⟨true,16683866⟩,⟨true,16618413⟩⟩,
        ⟨⟨false,1704097⟩,⟨false,1712301⟩⟩, ⟨⟨true,178544⟩,⟨true,177395⟩⟩,
        ⟨⟨false,18632⟩,⟨false,18923⟩⟩, ⟨⟨true,2116⟩,⟨true,1911⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3043379967744⟩,⟨false,3044016568175⟩⟩, [
        ⟨⟨false,3034314627615⟩,⟨false,3034958161668⟩⟩,
        ⟨⟨true,204654082918⟩,⟨true,204414147822⟩⟩,
        ⟨⟨false,18066313762⟩,⟨false,18098627247⟩⟩, ⟨⟨true,1688274412⟩,⟨true,1684118940⟩⟩,
        ⟨⟨false,164569354⟩,⟨false,165092612⟩⟩, ⟨⟨true,16594425⟩,⟨true,16529219⟩⟩,
        ⟨⟨false,1694755⟩,⟨false,1702969⟩⟩, ⟨⟨true,177556⟩,⟨true,176371⟩⟩,
        ⟨⟨false,18509⟩,⟨false,18851⟩⟩, ⟨⟨true,2120⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3043379967744⟩,⟨false,3044016568175⟩⟩,
        ⟨⟨true,205499294763⟩,⟨true,205259279645⟩⟩,
        ⟨⟨false,18148904613⟩,⟨false,18181292737⟩⟩, ⟨⟨true,1696584573⟩,⟨true,1692414903⟩⟩,
        ⟨⟨false,165420034⟩,⟨false,165945465⟩⟩, ⟨⟨true,16683304⟩,⟨true,16617796⟩⟩,
        ⟨⟨false,1704092⟩,⟨false,1712344⟩⟩, ⟨⟨true,178560⟩,⟨true,177363⟩⟩,
        ⟨⟨false,18616⟩,⟨false,18955⟩⟩, ⟨⟨true,2132⟩,⟨true,1879⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3177971898964⟩,⟨false,3178632563778⟩⟩, [
        ⟨⟨false,3168780573433⟩,⟨false,3169448478818⟩⟩,
        ⟨⟨true,198955995891⟩,⟨true,198707183431⟩⟩,
        ⟨⟨false,18317504504⟩,⟨false,18350492478⟩⟩, ⟨⟨true,1676793285⟩,⟨true,1672591131⟩⟩,
        ⟨⟨false,165111174⟩,⟨false,165637589⟩⟩, ⟨⟨true,16568154⟩,⟨true,16502715⟩⟩,
        ⟨⟨false,1696038⟩,⟨false,1704309⟩⟩, ⟨⟨true,177514⟩,⟨true,176281⟩⟩,
        ⟨⟨false,18493⟩,⟨false,18883⟩⟩, ⟨⟨true,2136⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3177971898964⟩,⟨false,3178632563778⟩⟩,
        ⟨⟨true,199795448147⟩,⟨true,199546563796⟩⟩,
        ⟨⟨false,18400367293⟩,⟨false,18433429754⟩⟩, ⟨⟨true,1685090266⟩,⟨true,1680873873⟩⟩,
        ⟨⟨false,165962512⟩,⟨false,166491100⟩⟩, ⟨⟨true,16656999⟩,⟨true,16591258⟩⟩,
        ⟨⟨false,1705380⟩,⟨false,1713684⟩⟩, ⟨⟨true,178518⟩,⟨true,177273⟩⟩,
        ⟨⟨false,18600⟩,⟨false,18987⟩⟩, ⟨⟨true,2148⟩,⟨true,1847⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3258134042881⟩,⟨false,3258815669662⟩⟩, [
        ⟨⟨false,3248731433965⟩,⟨false,3249420598408⟩⟩,
        ⟨⟨true,193192452852⟩,⟨true,192937849782⟩⟩,
        ⟨⟨false,18738811223⟩,⟨false,18772549973⟩⟩, ⟨⟨true,1645571154⟩,⟨true,1641292143⟩⟩,
        ⟨⟨false,167455471⟩,⟨false,167989696⟩⟩, ⟨⟨true,16389940⟩,⟨true,16323697⟩⟩,
        ⟨⟨false,1709729⟩,⟨false,1718110⟩⟩, ⟨⟨true,176472⟩,⟨true,175184⟩⟩,
        ⟨⟨false,18553⟩,⟨false,18991⟩⟩, ⟨⟨true,2151⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3258134042881⟩,⟨false,3258815669662⟩⟩,
        ⟨⟨true,194016248147⟩,⟨true,193761581868⟩⟩,
        ⟨⟨false,18822849830⟩,⟨false,18856663071⟩⟩, ⟨⟨true,1653778727⟩,⟨true,1649485409⟩⟩,
        ⟨⟨false,168313682⟩,⟨false,168850102⟩⟩, ⟨⟨true,16478250⟩,⟨true,16411704⟩⟩,
        ⟨⟨false,1719114⟩,⟨false,1727528⟩⟩, ⟨⟨true,177472⟩,⟨true,176173⟩⟩,
        ⟨⟨false,18660⟩,⟨false,19095⟩⟩, ⟨⟨true,2163⟩,⟨true,1814⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3304480006866⟩,⟨false,3305177648800⟩⟩, [
        ⟨⟨false,3294835085510⟩,⟨false,3295540477646⟩⟩,
        ⟨⟨true,188491132411⟩,⟨true,188232711573⟩⟩,
        ⟨⟨false,19221582339⟩,⟨false,19255996161⟩⟩, ⟨⟨true,1595645294⟩,⟨true,1591270018⟩⟩,
        ⟨⟨false,172654571⟩,⟨false,173201412⟩⟩, ⟨⟨true,15844885⟩,⟨true,15776951⟩⟩,
        ⟨⟨false,1767238⟩,⟨false,1775859⟩⟩, ⟨⟨true,170386⟩,⟨true,169026⟩⟩,
        ⟨⟨false,19181⟩,⟨false,19672⟩⟩, ⟨⟨true,2104⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3304480006866⟩,⟨false,3305177648800⟩⟩,
        ⟨⟨true,189289869369⟩,⟨true,189031391293⟩⟩,
        ⟨⟨false,19308230545⟩,⟨false,19342719502⟩⟩, ⟨⟨true,1603579240⟩,⟨true,1599189476⟩⟩,
        ⟨⟨false,173541659⟩,⟨false,174090731⟩⟩, ⟨⟨true,15930125⟩,⟨true,15861882⟩⟩,
        ⟨⟨false,1776949⟩,⟨false,1785607⟩⟩, ⟨⟨true,171351⟩,⟨true,169980⟩⟩,
        ⟨⟨false,19293⟩,⟨false,19780⟩⟩, ⟨⟨true,2116⟩,⟨true,1719⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3079285228470⟩,⟨false,3080589812036⟩⟩, [
        ⟨⟨false,3061938562290⟩,⟨false,3063250303494⟩⟩,
        ⟨⟨true,324645905254⟩,⟨true,324289940502⟩⟩,
        ⟨⟨false,34554727934⟩,⟨false,34617306509⟩⟩, ⟨⟨true,3713126197⟩,⟨true,3703613247⟩⟩,
        ⟨⟨false,399192386⟩,⟨false,400537937⟩⟩, ⟨⟨true,43440013⟩,⟨true,43257536⟩⟩,
        ⟨⟨false,4711301⟩,⟨false,4735412⟩⟩, ⟨⟨true,518716⟩,⟨true,515563⟩⟩,
        ⟨⟨false,56660⟩,⟨false,57092⟩⟩, ⟨⟨true,6327⟩,⟨true,6236⟩⟩,
        ⟨⟨false,668⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3079285228470⟩,⟨false,3080589812036⟩⟩,
        ⟨⟨true,326505839825⟩,⟨true,326149232672⟩⟩,
        ⟨⟨false,34755137166⟩,⟨false,34817945346⟩⟩, ⟨⟨true,3734886925⟩,⟨true,3725330798⟩⟩,
        ⟨⟨false,401557790⟩,⟨false,402910132⟩⟩, ⟨⟨true,43699862⟩,⟨true,43516399⟩⟩,
        ⟨⟨false,4739758⟩,⟨false,4764002⟩⟩, ⟨⟨true,521880⟩,⟨true,518704⟩⟩,
        ⟨⟨false,57008⟩,⟨false,57443⟩⟩, ⟨⟨true,6367⟩,⟨true,6276⟩⟩,
        ⟨⟨false,674⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4698428658522⟩,⟨false,4700304213883⟩⟩, [
        ⟨⟨false,4676248510801⟩,⟨false,4678134824939⟩⟩,
        ⟨⟨true,448807029070⟩,⟨true,448291654669⟩⟩,
        ⟨⟨false,44191956963⟩,⟨false,44276644055⟩⟩, ⟨⟨true,4472971301⟩,⟨true,4460898031⟩⟩,
        ⟨⟨false,459311545⟩,⟨false,460930441⟩⟩, ⟨⟨true,48285852⟩,⟨true,48075436⟩⟩,
        ⟨⟨false,5100724⟩,⟨false,5127640⟩⟩, ⟨⟨true,550729⟩,⟨true,547275⟩⟩,
        ⟨⟨false,59245⟩,⟨false,59741⟩⟩, ⟨⟨true,6567⟩,⟨true,6426⟩⟩,
        ⟨⟨false,664⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4698428658522⟩,⟨false,4700304213883⟩⟩,
        ⟨⟨true,451046916917⟩,⟨true,450530767254⟩⟩,
        ⟨⟨false,44422520123⟩,⟨false,44507482537⟩⟩, ⟨⟨true,4497155275⟩,⟨true,4485032173⟩⟩,
        ⟨⟨false,461872290⟩,⟨false,463498773⟩⟩, ⟨⟨true,48561699⟩,⟨true,48350216⟩⟩,
        ⟨⟨false,5130490⟩,⟨false,5157544⟩⟩, ⟨⟨true,554002⟩,⟨true,550523⟩⟩,
        ⟨⟨false,59599⟩,⟨false,60098⟩⟩, ⟨⟨true,6608⟩,⟨true,6467⟩⟩,
        ⟨⟨false,670⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5522061511420⟩,⟨false,5524169616903⟩⟩, [
        ⟨⟨false,5498923526523⟩,⟨false,5501043670185⟩⟩,
        ⟨⟨true,487907724228⟩,⟨true,487322004952⟩⟩,
        ⟨⟨false,46101778287⟩,⟨false,46193134304⟩⟩, ⟨⟨true,4569484510⟩,⟨true,4556898063⟩⟩,
        ⟨⟨false,464248866⟩,⟨false,465904156⟩⟩, ⟨⟨true,48547187⟩,⟨true,48334265⟩⟩,
        ⟨⟨false,5114495⟩,⟨false,5141609⟩⟩, ⟨⟨true,551505⟩,⟨true,547998⟩⟩,
        ⟨⟨false,59265⟩,⟨false,59809⟩⟩, ⟨⟨true,6599⟩,⟨true,6410⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5522061511420⟩,⟨false,5524169616903⟩⟩,
        ⟨⟨true,490195786647⟩,⟨true,489609264485⟩⟩,
        ⟨⟨false,46334817699⟩,⟨false,46426455506⟩⟩, ⟨⟨true,4593798932⟩,⟨true,4581162025⟩⟩,
        ⟨⟨false,466816524⟩,⟨false,468479456⟩⟩, ⟨⟨true,48823411⟩,⟨true,48609415⟩⟩,
        ⟨⟨false,5144282⟩,⟨false,5171534⟩⟩, ⟨⟨true,554780⟩,⟨true,551247⟩⟩,
        ⟨⟨false,59619⟩,⟨false,60166⟩⟩, ⟨⟨true,6640⟩,⟨true,6451⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5927378540235⟩,⟨false,5929572893208⟩⟩, [
        ⟨⟨false,5904161373183⟩,⟨false,5906367959321⟩⟩,
        ⟨⟨true,495152187564⟩,⟨true,494535497308⟩⟩,
        ⟨⟨false,46259256278⟩,⟨false,46351946957⟩⟩, ⟨⟨true,4573308456⟩,⟨true,4560672603⟩⟩,
        ⟨⟨false,464344180⟩,⟨false,466001261⟩⟩, ⟨⟨true,48549759⟩,⟨true,48336736⟩⟩,
        ⟨⟨false,5114542⟩,⟨false,5141704⟩⟩, ⟨⟨true,551537⟩,⟨true,547982⟩⟩,
        ⟨⟨false,59249⟩,⟨false,59841⟩⟩, ⟨⟨true,6631⟩,⟨true,6394⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5927378540235⟩,⟨false,5929572893208⟩⟩,
        ⟨⟨true,497442152413⟩,⟨true,496824654260⟩⟩,
        ⟨⟨false,46492343607⟩,⟨false,46585316466⟩⟩, ⟨⟨true,4597624147⟩,⟨true,4584937817⟩⟩,
        ⟨⟨false,466911871⟩,⟨false,468576596⟩⟩, ⟨⟨true,48825983⟩,⟨true,48611888⟩⟩,
        ⟨⟨false,5144329⟩,⟨false,5171629⟩⟩, ⟨⟨true,554812⟩,⟨true,551231⟩⟩,
        ⟨⟨false,59603⟩,⟨false,60198⟩⟩, ⟨⟨true,6672⟩,⟨true,6435⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6120331973821⟩,⟨false,6122568580125⟩⟩, [
        ⟨⟨false,6097093626282⟩,⟨false,6099342579346⟩⟩,
        ⟨⟨true,492829548595⟩,⟨true,492199003258⟩⟩,
        ⟨⟨false,46301328651⟩,⟨false,46394359421⟩⟩, ⟨⟨true,4572430586⟩,⟨true,4559784170⟩⟩,
        ⟨⟨false,464363950⟩,⟨false,466021404⟩⟩, ⟨⟨true,48549311⟩,⟨true,48336236⟩⟩,
        ⟨⟨false,5114534⟩,⟨false,5141744⟩⟩, ⟨⟨true,551554⟩,⟨true,547951⟩⟩,
        ⟨⟨false,59233⟩,⟨false,59873⟩⟩, ⟨⟨true,6648⟩,⟨true,6363⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6120331973821⟩,⟨false,6122568580125⟩⟩,
        ⟨⟨true,495119070505⟩,⟨true,494487719887⟩⟩,
        ⟨⟨false,46534425955⟩,⟨false,46627738911⟩⟩, ⟨⟨true,4596746038⟩,⟨true,4584049148⟩⟩,
        ⟨⟨false,466931648⟩,⟨false,468596746⟩⟩, ⟨⟨true,48825535⟩,⟨true,48611388⟩⟩,
        ⟨⟨false,5144321⟩,⟨false,5171669⟩⟩, ⟨⟨true,554829⟩,⟨true,551200⟩⟩,
        ⟨⟨false,59587⟩,⟨false,60230⟩⟩, ⟨⟨true,6689⟩,⟨true,6404⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6209191058392⟩,⟨false,6211456334054⟩⟩, [
        ⟨⟨false,6185870020593⟩,⟨false,6188147869815⟩⟩,
        ⟨⟨true,489081621159⟩,⟨true,488444695337⟩⟩,
        ⟨⟨false,46466143188⟩,⟨false,46559673793⟩⟩, ⟨⟨true,4564900232⟩,⟨true,4552221987⟩⟩,
        ⟨⟨false,464719928⟩,⟨false,466379507⟩⟩, ⟨⟨true,48531989⟩,⟨true,48318748⟩⟩,
        ⟨⟨false,5115377⟩,⟨false,5142642⟩⟩, ⟨⟨true,551534⟩,⟨true,547881⟩⟩,
        ⟨⟨false,59217⟩,⟨false,59905⟩⟩, ⟨⟨true,6664⟩,⟨true,6331⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6209191058392⟩,⟨false,6211456334054⟩⟩,
        ⟨⟨true,491367365352⟩,⟨true,490729639079⟩⟩,
        ⟨⟨false,46699419167⟩,⟨false,46793231867⟩⟩, ⟨⟨true,4589206987⟩,⟨true,4576478247⟩⟩,
        ⟨⟨false,467288060⟩,⟨false,468955284⟩⟩, ⟨⟨true,48808193⟩,⟨true,48593877⟩⟩,
        ⟨⟨false,5145165⟩,⟨false,5172568⟩⟩, ⟨⟨true,554809⟩,⟨true,551130⟩⟩,
        ⟨⟨false,59571⟩,⟨false,60262⟩⟩, ⟨⟨true,6705⟩,⟨true,6372⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6248779050203⟩,⟨false,6251061277515⟩⟩, [
        ⟨⟨false,6225351999288⟩,⟨false,6227646959354⟩⟩,
        ⟨⟨true,486213044961⟩,⟨true,485573070414⟩⟩,
        ⟨⟨false,46677503416⟩,⟨false,46771447786⟩⟩, ⟨⟨true,4549105923⟩,⟨true,4536384264⟩⟩,
        ⟨⟨false,465916497⟩,⟨false,467580257⟩⟩, ⟨⟨true,48440162⟩,⟨true,48226483⟩⟩,
        ⟨⟨false,5122493⟩,⟨false,5149842⟩⟩, ⟨⟨true,550995⟩,⟨true,547294⟩⟩,
        ⟨⟨false,59237⟩,⟨false,59973⟩⟩, ⟨⟨true,6680⟩,⟨true,6299⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6248779050203⟩,⟨false,6251061277515⟩⟩,
        ⟨⟨true,488490867301⟩,⟨true,487850096967⟩⟩,
        ⟨⟨false,46911379561⟩,⟨false,47005606145⟩⟩, ⟨⟨true,4573366604⟩,⟨true,4560594409⟩⟩,
        ⟨⟨false,468488208⟩,⟨false,470159624⟩⟩, ⟨⟨true,48716085⟩,⟨true,48501329⟩⟩,
        ⟨⟨false,5152303⟩,⟨false,5179787⟩⟩, ⟨⟨true,554270⟩,⟨true,550541⟩⟩,
        ⟨⟨false,59591⟩,⟨false,60330⟩⟩, ⟨⟨true,6721⟩,⟨true,6340⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6265841340219⟩,⟨false,6268132707378⟩⟩, [
        ⟨⟨false,6242322669322⟩,⟨false,6244626849134⟩⟩,
        ⟨⟨true,484459284412⟩,⟨true,483817639123⟩⟩,
        ⟨⟨false,46860019726⟩,⟨false,46954238645⟩⟩, ⟨⟨true,4529975660⟩,⟨true,4517213313⟩⟩,
        ⟨⟨false,467935974⟩,⟨false,469605199⟩⟩, ⟨⟨true,48225483⟩,⟨true,48011085⟩⟩,
        ⟨⟨false,5145450⟩,⟨false,5172933⟩⟩, ⟨⟨true,548544⟩,⟨true,544781⟩⟩,
        ⟨⟨false,59484⟩,⟨false,60268⟩⟩, ⟨⟨true,6676⟩,⟨true,6247⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6265841340219⟩,⟨false,6268132707378⟩⟩,
        ⟨⟨true,486727502810⟩,⟨true,486085065151⟩⟩,
        ⟨⟨false,47094909666⟩,⟨false,47189411183⟩⟩, ⟨⟨true,4554128557⟩,⟨true,4541315577⟩⟩,
        ⟨⟨false,470519222⟩,⟨false,472196124⟩⟩, ⟨⟨true,48500164⟩,⟨true,48284684⟩⟩,
        ⟨⟨false,5175397⟩,⟨false,5203014⟩⟩, ⟨⟨true,551801⟩,⟨true,548016⟩⟩,
        ⟨⟨false,59838⟩,⟨false,60625⟩⟩, ⟨⟨true,6717⟩,⟨true,6288⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,549755813888⟩,⟨true,539183586698⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,549755813888⟩,⟨true,539183586698⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z26B0
