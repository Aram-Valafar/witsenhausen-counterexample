import Discharge.CalEarly.P2Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z27B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z27D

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

private def midA : Iv := ⟨⟨false,14651414863112⟩,⟨false,14653494119179⟩⟩
private def halfA : Iv := ⟨⟨false,3795773153138⟩,⟨false,3795821118001⟩⟩
private def midB : Iv := ⟨⟨false,22455169011772⟩,⟨false,22457364371166⟩⟩
private def halfB : Iv := ⟨⟨false,4007980995518⟩,⟨false,4008049133991⟩⟩
private def midDiff : Iv := ⟨⟨true,7803870251989⟩,⟨true,7803754148659⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886634519240⟩,⟨true,3886574937342⟩⟩,
    ⟨⟨false,129396659979⟩,⟨false,129397090391⟩⟩, ⟨⟨false,816804198⟩,⟨false,816902260⟩⟩,
    ⟨⟨true,15736197⟩,⟨true,15735166⟩⟩, ⟨⟨true,772371⟩,⟨true,772302⟩⟩,
    ⟨⟨false,15021⟩,⟨false,15027⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886573111563⟩,⟨false,3886636377508⟩⟩,
    ⟨⟨false,131944335598⟩,⟨false,131945332174⟩⟩, ⟨⟨false,1169512260⟩,⟨false,1169610116⟩⟩,
    ⟨⟨true,13626050⟩,⟨true,13625911⟩⟩, ⟨⟨true,1038080⟩,⟨true,1037980⟩⟩,
    ⟨⟨false,10976⟩,⟨false,10980⟩⟩, ⟨⟨false,1340⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1150444740834⟩,⟨false,1150770303359⟩⟩, [
        ⟨⟨false,1144264621897⟩,⟨false,1144593829534⟩⟩,
        ⟨⟨true,118428953975⟩,⟨true,118324619980⟩⟩,
        ⟨⟨false,12313172691⟩,⟨false,12331893813⟩⟩, ⟨⟨true,1292075873⟩,⟨true,1289234889⟩⟩,
        ⟨⟨false,135789543⟩,⟨false,136187633⟩⟩, ⟨⟨true,14436803⟩,⟨true,14383500⟩⟩,
        ⟨⟨false,1531812⟩,⟨false,1538771⟩⟩, ⟨⟨true,164875⟩,⟨true,163957⟩⟩,
        ⟨⟨false,17620⟩,⟨false,17766⟩⟩, ⟨⟨true,1941⟩,⟨true,1883⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1150444740834⟩,⟨false,1150770303359⟩⟩,
        ⟨⟨true,119076117725⟩,⟨true,118971720477⟩⟩,
        ⟨⟨false,12381331019⟩,⟨false,12400108537⟩⟩, ⟨⟨true,1299307309⟩,⟨true,1296454777⟩⟩,
        ⟨⟨false,136558478⟩,⟨false,136958417⟩⟩, ⟨⟨true,14519389⟩,⟨true,14465809⟩⟩,
        ⟨⟨false,1540662⟩,⟨false,1547664⟩⟩, ⟨⟨true,165836⟩,⟨true,164915⟩⟩,
        ⟨⟨false,17727⟩,⟨false,17869⟩⟩, ⟨⟨true,1954⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1945312591630⟩,⟨false,1945812489254⟩⟩, [
        ⟨⟨false,1936891105496⟩,⟨false,1937396751399⟩⟩,
        ⟨⟨true,177648482238⟩,⟨true,177481889324⟩⟩,
        ⟨⟨false,16782797283⟩,⟨false,16810291775⟩⟩, ⟨⟨true,1634738545⟩,⟨true,1630888779⟩⟩,
        ⟨⟨false,162191456⟩,⟨false,162695741⟩⟩, ⟨⟨true,16508433⟩,⟨true,16444450⟩⟩,
        ⟨⟨false,1694178⟩,⟨false,1702202⟩⟩, ⟨⟨true,177892⟩,⟨true,176843⟩⟩,
        ⟨⟨false,18631⟩,⟨false,18831⟩⟩, ⟨⟨true,2050⟩,⟨true,1942⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1945312591630⟩,⟨false,1945812489254⟩⟩,
        ⟨⟨true,178466989298⟩,⟨true,178300321683⟩⟩,
        ⟨⟨false,16864195913⟩,⟨false,16891761944⟩⟩, ⟨⟨true,1643005935⟩,⟨true,1639142246⟩⟩,
        ⟨⟨false,163041830⟩,⟨false,163548248⟩⟩, ⟨⟨true,16597524⟩,⟨true,16533227⟩⟩,
        ⟨⟨false,1703546⟩,⟨false,1711618⟩⟩, ⟨⟨true,178894⟩,⟨true,177843⟩⟩,
        ⟨⟨false,18741⟩,⟨false,18939⟩⟩, ⟨⟨true,2063⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2478421349643⟩,⟨false,2479004545643⟩⟩, [
        ⟨⟨false,2469424420032⟩,⟨false,2470014270017⟩⟩,
        ⟨⟨true,202003721982⟩,⟨true,201799989655⟩⟩,
        ⟨⟨false,17930317372⟩,⟨false,17961341572⟩⟩, ⟨⟨true,1690743620⟩,⟨true,1686626768⟩⟩,
        ⟨⟨false,164966779⟩,⟨false,165489615⟩⟩, ⟨⟨true,16650784⟩,⟨true,16585542⟩⟩,
        ⟨⟨false,1701459⟩,⟨false,1709601⟩⟩, ⟨⟨true,178303⟩,⟨true,177202⟩⟩,
        ⟨⟨false,18631⟩,⟨false,18879⟩⟩, ⟨⟨true,2082⟩,⟨true,1926⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2478421349643⟩,⟨false,2479004545643⟩⟩,
        ⟨⟨true,202850185549⟩,⟨true,202646372406⟩⟩,
        ⟨⟨false,18013107728⟩,⟨false,18044206442⟩⟩, ⟨⟨true,1699082067⟩,⟨true,1694950994⟩⟩,
        ⟨⟨false,165820812⟩,⟨false,166345809⟩⟩, ⟨⟨true,16740067⟩,⟨true,16674513⟩⟩,
        ⟨⟨false,1710839⟩,⟨false,1719026⟩⟩, ⟨⟨true,179306⟩,⟨true,178203⟩⟩,
        ⟨⟨false,18741⟩,⟨false,18987⟩⟩, ⟨⟨true,2095⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2825500384797⟩,⟨false,2826116123429⟩⟩, [
        ⟨⟨false,2816443668447⟩,⟨false,2817066227148⟩⟩,
        ⟨⟨true,207752779400⟩,⟨true,207526612509⟩⟩,
        ⟨⟨false,18049239384⟩,⟨false,18081200819⟩⟩, ⟨⟨true,1693512893⟩,⟨true,1689362591⟩⟩,
        ⟨⟨false,165033364⟩,⟨false,165557389⟩⟩, ⟨⟨true,16652525⟩,⟨true,16587206⟩⟩,
        ⟨⟨false,1701482⟩,⟨false,1709672⟩⟩, ⟨⟨true,178335⟩,⟨true,177186⟩⟩,
        ⟨⟨false,18615⟩,⟨false,18911⟩⟩, ⟨⟨true,2114⟩,⟨true,1910⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2825500384797⟩,⟨false,2826116123429⟩⟩,
        ⟨⟨true,208600620931⟩,⟨true,208374370252⟩⟩,
        ⟨⟨false,18132063210⟩,⟨false,18164099406⟩⟩, ⟨⟨true,1701852196⟩,⟨true,1697687657⟩⟩,
        ⟨⟨false,165887420⟩,⟨false,166413607⟩⟩, ⟨⟨true,16741808⟩,⟨true,16676177⟩⟩,
        ⟨⟨false,1710862⟩,⟨false,1719097⟩⟩, ⟨⟨true,179338⟩,⟨true,178187⟩⟩,
        ⟨⟨false,18725⟩,⟨false,19019⟩⟩, ⟨⟨true,2127⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3044840630801⟩,⟨false,3045477759819⟩⟩, [
        ⟨⟨false,3035758002140⟩,⟨false,3036402068182⟩⟩,
        ⟨⟨true,204948693586⟩,⟨true,204708625658⟩⟩,
        ⟨⟨false,18100745173⟩,⟨false,18133098152⟩⟩, ⟨⟨true,1692432596⟩,⟨true,1688269719⟩⟩,
        ⟨⟨false,165057695⟩,⟨false,165582164⟩⟩, ⟨⟨true,16651970⟩,⟨true,16586597⟩⟩,
        ⟨⟨false,1701477⟩,⟨false,1709715⟩⟩, ⟨⟨true,178351⟩,⟨true,177154⟩⟩,
        ⟨⟨false,18599⟩,⟨false,18943⟩⟩, ⟨⟨true,2130⟩,⟨true,1878⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3044840630801⟩,⟨false,3045477759819⟩⟩,
        ⟨⟨true,205795990118⟩,⟨true,205555841675⟩⟩,
        ⟨⟨false,18183581249⟩,⟨false,18216009045⟩⟩, ⟨⟨true,1700771609⟩,⟨true,1696594493⟩⟩,
        ⟨⟨false,165911757⟩,⟨false,166438389⟩⟩, ⟨⟨true,16741253⟩,⟨true,16675567⟩⟩,
        ⟨⟨false,1710857⟩,⟨false,1719140⟩⟩, ⟨⟨true,179354⟩,⟨true,178155⟩⟩,
        ⟨⟨false,18709⟩,⟨false,19051⟩⟩, ⟨⟨true,2143⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3179390458877⟩,⟨false,3180051654226⟩⟩, [
        ⟨⟨false,3170182194893⟩,⟨false,3170850633644⟩⟩,
        ⟨⟨true,199259701349⟩,⟨true,199010760976⟩⟩,
        ⟨⟨false,18351237630⟩,⟨false,18384263810⟩⟩, ⟨⟨true,1680996013⟩,⟨true,1676786584⟩⟩,
        ⟨⟨false,165596854⟩,⟨false,166124467⟩⟩, ⟨⟨true,16625855⟩,⟨true,16560250⟩⟩,
        ⟨⟨false,1702752⟩,⟨false,1711046⟩⟩, ⟨⟨true,178309⟩,⟨true,177064⟩⟩,
        ⟨⟨false,18583⟩,⟨false,18975⟩⟩, ⟨⟨true,2146⟩,⟨true,1846⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3179390458877⟩,⟨false,3180051654226⟩⟩,
        ⟨⟨true,200101260621⟩,⟨true,199852247851⟩⟩,
        ⟨⟨false,18434344305⟩,⟨false,18467445157⟩⟩, ⟨⟨true,1689321921⟩,⟨true,1685098218⟩⟩,
        ⟨⟨false,166451565⟩,⟨false,166981343⟩⟩, ⟨⟨true,16715104⟩,⟨true,16649186⟩⟩,
        ⟨⟨false,1712133⟩,⟨false,1720476⟩⟩, ⟨⟨true,179312⟩,⟨true,178065⟩⟩,
        ⟨⟨false,18693⟩,⟨false,19083⟩⟩, ⟨⟨true,2159⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3259510165408⟩,⟨false,3260192317657⟩⟩, [
        ⟨⟨false,3250091041637⟩,⟨false,3250780733946⟩⟩,
        ⟨⟨true,193503509047⟩,⟨true,193248782874⟩⟩,
        ⟨⟨false,18771700180⟩,⟨false,18805475954⟩⟩, ⟨⟨true,1649858536⟩,⟨true,1645572427⟩⟩,
        ⟨⟨false,167933178⟩,⟨false,168468582⟩⟩, ⟨⟨true,16448364⟩,⟨true,16381962⟩⟩,
        ⟨⟨false,1716379⟩,⟨false,1724783⟩⟩, ⟨⟨true,177273⟩,⟨true,175974⟩⟩,
        ⟨⟨false,18643⟩,⟨false,19083⟩⟩, ⟨⟨true,2161⟩,⟨true,1813⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3259510165408⟩,⟨false,3260192317657⟩⟩,
        ⟨⟨true,194329453829⟩,⟨true,194074663927⟩⟩,
        ⟨⟨false,18855978677⟩,⟨false,18889829121⟩⟩, ⟨⟨true,1658095400⟩,⟨true,1653794950⟩⟩,
        ⟨⟨false,168794732⟩,⟨false,169332318⟩⟩, ⟨⟨true,16537086⟩,⟨true,16470363⟩⟩,
        ⟨⟨false,1725802⟩,⟨false,1734257⟩⟩, ⟨⟨true,178272⟩,⟨true,176971⟩⟩,
        ⟨⟨false,18753⟩,⟨false,19191⟩⟩, ⟨⟨true,2174⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3305821456135⟩,⟨false,3306519615265⟩⟩, [
        ⟨⟨false,3296160453174⟩,⟨false,3296866364597⟩⟩,
        ⟨⟨true,188808149911⟩,⟨true,188549610110⟩⟩,
        ⟨⟨false,19253609276⟩,⟨false,19288059066⟩⟩, ⟨⟨true,1600047272⟩,⟨true,1595665103⟩⟩,
        ⟨⟨false,173117734⟩,⟨false,173665720⟩⟩, ⟨⟨true,15905101⟩,⟨true,15837014⟩⟩,
        ⟨⟨false,1773669⟩,⟨false,1782312⟩⟩, ⟨⟨true,171213⟩,⟨true,169842⟩⟩,
        ⟨⟨false,19269⟩,⟨false,19759⟩⟩, ⟨⟨true,2114⟩,⟨true,1718⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3305821456135⟩,⟨false,3306519615265⟩⟩,
        ⟨⟨true,189609093934⟩,⟨true,189350496371⟩⟩,
        ⟨⟨false,19340490061⟩,⟨false,19375015171⟩⟩, ⟨⟨true,1608011417⟩,⟨true,1603614718⟩⟩,
        ⟨⟨false,174008054⟩,⟨false,174558259⟩⟩, ⟨⟨true,15990771⟩,⟨true,15922356⟩⟩,
        ⟨⟨false,1783419⟩,⟨false,1792117⟩⟩, ⟨⟨true,172175⟩,⟨true,170803⟩⟩,
        ⟨⟨false,19383⟩,⟨false,19872⟩⟩, ⟨⟨true,2127⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3082016890734⟩,⟨false,3083322961297⟩⟩, [
        ⟨⟨false,3064671549973⟩,⟨false,3065984728327⟩⟩,
        ⟨⟨true,324777882930⟩,⟨true,324422121628⟩⟩,
        ⟨⟨false,34552268612⟩,⟨false,34614767452⟩⟩, ⟨⟨true,3711093685⟩,⟨true,3701597864⟩⟩,
        ⟨⟨false,398788469⟩,⟨false,400130970⟩⟩, ⟨⟨true,43375731⟩,⟨true,43193743⟩⟩,
        ⟨⟨false,4702192⟩,⟨false,4726231⟩⟩, ⟨⟨true,517477⟩,⟨true,514332⟩⟩,
        ⟨⟨false,56498⟩,⟨false,56928⟩⟩, ⟨⟨true,6305⟩,⟨true,6217⟩⟩,
        ⟨⟨false,666⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3082016890734⟩,⟨false,3083322961297⟩⟩,
        ⟨⟨true,326636798960⟩,⟨true,326280392336⟩⟩,
        ⟨⟨false,34752474016⟩,⟨false,34815202379⟩⟩, ⟨⟨true,3732822206⟩,⟨true,3723283270⟩⟩,
        ⟨⟨false,401149288⟩,⟨false,402498566⟩⟩, ⟨⟨true,43634958⟩,⟨true,43451986⟩⟩,
        ⟨⟨false,4730570⟩,⟨false,4754741⟩⟩, ⟨⟨true,520626⟩,⟨true,517465⟩⟩,
        ⟨⟨false,56846⟩,⟨false,57277⟩⟩, ⟨⟨true,6344⟩,⟨true,6253⟩⟩,
        ⟨⟨false,671⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4702200084296⟩,⟨false,4704077676191⟩⟩, [
        ⟨⟨false,4680024604124⟩,⟨false,4681912884404⟩⟩,
        ⟨⟨true,448935336631⟩,⟨true,448420333947⟩⟩,
        ⟨⟨false,44182883691⟩,⟨false,44267450836⟩⟩, ⟨⟨true,4469925516⟩,⟨true,4457875612⟩⟩,
        ⟨⟨false,458789751⟩,⟨false,460404781⟩⟩, ⟨⟨true,48209034⟩,⟨true,47999209⟩⟩,
        ⟨⟨false,5090372⟩,⟨false,5117205⟩⟩, ⟨⟨true,549367⟩,⟨true,545920⟩⟩,
        ⟨⟨false,59071⟩,⟨false,59564⟩⟩, ⟨⟨true,6545⟩,⟨true,6407⟩⟩,
        ⟨⟨false,662⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4702200084296⟩,⟨false,4704077676191⟩⟩,
        ⟨⟨true,451173699690⟩,⟨true,450657918037⟩⟩,
        ⟨⟨false,44413183744⟩,⟨false,44498026086⟩⟩, ⟨⟨true,4494071016⟩,⟨true,4481971357⟩⟩,
        ⟨⟨false,461345286⟩,⟨false,462967887⟩⟩, ⟨⟨true,48484201⟩,⟨true,48273306⟩⟩,
        ⟨⟨false,5120052⟩,⟨false,5147023⟩⟩, ⟨⟨true,552625⟩,⟨true,549159⟩⟩,
        ⟨⟨false,59427⟩,⟨false,59923⟩⟩, ⟨⟨true,6585⟩,⟨true,6443⟩⟩,
        ⟨⟨false,667⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5526157398230⟩,⟨false,5528267729918⟩⟩, [
        ⟨⟨false,5503025752476⟩,⟨false,5505148044449⟩⟩,
        ⟨⟨true,488008361732⟩,⟨true,487423123254⟩⟩,
        ⟨⟨false,46089382257⟩,⟨false,46180601605⟩⟩, ⟨⟨true,4566175792⟩,⟨true,4553614443⟩⟩,
        ⟨⟨false,463708979⟩,⟨false,465360255⟩⟩, ⟨⟨true,48469172⟩,⟨true,48256854⟩⟩,
        ⟨⟨false,5104067⟩,⟨false,5131097⟩⟩, ⟨⟨true,550140⟩,⟨true,546636⟩⟩,
        ⟨⟨false,59091⟩,⟨false,59632⟩⟩, ⟨⟨true,6577⟩,⟨true,6391⟩⟩,
        ⟨⟨false,646⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5526157398230⟩,⟨false,5528267729918⟩⟩,
        ⟨⟨true,490294768256⟩,⟨true,489708723040⟩⟩,
        ⟨⟨false,46322149472⟩,⟨false,46413650480⟩⟩, ⟨⟨true,4590451142⟩,⟨true,4577839412⟩⟩,
        ⟨⟨false,466271390⟩,⟨false,467930289⟩⟩, ⟨⟨true,48744716⟩,⟨true,48531320⟩⟩,
        ⟨⟨false,5133769⟩,⟨false,5160936⟩⟩, ⟨⟨true,553398⟩,⟨true,549876⟩⟩,
        ⟨⟨false,59447⟩,⟨false,59991⟩⟩, ⟨⟨true,6617⟩,⟨true,6427⟩⟩,
        ⟨⟨false,651⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5931532153029⟩,⟨false,5933728795220⟩⟩, [
        ⟨⟨false,5908321696834⟩,⟨false,5910530492247⟩⟩,
        ⟨⟨true,495232367143⟩,⟨true,494616220355⟩⟩,
        ⟨⟨false,46246121731⟩,⟨false,46338670435⟩⟩, ⟨⟨true,4569975093⟩,⟨true,4557364613⟩⟩,
        ⟨⟨false,463803509⟩,⟨false,465456566⟩⟩, ⟨⟨true,48471719⟩,⟨true,48259303⟩⟩,
        ⟨⟨false,5104114⟩,⟨false,5131192⟩⟩, ⟨⟨true,550172⟩,⟨true,546620⟩⟩,
        ⟨⟨false,59075⟩,⟨false,59664⟩⟩, ⟨⟨true,6609⟩,⟨true,6375⟩⟩,
        ⟨⟨false,630⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5931532153029⟩,⟨false,5933728795220⟩⟩,
        ⟨⟨true,497520663840⟩,⟨true,496903705304⟩⟩,
        ⟨⟨false,46478936474⟩,⟨false,46571767216⟩⟩, ⟨⟨true,4594251698⟩,⟨true,4581590823⟩⟩,
        ⟨⟨false,466365954⟩,⟨false,468026633⟩⟩, ⟨⟨true,48747264⟩,⟨true,48533770⟩⟩,
        ⟨⟨false,5133816⟩,⟨false,5161031⟩⟩, ⟨⟨true,553430⟩,⟨true,549860⟩⟩,
        ⟨⟨false,59431⟩,⟨false,60023⟩⟩, ⟨⟨true,6649⟩,⟨true,6411⟩⟩,
        ⟨⟨false,635⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6124463902692⟩,⟨false,6126702818361⟩⟩, [
        ⟨⟨false,6101232142933⟩,⟨false,6103483325655⟩⟩,
        ⟨⟨true,492899632971⟩,⟨true,492269664493⟩⟩,
        ⟨⟨false,46288439975⟩,⟨false,46381328778⟩⟩, ⟨⟨true,4569090498⟩,⟨true,4556469427⟩⟩,
        ⟨⟨false,463823469⟩,⟨false,465476900⟩⟩, ⟨⟨true,48471267⟩,⟨true,48258796⟩⟩,
        ⟨⟨false,5104106⟩,⟨false,5131232⟩⟩, ⟨⟨true,550189⟩,⟨true,546589⟩⟩,
        ⟨⟨false,59059⟩,⟨false,59696⟩⟩, ⟨⟨true,6626⟩,⟨true,6344⟩⟩,
        ⟨⟨false,614⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6124463902692⟩,⟨false,6126702818361⟩⟩,
        ⟨⟨true,495187483356⟩,⟨true,494556705751⟩⟩,
        ⟨⟨false,46521264787⟩,⟨false,46614435637⟩⟩, ⟨⟨true,4593366866⟩,⟨true,4580695395⟩⟩,
        ⟨⟨false,466385920⟩,⟨false,468046972⟩⟩, ⟨⟨true,48746812⟩,⟨true,48533263⟩⟩,
        ⟨⟨false,5133808⟩,⟨false,5161071⟩⟩, ⟨⟨true,553447⟩,⟨true,549829⟩⟩,
        ⟨⟨false,59415⟩,⟨false,60055⟩⟩, ⟨⟨true,6666⟩,⟨true,6380⟩⟩,
        ⟨⟨false,619⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6213290068127⟩,⟨false,6215557654753⟩⟩, [
        ⟨⟨false,6189975444954⟩,⟨false,6192255525049⟩⟩,
        ⟨⟨true,489148273685⟩,⟨true,488511941754⟩⟩,
        ⟨⟨false,46453601165⟩,⟨false,46546989119⟩⟩, ⟨⟨true,4561535996⟩,⟨true,4548883109⟩⟩,
        ⟨⟨false,464180956⟩,⟨false,465836516⟩⟩, ⟨⟨true,48453857⟩,⟨true,48241218⟩⟩,
        ⟨⟨false,5104955⟩,⟨false,5132134⟩⟩, ⟨⟨true,550167⟩,⟨true,546519⟩⟩,
        ⟨⟨false,59043⟩,⟨false,59728⟩⟩, ⟨⟨true,6642⟩,⟨true,6312⟩⟩,
        ⟨⟨false,598⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6213290068127⟩,⟨false,6215557654753⟩⟩,
        ⟨⟨true,491432334272⟩,⟨true,490795198039⟩⟩,
        ⟨⟨false,46686605409⟩,⟨false,46780275312⟩⟩, ⟨⟨true,4585803617⟩,⟨true,4573100318⟩⟩,
        ⟨⟨false,466743846⟩,⟨false,468407026⟩⟩, ⟨⟨true,48729376⟩,⟨true,48515663⟩⟩,
        ⟨⟨false,5134658⟩,⟨false,5161974⟩⟩, ⟨⟨true,553425⟩,⟨true,549759⟩⟩,
        ⟨⟨false,59399⟩,⟨false,60087⟩⟩, ⟨⟨true,6682⟩,⟨true,6348⟩⟩,
        ⟨⟨false,603⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6252853047059⟩,⟨false,6255137580405⟩⟩, [
        ⟨⟨false,6229432319750⟩,⟨false,6231729505292⟩⟩,
        ⟨⟨true,486279343467⟩,⟨true,485639970816⟩⟩,
        ⟨⟨false,46665143640⟩,⟨false,46758944506⟩⟩, ⟨⟨true,4545716707⟩,⟨true,4533020468⟩⟩,
        ⟨⟨false,465380256⟩,⟨false,467039997⟩⟩, ⟨⟨true,48361759⟩,⟨true,48148678⟩⟩,
        ⟨⟨false,5112097⟩,⟨false,5139357⟩⟩, ⟨⟨true,549628⟩,⟨true,545929⟩⟩,
        ⟨⟨false,59063⟩,⟨false,59796⟩⟩, ⟨⟨true,6658⟩,⟨true,6280⟩⟩,
        ⟨⟨false,582⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6252853047059⟩,⟨false,6255137580405⟩⟩,
        ⟨⟨true,488555469710⟩,⟨true,487915297393⟩⟩,
        ⟨⟨false,46898749423⟩,⟨false,46992832345⟩⟩, ⟨⟨true,4569938119⟩,⟨true,4557191431⟩⟩,
        ⟨⟨false,467946737⟩,⟨false,469614106⟩⟩, ⟨⟨true,48636993⟩,⟨true,48422840⟩⟩,
        ⟨⟨false,5141822⟩,⟨false,5169222⟩⟩, ⟨⟨true,552884⟩,⟨true,549167⟩⟩,
        ⟨⟨false,59419⟩,⟨false,60155⟩⟩, ⟨⟨true,6698⟩,⟨true,6316⟩⟩,
        ⟨⟨false,587⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6269900041190⟩,⟨false,6272193708831⟩⟩, [
        ⟨⟨false,6246387678021⟩,⟨false,6248694077407⟩⟩,
        ⟨⟨true,484526215090⟩,⟨true,483885175277⟩⟩,
        ⟨⟨false,46847691776⟩,⟨false,46941766524⟩⟩, ⟨⟨true,4526573015⟩,⟨true,4513836166⟩⟩,
        ⟨⟨false,467402201⟩,⟨false,469067404⟩⟩, ⟨⟨true,48146705⟩,⟨true,47932906⟩⟩,
        ⟨⟨false,5135108⟩,⟨false,5162498⟩⟩, ⟨⟨true,547168⟩,⟨true,543412⟩⟩,
        ⟨⟨false,59310⟩,⟨false,60091⟩⟩, ⟨⟨true,6654⟩,⟨true,6228⟩⟩,
        ⟨⟨false,566⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6269900041190⟩,⟨false,6272193708831⟩⟩,
        ⟨⟨true,486792730659⟩,⟨true,486150894584⟩⟩,
        ⟨⟨false,47082312590⟩,⟨false,47176669784⟩⟩, ⟨⟨true,4550686457⟩,⟨true,4537899066⟩⟩,
        ⟨⟨false,469980246⟩,⟨false,471653092⟩⟩, ⟨⟨true,48420693⟩,⟨true,48205821⟩⟩,
        ⟨⟨false,5164968⟩,⟨false,5192498⟩⟩, ⟨⟨true,550412⟩,⟨true,546634⟩⟩,
        ⟨⟨false,59666⟩,⟨false,60451⟩⟩, ⟨⟨true,6694⟩,⟨true,6264⟩⟩,
        ⟨⟨false,571⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,518039132318⟩,⟨true,507466905127⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,518039132318⟩,⟨true,507466905127⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z27B1
