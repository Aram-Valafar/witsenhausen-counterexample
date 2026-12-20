import Discharge.CalEarly.P2Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z0B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z0D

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

private def midA : Iv := ⟨⟨false,14537232263471⟩,⟨false,14539312943552⟩⟩
private def halfA : Iv := ⟨⟨false,3793177048559⟩,⟨false,3793225352417⟩⟩
private def midB : Iv := ⟨⟨false,22334675651132⟩,⟨false,22336873040429⟩⟩
private def halfB : Iv := ⟨⟨false,4004266339097⟩,⟨false,4004334744465⟩⟩
private def midDiff : Iv := ⟨⟨true,7797560096879⟩,⟨true,7797443387658⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883364405913⟩,⟨true,3883305077681⟩⟩,
    ⟨⟨false,129373948871⟩,⟨false,129374387085⟩⟩, ⟨⟨false,811407260⟩,⟨false,811505466⟩⟩,
    ⟨⟨true,15792729⟩,⟨true,15791686⟩⟩, ⟨⟨true,768876⟩,⟨true,768806⟩⟩,
    ⟨⟨false,15116⟩,⟨false,15122⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883301209096⟩,⟨false,3883368307070⟩⟩,
    ⟨⟨false,131890577507⟩,⟨false,131891582602⟩⟩, ⟨⟨false,1164146867⟩,⟨false,1164244859⟩⟩,
    ⟨⟨true,13633600⟩,⟨true,13633448⟩⟩, ⟨⟨true,1033025⟩,⟨true,1032924⟩⟩,
    ⟨⟨false,11018⟩,⟨false,11022⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1135019524068⟩,⟨false,1135339694925⟩⟩, [
        ⟨⟨false,1128931430098⟩,⟨false,1129255182631⟩⟩,
        ⟨⟨true,116753183738⟩,⟨true,116650716358⟩⟩,
        ⟨⟨false,12129916287⟩,⟨false,12148289643⟩⟩, ⟨⟨true,1271898149⟩,⟨true,1269111642⟩⟩,
        ⟨⟨false,133572930⟩,⟨false,133963148⟩⟩, ⟨⟨true,14190786⟩,⟨true,14138560⟩⟩,
        ⟨⟨false,1504662⟩,⟨false,1511475⟩⟩, ⟨⟨true,161838⟩,⟨true,160938⟩⟩,
        ⟨⟨false,17283⟩,⟨false,17426⟩⟩, ⟨⟨true,1904⟩,⟨true,1845⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1135019524068⟩,⟨false,1135339694925⟩⟩,
        ⟨⟨true,117390240768⟩,⟨true,117287711606⟩⟩,
        ⟨⟨false,12196961494⟩,⟨false,12215390129⟩⟩, ⟨⟨true,1279006349⟩,⟨true,1276208524⟩⟩,
        ⟨⟨false,134328225⟩,⟨false,134720269⟩⟩, ⟨⟨true,14271849⟩,⟨true,14219357⟩⟩,
        ⟨⟨false,1513346⟩,⟨false,1520197⟩⟩, ⟨⟨true,162778⟩,⟨true,161877⟩⟩,
        ⟨⟨false,17388⟩,⟨false,17528⟩⟩, ⟨⟨true,1915⟩,⟨true,1857⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1922187548687⟩,⟨false,1922679590716⟩⟩, [
        ⟨⟨false,1913884319954⟩,⟨false,1914382017479⟩⟩,
        ⟨⟨true,175338714849⟩,⟨true,175174899116⟩⟩,
        ⟨⟨false,16547262674⟩,⟨false,16574275148⟩⟩, ⟨⟨true,1610217429⟩,⟨true,1606438284⟩⟩,
        ⟨⟨false,159615488⟩,⟨false,160110132⟩⟩, ⟨⟨true,16232281⟩,⟨true,16169557⟩⟩,
        ⟨⟨false,1664516⟩,⟨false,1672384⟩⟩, ⟨⟨true,174644⟩,⟨true,173613⟩⟩,
        ⟨⟨false,18273⟩,⟨false,18473⟩⟩, ⟨⟨true,2010⟩,⟨true,1902⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1922187548687⟩,⟨false,1922679590716⟩⟩,
        ⟨⟨true,176144943646⟩,⟨true,175981054931⟩⟩,
        ⟨⟨false,16627367876⟩,⟨false,16654450522⟩⟩, ⟨⟨true,1618346510⟩,⟨true,1614553714⟩⟩,
        ⟨⟨false,160450963⟩,⟨false,160947711⟩⟩, ⟨⟨true,16319740⟩,⟨true,16256713⟩⟩,
        ⟨⟨false,1673711⟩,⟨false,1681618⟩⟩, ⟨⟨true,175625⟩,⟨true,174596⟩⟩,
        ⟨⟨false,18383⟩,⟨false,18579⟩⟩, ⟨⟨true,2022⟩,⟨true,1914⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2452144855775⟩,⟨false,2452719138502⟩⟩, [
        ⟨⟨false,2443271391332⟩,⟨false,2443852225129⟩⟩,
        ⟨⟨true,199510485096⟩,⟨true,199309942496⟩⟩,
        ⟨⟨false,17684406822⟩,⟨false,17714906562⟩⟩, ⟨⟨true,1665635622⟩,⟨true,1661592875⟩⟩,
        ⟨⟨false,162358010⟩,⟨false,162870942⟩⟩, ⟨⟨true,16372764⟩,⟨true,16308797⟩⟩,
        ⟨⟨false,1671694⟩,⟨false,1679674⟩⟩, ⟨⟨true,175050⟩,⟨true,173968⟩⟩,
        ⟨⟨false,18271⟩,⟨false,18521⟩⟩, ⟨⟨true,2042⟩,⟨true,1886⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2452144855775⟩,⟨false,2452719138502⟩⟩,
        ⟨⟨true,200344377567⟩,⟨true,200143755930⟩⟩,
        ⟨⟨false,17765887289⟩,⟨false,17796460141⟩⟩, ⟨⟨true,1673834830⟩,⟨true,1669778136⟩⟩,
        ⟨⟨false,163197094⟩,⟨false,163712153⟩⟩, ⟨⟨true,16460415⟩,⟨true,16396142⟩⟩,
        ⟨⟨false,1680896⟩,⟨false,1688920⟩⟩, ⟨⟨true,176031⟩,⟨true,174951⟩⟩,
        ⟨⟨false,18381⟩,⟨false,18627⟩⟩, ⟨⟨true,2054⟩,⟨true,1898⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2798501573600⟩,⟨false,2799107932857⟩⟩, [
        ⟨⟨false,2789568854247⟩,⟨false,2790181928383⟩⟩,
        ⟨⟨true,205222990731⟩,⟨true,205000175596⟩⟩,
        ⟨⟨false,17802272125⟩,⟨false,17833700209⟩⟩, ⟨⟨true,1668373863⟩,⟨true,1664298053⟩⟩,
        ⟨⟨false,162423702⟩,⟨false,162937805⟩⟩, ⟨⟨true,16374478⟩,⟨true,16310434⟩⟩,
        ⟨⟨false,1671717⟩,⟨false,1679745⟩⟩, ⟨⟨true,175082⟩,⟨true,173952⟩⟩,
        ⟨⟨false,18255⟩,⟨false,18553⟩⟩, ⟨⟨true,2074⟩,⟨true,1870⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2798501573600⟩,⟨false,2799107932857⟩⟩,
        ⟨⟨true,206058245735⟩,⟨true,205835348611⟩⟩,
        ⟨⟨false,17883785613⟩,⟨false,17915287054⟩⟩, ⟨⟨true,1676573917⟩,⟨true,1672484144⟩⟩,
        ⟨⟨false,163262807⟩,⟨false,163779038⟩⟩, ⟨⟨true,16462129⟩,⟨true,16397780⟩⟩,
        ⟨⟨false,1680919⟩,⟨false,1688991⟩⟩, ⟨⟨true,176063⟩,⟨true,174935⟩⟩,
        ⟨⟨false,18365⟩,⟨false,18659⟩⟩, ⟨⟨true,2086⟩,⟨true,1882⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3018237632143⟩,⟨false,3018865158083⟩⟩, [
        ⟨⟨false,3009278769155⟩,⟨false,3009913127198⟩⟩,
        ⟨⟨true,202399332531⟩,⟨true,202162656343⟩⟩,
        ⟨⟨false,17854239707⟩,⟨false,17886060352⟩⟩, ⟨⟨true,1667281668⟩,⟨true,1663193221⟩⟩,
        ⟨⟨false,162448351⟩,⟨false,162962899⟩⟩, ⟨⟨true,16373913⟩,⟨true,16309815⟩⟩,
        ⟨⟨false,1671712⟩,⟨false,1679788⟩⟩, ⟨⟨true,175098⟩,⟨true,173920⟩⟩,
        ⟨⟨false,18239⟩,⟨false,18585⟩⟩, ⟨⟨true,2090⟩,⟨true,1838⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3018237632143⟩,⟨false,3018865158083⟩⟩,
        ⟨⟨true,203234036567⟩,⟨true,202997281673⟩⟩,
        ⟨⟨false,17935765599⟩,⟨false,17967659666⟩⟩, ⟨⟨true,1675481431⟩,⟨true,1671379013⟩⟩,
        ⟨⟨false,163287463⟩,⟨false,163804141⟩⟩, ⟨⟨true,16461564⟩,⟨true,16397161⟩⟩,
        ⟨⟨false,1680914⟩,⟨false,1689034⟩⟩, ⟨⟨true,176079⟩,⟨true,174903⟩⟩,
        ⟨⟨false,18349⟩,⟨false,18691⟩⟩, ⟨⟨true,2102⟩,⟨true,1850⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3153560609407⟩,⟨false,3154212165954⟩⟩, [
        ⟨⟨false,3144475048668⟩,⟨false,3145133744301⟩⟩,
        ⟨⟨true,196669570666⟩,⟨true,196424005426⟩⟩,
        ⟨⟨false,18106854035⟩,⟨false,18139349748⟩⟩, ⟨⟨true,1655734556⟩,⟨true,1651599313⟩⟩,
        ⟨⟨false,162993316⟩,⟨false,163511026⟩⟩, ⟨⟨true,16347488⟩,⟨true,16283156⟩⟩,
        ⟨⟨false,1673004⟩,⟨false,1681134⟩⟩, ⟨⟨true,175056⟩,⟨true,173830⟩⟩,
        ⟨⟨false,18223⟩,⟨false,18617⟩⟩, ⟨⟨true,2106⟩,⟨true,1806⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3153560609407⟩,⟨false,3154212165954⟩⟩,
        ⟨⟨true,197498482050⟩,⟨true,197252846276⟩⟩,
        ⟨⟨false,18188653439⟩,⟨false,18221222421⟩⟩, ⟨⟨true,1663921057⟩,⟨true,1659771810⟩⟩,
        ⟨⟨false,163833086⟩,⟨false,164352929⟩⟩, ⟨⟨true,16435107⟩,⟨true,16370470⟩⟩,
        ⟨⟨false,1682206⟩,⟨false,1690382⟩⟩, ⟨⟨true,176037⟩,⟨true,174812⟩⟩,
        ⟨⟨false,18333⟩,⟨false,18723⟩⟩, ⟨⟨true,2118⟩,⟨true,1818⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3234461024951⟩,⟨false,3235133631355⟩⟩, [
        ⟨⟨false,3225162246947⟩,⟨false,3225842290679⟩⟩,
        ⟨⟨true,190853080817⟩,⟨true,190601690175⟩⟩,
        ⟨⟨false,18532020185⟩,⟨false,18565270370⟩⟩, ⟨⟨true,1624227422⟩,⟨true,1620014942⟩⟩,
        ⟨⟨false,165358913⟩,⟨false,165884485⟩⟩, ⟨⟨true,16167663⟩,⟨true,16102525⟩⟩,
        ⟨⟨false,1686819⟩,⟨false,1695059⟩⟩, ⟨⟨true,174002⟩,⟨true,172724⟩⟩,
        ⟨⟨false,18283⟩,⟨false,18726⟩⟩, ⟨⟨true,2121⟩,⟨true,1773⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3234461024951⟩,⟨false,3235133631355⟩⟩,
        ⟨⟨true,191666192418⟩,⟨true,191414739974⟩⟩,
        ⟨⟨false,18615006086⟩,⟨false,18648329544⟩⟩, ⟨⟨true,1632323709⟩,⟨true,1628097157⟩⟩,
        ⟨⟨false,166205624⟩,⟨false,166733340⟩⟩, ⟨⟨true,16254744⟩,⟨true,16189296⟩⟩,
        ⟨⟨false,1696063⟩,⟨false,1704349⟩⟩, ⟨⟨true,174983⟩,⟨true,173701⟩⟩,
        ⟨⟨false,18393⟩,⟨false,18833⟩⟩, ⟨⟨true,2133⟩,⟨true,1785⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3281411382746⟩,⟨false,3282100148289⟩⟩, [
        ⟨⟨false,3271867181094⟩,⟨false,3272563598073⟩⟩,
        ⟨⟨true,186090908576⟩,⟨true,185835659810⟩⟩,
        ⟨⟨false,19020992511⟩,⟨false,19054924099⟩⟩, ⟨⟨true,1573665282⟩,⟨true,1569355707⟩⟩,
        ⟨⟨false,170623734⟩,⟨false,171162029⟩⟩, ⟨⟨true,15615775⟩,⟨true,15548932⟩⟩,
        ⟨⟨false,1745040⟩,⟨false,1753527⟩⟩, ⟨⟨true,167840⟩,⟨true,166490⟩⟩,
        ⟨⟨false,18922⟩,⟨false,19415⟩⟩, ⟨⟨true,2074⟩,⟨true,1677⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3281411382746⟩,⟨false,3282100148289⟩⟩,
        ⟨⟨true,186878642616⟩,⟨true,186623338059⟩⟩,
        ⟨⟨false,19106620983⟩,⟨false,19140626495⟩⟩, ⟨⟨true,1581484514⟩,⟨true,1577160684⟩⟩,
        ⟨⟨false,171499679⟩,⟨false,172040159⟩⟩, ⟨⟨true,15699751⟩,⟨true,15632591⟩⟩,
        ⟨⟨false,1754617⟩,⟨false,1763148⟩⟩, ⟨⟨true,168783⟩,⟨true,167431⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19524⟩⟩, ⟨⟨true,2085⟩,⟨true,1689⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3032389275361⟩,⟨false,3033668398040⟩⟩, [
        ⟨⟨false,3015321737774⟩,⟨false,3016609028544⟩⟩,
        ⟨⟨true,319561683087⟩,⟨true,319201894646⟩⟩,
        ⟨⟨false,33996646994⟩,⟨false,34060258239⟩⟩, ⟨⟨true,3651792788⟩,⟨true,3642108477⟩⟩,
        ⟨⟨false,392383099⟩,⟨false,393752968⟩⟩, ⟨⟨true,42686056⟩,⟨true,42500382⟩⟩,
        ⟨⟨false,4626760⟩,⟨false,4651276⟩⟩, ⟨⟨true,509291⟩,⟨true,506090⟩⟩,
        ⟨⟨false,55594⟩,⟨false,56032⟩⟩, ⟨⟨true,6207⟩,⟨true,6118⟩⟩,
        ⟨⟨false,656⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3032389275361⟩,⟨false,3033668398040⟩⟩,
        ⟨⟨true,321390776081⟩,⟨true,321030419891⟩⟩,
        ⟨⟨false,34193649465⟩,⟨false,34257485548⟩⟩, ⟨⟨true,3673174454⟩,⟨true,3663447161⟩⟩,
        ⟨⟨false,394706196⟩,⟨false,396082864⟩⟩, ⟨⟨true,42941166⟩,⟨true,42754505⟩⟩,
        ⟨⟨false,4654687⟩,⟨false,4679335⟩⟩, ⟨⟨true,512388⟩,⟨true,509173⟩⟩,
        ⟨⟨false,55933⟩,⟨false,56377⟩⟩, ⟨⟨true,6244⟩,⟨true,6155⟩⟩,
        ⟨⟨false,661⟩,⟨false,714⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4633643043316⟩,⟨false,4635483711606⟩⟩, [
        ⟨⟨false,4611800218621⟩,⟨false,4613653042361⟩⟩,
        ⟨⟨true,442288874074⟩,⟨true,441766496155⟩⟩,
        ⟨⟨false,43517038091⟩,⟨false,43603278204⟩⟩, ⟨⟨true,4402120358⟩,⟨true,4389815539⟩⟩,
        ⟨⟨false,451711052⟩,⟨false,453360412⟩⟩, ⟨⟨true,47466652⟩,⟨true,47252457⟩⟩,
        ⟨⟨false,5010670⟩,⟨false,5038049⟩⟩, ⟨⟨true,540844⟩,⟨true,537334⟩⟩,
        ⟨⟨false,58137⟩,⟨false,58640⟩⟩, ⟨⟨true,6446⟩,⟨true,6307⟩⟩,
        ⟨⟨false,651⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4633643043316⟩,⟨false,4635483711606⟩⟩,
        ⟨⟨true,444493128602⟩,⟨true,443970069474⟩⟩,
        ⟨⟨false,43743800113⟩,⟨false,43830310020⟩⟩, ⟨⟨true,4425892442⟩,⟨true,4413537989⟩⟩,
        ⟨⟨false,454226743⟩,⟨false,455883695⟩⟩, ⟨⟨true,47737532⟩,⟨true,47522261⟩⟩,
        ⟨⟨false,5039884⟩,⟨false,5067401⟩⟩, ⟨⟨true,544049⟩,⟨true,540521⟩⟩,
        ⟨⟨false,58485⟩,⟨false,58996⟩⟩, ⟨⟨true,6483⟩,⟨true,6344⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5451681002782⟩,⟨false,5453750962680⟩⟩, [
        ⟨⟨false,5428888020318⟩,⟨false,5430971539672⟩⟩,
        ⟨⟨true,481099387290⟩,⟨true,480504580450⟩⟩,
        ⟨⟨false,45411289012⟩,⟨false,45504395024⟩⟩, ⟨⟨true,4497804244⟩,⟨true,4484972202⟩⟩,
        ⟨⟨false,456602026⟩,⟨false,458288686⟩⟩, ⟨⟨true,47725467⟩,⟨true,47508707⟩⟩,
        ⟨⟨false,5024296⟩,⟨false,5051876⟩⟩, ⟨⟨true,541613⟩,⟨true,538047⟩⟩,
        ⟨⟨false,58155⟩,⟨false,58708⟩⟩, ⟨⟨true,6478⟩,⟨true,6291⟩⟩,
        ⟨⟨false,635⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5451681002782⟩,⟨false,5453750962680⟩⟩,
        ⟨⟨true,483351396032⟩,⟨true,482755884079⟩⟩,
        ⟨⟨false,45640504355⟩,⟨false,45733886557⟩⟩, ⟨⟨true,4521705497⟩,⟨true,4508823196⟩⟩,
        ⟨⟨false,459124558⟩,⟨false,460818866⟩⟩, ⟨⟨true,47996720⟩,⟨true,47778878⟩⟩,
        ⟨⟨false,5053530⟩,⟨false,5081250⟩⟩, ⟨⟨true,544820⟩,⟨true,541234⟩⟩,
        ⟨⟨false,58504⟩,⟨false,59064⟩⟩, ⟨⟨true,6515⟩,⟨true,6328⟩⟩,
        ⟨⟨false,641⟩,⟨false,791⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5856000554108⟩,⟨false,5858155675872⟩⟩, [
        ⟨⟨false,5833128733737⟩,⟨false,5835297633874⟩⟩,
        ⟨⟨true,488317938920⟩,⟨true,487690948912⟩⟩,
        ⟨⟨false,45568034056⟩,⟨false,45662516036⟩⟩, ⟨⟨true,4501609061⟩,⟨true,4488726317⟩⟩,
        ⟨⟨false,456696758⟩,⟨false,458385249⟩⟩, ⟨⟨true,47728025⟩,⟨true,47511160⟩⟩,
        ⟨⟨false,5024343⟩,⟨false,5051971⟩⟩, ⟨⟨true,541645⟩,⟨true,538031⟩⟩,
        ⟨⟨false,58139⟩,⟨false,58740⟩⟩, ⟨⟨true,6510⟩,⟨true,6275⟩⟩,
        ⟨⟨false,619⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5856000554108⟩,⟨false,5858155675872⟩⟩,
        ⟨⟨true,490571840046⟩,⟨true,489944140221⟩⟩,
        ⟨⟨false,45797297038⟩,⟨false,45892055592⟩⟩, ⟨⟨true,4525511573⟩,⟨true,4512578554⟩⟩,
        ⟨⟨false,459219320⟩,⟨false,460915463⟩⟩, ⟨⟨true,47999279⟩,⟨true,47781332⟩⟩,
        ⟨⟨false,5053577⟩,⟨false,5081345⟩⟩, ⟨⟨true,544852⟩,⟨true,541218⟩⟩,
        ⟨⟨false,58488⟩,⟨false,59096⟩⟩, ⟨⟨true,6547⟩,⟨true,6312⟩⟩,
        ⟨⟨false,625⟩,⟨false,823⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6049329835061⟩,⟨false,6051526862198⟩⟩, [
        ⟨⟨false,6026436768227⟩,⟨false,6028647695317⟩⟩,
        ⟨⟨true,485989093790⟩,⟨true,485347593298⟩⟩,
        ⟨⟨false,45610222174⟩,⟨false,45705060672⟩⟩, ⟨⟨true,4500728833⟩,⟨true,4487835074⟩⟩,
        ⟨⟨false,456716579⟩,⟨false,458405456⟩⟩, ⟨⟨true,47727577⟩,⟨true,47510659⟩⟩,
        ⟨⟨false,5024335⟩,⟨false,5052011⟩⟩, ⟨⟨true,541662⟩,⟨true,538000⟩⟩,
        ⟨⟨false,58123⟩,⟨false,58772⟩⟩, ⟨⟨true,6527⟩,⟨true,6244⟩⟩,
        ⟨⟨false,603⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6049329835061⟩,⟨false,6051526862198⟩⟩,
        ⟨⟨true,488242550647⟩,⟨true,487600343032⟩⟩,
        ⟨⟨false,45839495161⟩,⟨false,45934610236⟩⟩, ⟨⟨true,4524631109⟩,⟨true,4511687070⟩⟩,
        ⟨⟨false,459239145⟩,⟨false,460935678⟩⟩, ⟨⟨true,47998831⟩,⟨true,47780831⟩⟩,
        ⟨⟨false,5053569⟩,⟨false,5081385⟩⟩, ⟨⟨true,544869⟩,⟨true,541187⟩⟩,
        ⟨⟨false,58472⟩,⟨false,59128⟩⟩, ⟨⟨true,6564⟩,⟨true,6281⟩⟩,
        ⟨⟨false,609⟩,⟨false,855⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6138760684352⟩,⟨false,6140986353044⟩⟩, [
        ⟨⟨false,6115784398542⟩,⟨false,6118024207817⟩⟩,
        ⟨⟨true,482217385936⟩,⟨true,481569166838⟩⟩,
        ⟨⟨false,45776065786⟩,⟨false,45871432073⟩⟩, ⟨⟨true,4493152416⟩,⟨true,4480224965⟩⟩,
        ⟨⟨false,457074678⟩,⟨false,458765797⟩⟩, ⟨⟨true,47710158⟩,⟨true,47493065⟩⟩,
        ⟨⟨false,5025182⟩,⟨false,5052914⟩⟩, ⟨⟨true,541640⟩,⟨true,537930⟩⟩,
        ⟨⟨false,58107⟩,⟨false,58804⟩⟩, ⟨⟨true,6543⟩,⟨true,6212⟩⟩,
        ⟨⟨false,587⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6138760684352⟩,⟨false,6140986353044⟩⟩,
        ⟨⟨true,484467041408⟩,⟨true,483818120333⟩⟩,
        ⟨⟨false,46005518539⟩,⟨false,46101161309⟩⟩, ⟨⟨true,4517045939⟩,⟨true,4504068198⟩⟩,
        ⟨⟨false,459597679⟩,⟨false,461296455⟩⟩, ⟨⟨true,47981389⟩,⟨true,47763217⟩⟩,
        ⟨⟨false,5054418⟩,⟨false,5082288⟩⟩, ⟨⟨true,544847⟩,⟨true,541117⟩⟩,
        ⟨⟨false,58456⟩,⟨false,59160⟩⟩, ⟨⟨true,6580⟩,⟨true,6249⟩⟩,
        ⟨⟨false,593⟩,⟨false,887⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6178784135512⟩,⟨false,6181026841392⟩⟩, [
        ⟨⟨false,6155700711886⟩,⟨false,6157957728899⟩⟩,
        ⟨⟨true,479317945314⟩,⟨true,478666510822⟩⟩,
        ⟨⟨false,45989649171⟩,⟨false,46085452943⟩⟩, ⟨⟨true,4477195841⟩,⟨true,4464222401⟩⟩,
        ⟨⟨false,458283236⟩,⟨false,459978796⟩⟩, ⟨⟨true,47617436⟩,⟨true,47399877⟩⟩,
        ⟨⟨false,5032364⟩,⟨false,5060182⟩⟩, ⟨⟨true,541098⟩,⟨true,537336⟩⟩,
        ⟨⟨false,58127⟩,⟨false,58872⟩⟩, ⟨⟨true,6559⟩,⟨true,6180⟩⟩,
        ⟨⟨false,571⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6178784135512⟩,⟨false,6181026841392⟩⟩,
        ⟨⟨true,481559596872⟩,⟨true,480907465415⟩⟩,
        ⟨⟨false,46219708159⟩,⟨false,46315788526⟩⟩, ⟨⟨true,4501042830⟩,⟨true,4488019071⟩⟩,
        ⟨⟨false,460809854⟩,⟨false,462513077⟩⟩, ⟨⟨true,47888381⟩,⟨true,47669743⟩⟩,
        ⟨⟨false,5061627⟩,⟨false,5089578⟩⟩, ⟨⟨true,544304⟩,⟨true,540522⟩⟩,
        ⟨⟨false,58476⟩,⟨false,59228⟩⟩, ⟨⟨true,6596⟩,⟨true,6217⟩⟩,
        ⟨⟨false,577⟩,⟨false,919⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6196113357789⟩,⟨false,6198365300246⟩⟩, [
        ⟨⟨false,6172936932329⟩,⟨false,6175203273040⟩⟩,
        ⟨⟨true,477537294035⟩,⟨true,476884108090⟩⟩,
        ⟨⟨false,46174906542⟩,⟨false,46271001071⟩⟩, ⟨⟨true,4457784287⟩,⟨true,4444767697⟩⟩,
        ⟨⟨false,460331768⟩,⟨false,462033132⟩⟩, ⟨⟨true,47399736⟩,⟨true,47181414⟩⟩,
        ⟨⟨false,5055639⟩,⟨false,5083593⟩⟩, ⟨⟨true,538612⟩,⟨true,534790⟩⟩,
        ⟨⟨false,58375⟩,⟨false,59169⟩⟩, ⟨⟨true,6555⟩,⟨true,6127⟩⟩,
        ⟨⟨false,555⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6196113357789⟩,⟨false,6198365300246⟩⟩,
        ⟨⟨true,479769199831⟩,⟨true,479115320695⟩⟩,
        ⟨⟨false,46405993977⟩,⟨false,46502365485⟩⟩, ⟨⟨true,4481521967⟩,⟨true,4468454963⟩⟩,
        ⟨⟨false,462870085⟩,⟨false,464579127⟩⟩, ⟨⟨true,47669420⟩,⟨true,47450017⟩⟩,
        ⟨⟨false,5085040⟩,⟨false,5113125⟩⟩, ⟨⟨true,541804⟩,⟨true,537962⟩⟩,
        ⟨⟨false,58725⟩,⟨false,59528⟩⟩, ⟨⟨true,6592⟩,⟨true,6162⟩⟩,
        ⟨⟨false,561⟩,⟨false,951⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1099511627776⟩,⟨true,1088939400586⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1099511627776⟩,⟨true,1088939400586⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z0B0
