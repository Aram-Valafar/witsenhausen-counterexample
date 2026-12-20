import Discharge.CalEarly.P2Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z30B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z30D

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

private def midA : Iv := ⟨⟨false,14663875885123⟩,⟨false,14665954985956⟩⟩
private def halfA : Iv := ⟨⟨false,3796057492826⟩,⟨false,3796105420795⟩⟩
private def midB : Iv := ⟨⟨false,22468320497435⟩,⟨false,22470515635751⟩⟩
private def halfB : Iv := ⟨⟨false,4008387119483⟩,⟨false,4008455229005⟩⟩
private def midDiff : Iv := ⟨⟨true,7804560649798⟩,⟨true,7804444612311⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886992210393⟩,⟨true,3886932597304⟩⟩,
    ⟨⟨false,129399163165⟩,⟨false,129399592730⟩⟩, ⟨⟨false,817392475⟩,⟨false,817490522⟩⟩,
    ⟨⟨true,15730068⟩,⟨true,15729040⟩⟩, ⟨⟨true,772752⟩,⟨true,772683⟩⟩,
    ⟨⟨false,15011⟩,⟨false,15017⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886930997635⟩,⟨false,3886993842547⟩⟩,
    ⟨⟨false,131950228459⟩,⟨false,131951224110⟩⟩, ⟨⟨false,1170098002⟩,⟨false,1170195843⟩⟩,
    ⟨⟨true,13625266⟩,⟨true,13625129⟩⟩, ⟨⟨true,1038633⟩,⟨true,1038535⟩⟩,
    ⟨⟨false,10971⟩,⟨false,10975⟩⟩, ⟨⟨false,1341⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1152142431227⟩,⟨false,1152468588554⟩⟩, [
        ⟨⟨false,1145952872374⟩,⟨false,1146282682049⟩⟩,
        ⟨⟨true,118606801557⟩,⟨true,118502259893⟩⟩,
        ⟨⟨false,12331972581⟩,⟨false,12350731606⟩⟩, ⟨⟨true,1294082442⟩,⟨true,1291235660⟩⟩,
        ⟨⟨false,136003621⟩,⟨false,136402526⟩⟩, ⟨⟨true,14459939⟩,⟨true,14406522⟩⟩,
        ⟨⟨false,1534298⟩,⟨false,1541274⟩⟩, ⟨⟨true,165145⟩,⟨true,164227⟩⟩,
        ⟨⟨false,17650⟩,⟨false,17794⟩⟩, ⟨⟨true,1946⟩,⟨true,1887⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1152142431227⟩,⟨false,1152468588554⟩⟩,
        ⟨⟨true,119254970094⟩,⟨true,119150365053⟩⟩,
        ⟨⟨false,12400238403⟩,⟨false,12419053946⟩⟩, ⟨⟨true,1301325461⟩,⟨true,1298467108⟩⟩,
        ⟨⟨false,136773804⟩,⟨false,137174566⟩⟩, ⟨⟨true,14542658⟩,⟨true,14488968⟩⟩,
        ⟨⟨false,1543168⟩,⟨false,1550181⟩⟩, ⟨⟨true,166108⟩,⟨true,165187⟩⟩,
        ⟨⟨false,17754⟩,⟨false,17900⟩⟩, ⟨⟨true,1958⟩,⟨true,1898⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1947855986137⟩,⟨false,1948356750024⟩⟩, [
        ⟨⟨false,1939422524339⟩,⟨false,1939929046994⟩⟩,
        ⟨⟨true,177891360796⟩,⟨true,177724458477⟩⟩,
        ⟨⟨false,16806650310⟩,⟨false,16834197133⟩⟩, ⟨⟨true,1637143985⟩,⟨true,1633286754⟩⟩,
        ⟨⟨false,162437046⟩,⟨false,162942324⟩⟩, ⟨⟨true,16534112⟩,⟨true,16469992⟩⟩,
        ⟨⟨false,1696864⟩,⟨false,1704912⟩⟩, ⟨⟨true,178179⟩,⟨true,177130⟩⟩,
        ⟨⟨false,18662⟩,⟨false,18862⟩⟩, ⟨⟨true,2055⟩,⟨true,1946⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1947855986137⟩,⟨false,1948356750024⟩⟩,
        ⟨⟨true,178711071989⟩,⟨true,178544094822⟩⟩,
        ⟨⟨false,16888172247⟩,⟨false,16915790757⟩⟩, ⟨⟨true,1645424222⟩,⟨true,1641553046⟩⟩,
        ⟨⟨false,163288768⟩,⟨false,163796190⟩⟩, ⟨⟨true,16623342⟩,⟨true,16558918⟩⟩,
        ⟨⟨false,1706255⟩,⟨false,1714343⟩⟩, ⟨⟨true,179183⟩,⟨true,178132⟩⟩,
        ⟨⟨false,18770⟩,⟨false,18971⟩⟩, ⟨⟨true,2067⟩,⟨true,1958⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2481310173380⟩,⟨false,2481894352091⟩⟩, [
        ⟨⟨false,2472300839837⟩,⟨false,2472891684088⟩⟩,
        ⟨⟨true,202263595101⟩,⟨true,202059506861⟩⟩,
        ⟨⟨false,17955023100⟩,⟨false,17986104007⟩⟩, ⟨⟨true,1693193208⟩,⟨true,1689068556⟩⟩,
        ⟨⟨false,165214662⟩,⟨false,165738512⟩⟩, ⟨⟨true,16676587⟩,⟨true,16611205⟩⟩,
        ⟨⟨false,1704153⟩,⟨false,1712316⟩⟩, ⟨⟨true,178591⟩,⟨true,177489⟩⟩,
        ⟨⟨false,18662⟩,⟨false,18910⟩⟩, ⟨⟨true,2087⟩,⟨true,1930⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2481310173380⟩,⟨false,2481894352091⟩⟩,
        ⟨⟨true,203111284807⟩,⟨true,202907115601⟩⟩,
        ⟨⟨false,18037937914⟩,⟨false,18069093491⟩⟩, ⟨⟨true,1701544564⟩,⟨true,1697405670⟩⟩,
        ⟨⟨false,166070047⟩,⟨false,166596066⟩⟩, ⟨⟨true,16766008⟩,⟨true,16700325⟩⟩,
        ⟨⟨false,1713555⟩,⟨false,1721758⟩⟩, ⟨⟨true,179595⟩,⟨true,178492⟩⟩,
        ⟨⟨false,18770⟩,⟨false,19019⟩⟩, ⟨⟨true,2099⟩,⟨true,1942⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2828468230901⟩,⟨false,2829085003485⟩⟩, [
        ⟨⟨false,2819399086145⟩,⟨false,2820022690530⟩⟩,
        ⟨⟨true,208014609834⟩,⟨true,207788068376⟩⟩,
        ⟨⟨false,18073993497⟩,⟨false,18106012386⟩⟩, ⟨⟨true,1695963770⟩,⟨true,1691805639⟩⟩,
        ⟨⟨false,165281283⟩,⟨false,165806320⟩⟩, ⟨⟨true,16678328⟩,⟨true,16612869⟩⟩,
        ⟨⟨false,1704176⟩,⟨false,1712387⟩⟩, ⟨⟨true,178623⟩,⟨true,177473⟩⟩,
        ⟨⟨false,18646⟩,⟨false,18942⟩⟩, ⟨⟨true,2119⟩,⟨true,1914⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2828468230901⟩,⟨false,2829085003485⟩⟩,
        ⟨⟨true,208863678144⟩,⟨true,208637052742⟩⟩,
        ⟨⟨false,18156941800⟩,⟨false,18189035606⟩⟩, ⟨⟨true,1704315979⟩,⟨true,1700143599⟩⟩,
        ⟨⟨false,166136687⟩,⟨false,166663900⟩⟩, ⟨⟨true,16767750⟩,⟨true,16701989⟩⟩,
        ⟨⟨false,1713578⟩,⟨false,1721830⟩⟩, ⟨⟨true,179627⟩,⟨true,178476⟩⟩,
        ⟨⟨false,18754⟩,⟨false,19051⟩⟩, ⟨⟨true,2131⟩,⟨true,1926⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3047765297655⟩,⟨false,3048403485151⟩⟩, [
        ⟨⟨false,3038670249143⟩,⟨false,3039315385451⟩⟩,
        ⟨⟨true,205211365892⟩,⟨true,204970918387⟩⟩,
        ⟨⟨false,18125482106⟩,⟨false,18157892570⟩⟩, ⟨⟨true,1694883855⟩,⟨true,1690713149⟩⟩,
        ⟨⟨false,165305604⟩,⟨false,165831085⟩⟩, ⟨⟨true,16677773⟩,⟨true,16612260⟩⟩,
        ⟨⟨false,1704170⟩,⟨false,1712430⟩⟩, ⟨⟨true,178639⟩,⟨true,177441⟩⟩,
        ⟨⟨false,18630⟩,⟨false,18974⟩⟩, ⟨⟨true,2135⟩,⟨true,1882⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3047765297655⟩,⟨false,3048403485151⟩⟩,
        ⟨⟨true,206059889401⟩,⟨true,205819361219⟩⟩,
        ⟨⟨false,18208442657⟩,⟨false,18240928091⟩⟩, ⟨⟨true,1703235773⟩,⟨true,1699050818⟩⟩,
        ⟨⟨false,166161016⟩,⟨false,166688673⟩⟩, ⟨⟨true,16767195⟩,⟨true,16701380⟩⟩,
        ⟨⟨false,1713573⟩,⟨false,1721873⟩⟩, ⟨⟨true,179643⟩,⟨true,178444⟩⟩,
        ⟨⟨false,18738⟩,⟨false,19083⟩⟩, ⟨⟨true,2147⟩,⟨true,1894⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3182230943171⟩,⟨false,3182893200923⟩⟩, [
        ⟨⟨false,3173010341274⟩,⟨false,3173679854207⟩⟩,
        ⟨⟨true,199526018970⟩,⟨true,199276700387⟩⟩,
        ⟨⟨false,18375810825⟩,⟨false,18408894422⟩⟩, ⟨⟨true,1683454857⟩,⟨true,1679237612⟩⟩,
        ⟨⟨false,165844401⟩,⟨false,166373024⟩⟩, ⟨⟨true,16651676⟩,⟨true,16585930⟩⟩,
        ⟨⟨false,1705445⟩,⟨false,1713761⟩⟩, ⟨⟨true,178597⟩,⟨true,177351⟩⟩,
        ⟨⟨false,18614⟩,⟨false,19006⟩⟩, ⟨⟨true,2151⟩,⟨true,1850⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3182230943171⟩,⟨false,3182893200923⟩⟩,
        ⟨⟨true,200368809019⟩,⟨true,200119417875⟩⟩,
        ⟨⟨false,18459041797⟩,⟨false,18492200215⟩⟩, ⟨⟨true,1691793678⟩,⟨true,1687562147⟩⟩,
        ⟨⟨false,166700464⟩,⟨false,167231264⟩⟩, ⟨⟨true,16741064⟩,⟨true,16675018⟩⟩,
        ⟨⟨false,1714849⟩,⟨false,1723208⟩⟩, ⟨⟨true,179601⟩,⟨true,178354⟩⟩,
        ⟨⟨false,18722⟩,⟨false,19115⟩⟩, ⟨⟨true,2163⟩,⟨true,1862⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3262265825626⟩,⟨false,3262949030176⟩⟩, [
        ⟨⟨false,3252834585897⟩,⟨false,3253525342159⟩⟩,
        ⟨⟨true,193775906752⟩,⟨true,193520806385⟩⟩,
        ⟨⟨false,18795830416⟩,⟨false,18829663178⟩⟩, ⟨⟨true,1652350078⟩,⟨true,1648056190⟩⟩,
        ⟨⟨false,168178284⟩,⟨false,168714690⟩⟩, ⟨⟨true,16474372⟩,⟨true,16407829⟩⟩,
        ⟨⟨false,1719057⟩,⟨false,1727484⟩⟩, ⟨⟨true,177562⟩,⟨true,176262⟩⟩,
        ⟨⟨false,18673⟩,⟨false,19114⟩⟩, ⟨⟨true,2166⟩,⟨true,1817⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3262265825626⟩,⟨false,3262949030176⟩⟩,
        ⟨⟨true,194603098698⟩,⟨true,194347934424⟩⟩,
        ⟨⟨false,18880231982⟩,⟨false,18914139570⟩⟩, ⟨⟨true,1660599947⟩,⟨true,1656291707⟩⟩,
        ⟨⟨false,169041182⟩,⟨false,169579784⟩⟩, ⟨⟨true,16563230⟩,⟨true,16496382⟩⟩,
        ⟨⟨false,1728503⟩,⟨false,1736973⟩⟩, ⟨⟨true,178562⟩,⟨true,177261⟩⟩,
        ⟨⟨false,18782⟩,⟨false,19223⟩⟩, ⟨⟨true,2178⟩,⟨true,1829⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3308507833650⟩,⟨false,3309207028544⟩⟩, [
        ⟨⟨false,3298835071088⟩,⟨false,3299542029751⟩⟩,
        ⟨⟨true,189087520380⟩,⟨true,188828611024⟩⟩,
        ⟨⟨false,19277029221⟩,⟨false,19311535274⟩⟩, ⟨⟨true,1602611667⟩,⟨true,1598221814⟩⟩,
        ⟨⟨false,173355317⟩,⟨false,173904295⟩⟩, ⟨⟨true,15931893⟩,⟨true,15863665⟩⟩,
        ⟨⟨false,1776266⟩,⟨false,1784934⟩⟩, ⟨⟨true,171509⟩,⟨true,170135⟩⟩,
        ⟨⟨false,19296⟩,⟨false,19790⟩⟩, ⟨⟨true,2119⟩,⟨true,1722⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3308507833650⟩,⟨false,3309207028544⟩⟩,
        ⟨⟨true,189889748114⟩,⟨true,189630780817⟩⟩,
        ⟨⟨false,19364029301⟩,⟨false,19398610823⟩⟩, ⟨⟨true,1610589205⟩,⟨true,1606184815⟩⟩,
        ⟨⟨false,174246941⟩,⟨false,174798155⟩⟩, ⟨⟨true,16017701⟩,⟨true,15949162⟩⟩,
        ⟨⟨false,1786037⟩,⟨false,1794750⟩⟩, ⟨⟨true,172474⟩,⟨true,171099⟩⟩,
        ⟨⟨false,19410⟩,⟨false,19904⟩⟩, ⟨⟨true,2131⟩,⟨true,1734⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3087488834340⟩,⟨false,3088797884813⟩⟩, [
        ⟨⟨false,3070110942893⟩,⟨false,3071426982433⟩⟩,
        ⟨⟨true,325370952177⟩,⟨true,325015643180⟩⟩,
        ⟨⟨false,34617351075⟩,⟨false,34679727993⟩⟩, ⟨⟨true,3718244124⟩,⟨true,3708768540⟩⟩,
        ⟨⟨false,399582139⟩,⟨false,400921765⟩⟩, ⟨⟨true,43463579⟩,⟨true,43281974⟩⟩,
        ⟨⟨false,4712041⟩,⟨false,4736029⟩⟩, ⟨⟨true,518573⟩,⟨true,515438⟩⟩,
        ⟨⟨false,56623⟩,⟨false,57052⟩⟩, ⟨⟨true,6320⟩,⟨true,6230⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3087488834340⟩,⟨false,3088797884813⟩⟩,
        ⟨⟨true,327233463901⟩,⟨true,326877500830⟩⟩,
        ⟨⟨false,34817953552⟩,⟨false,34880560547⟩⟩, ⟨⟨true,3740016816⟩,⟨true,3730498090⟩⟩,
        ⟨⟨false,401947881⟩,⟨false,403294291⟩⟩, ⟨⟨true,43723358⟩,⟨true,43540769⟩⟩,
        ⟨⟨false,4740482⟩,⟨false,4764603⟩⟩, ⟨⟨true,521732⟩,⟨true,518574⟩⟩,
        ⟨⟨false,56972⟩,⟨false,57403⟩⟩, ⟨⟨true,6360⟩,⟨true,6269⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4709754080171⟩,⟨false,4711635753005⟩⟩, [
        ⟨⟨false,4687539283496⟩,⟨false,4689431480936⟩⟩,
        ⟨⟨true,449695202703⟩,⟨true,449181024234⟩⟩,
        ⟨⟨false,44261550343⟩,⟨false,44345934698⟩⟩, ⟨⟨true,4478181944⟩,⟨true,4466159324⟩⟩,
        ⟨⟨false,459675326⟩,⟨false,461286758⟩⟩, ⟨⟨true,48304455⟩,⟨true,48095086⟩⟩,
        ⟨⟨false,5100863⟩,⟨false,5127637⟩⟩, ⟨⟨true,550519⟩,⟨true,547080⟩⟩,
        ⟨⟨false,59198⟩,⟨false,59693⟩⟩, ⟨⟨true,6560⟩,⟨true,6420⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4709754080171⟩,⟨false,4711635753005⟩⟩,
        ⟨⟨true,451937718298⟩,⟨true,451422749838⟩⟩,
        ⟨⟨false,44492293280⟩,⟨false,44576953473⟩⟩, ⟨⟨true,4502375429⟩,⟨true,4490303022⟩⟩,
        ⟨⟨false,462236105⟩,⟨false,463855115⟩⟩, ⟨⟨true,48580202⟩,⟨true,48369761⟩⟩,
        ⟨⟨false,5130606⟩,⟨false,5157521⟩⟩, ⟨⟨true,553785⟩,⟨true,550323⟩⟩,
        ⟨⟨false,59558⟩,⟨false,60052⟩⟩, ⟨⟨true,6602⟩,⟨true,6459⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5534360868144⟩,⟨false,5536475660551⟩⟩, [
        ⟨⟨false,5511189016463⟩,⟨false,5513315590906⟩⟩,
        ⟨⟨true,488801872565⟩,⟨true,488217700412⟩⟩,
        ⟨⟨false,46169852352⟩,⟨false,46260866022⟩⟩, ⟨⟨true,4574528184⟩,⟨true,4561995743⟩⟩,
        ⟨⟨false,464599912⟩,⟨false,466247487⟩⟩, ⟨⟨true,48564886⟩,⟨true,48353025⟩⟩,
        ⟨⟨false,5114576⟩,⟨false,5141545⟩⟩, ⟨⟨true,551292⟩,⟨true,547797⟩⟩,
        ⟨⟨false,59218⟩,⟨false,59761⟩⟩, ⟨⟨true,6592⟩,⟨true,6404⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5534360868144⟩,⟨false,5536475660551⟩⟩,
        ⟨⟨true,491092480265⟩,⟨true,490507489921⟩⟩,
        ⟨⟨false,46403065105⟩,⟨false,46494361085⟩⟩, ⟨⟨true,4598851664⟩,⟨true,4586268816⟩⟩,
        ⟨⟨false,467167581⟩,⟨false,468822778⟩⟩, ⟨⟨true,48841008⟩,⟨true,48628071⟩⟩,
        ⟨⟨false,5144338⟩,⟨false,5171450⟩⟩, ⟨⟨true,554561⟩,⟨true,551042⟩⟩,
        ⟨⟨false,59578⟩,⟨false,60120⟩⟩, ⟨⟨true,6634⟩,⟨true,6443⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5939851133634⟩,⟨false,5942052362807⟩⟩, [
        ⟨⟨false,5916600431951⟩,⟨false,5918813633339⟩⟩,
        ⟨⟨true,496028863139⟩,⟨true,495413922729⟩⟩,
        ⟨⟨false,46326676061⟩,⟨false,46419014320⟩⟩, ⟨⟨true,4578329678⟩,⟨true,4565748255⟩⟩,
        ⟨⟨false,464694509⟩,⟨false,466343860⟩⟩, ⟨⟨true,48567434⟩,⟨true,48355475⟩⟩,
        ⟨⟨false,5114623⟩,⟨false,5141640⟩⟩, ⟨⟨true,551324⟩,⟨true,547781⟩⟩,
        ⟨⟨false,59202⟩,⟨false,59793⟩⟩, ⟨⟨true,6624⟩,⟨true,6388⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5939851133634⟩,⟨false,5942052362807⟩⟩,
        ⟨⟨true,498321362166⟩,⟨true,497705598518⟩⟩,
        ⟨⟨false,46559936372⟩,⟨false,46652557327⟩⟩, ⟨⟨true,4602654418⟩,⟨true,4590022567⟩⟩,
        ⟨⟨false,467262209⟩,⟨false,468919186⟩⟩, ⟨⟨true,48843557⟩,⟨true,48630521⟩⟩,
        ⟨⟨false,5144385⟩,⟨false,5171545⟩⟩, ⟨⟨true,554593⟩,⟨true,551026⟩⟩,
        ⟨⟨false,59562⟩,⟨false,60152⟩⟩, ⟨⟨true,6666⟩,⟨true,6427⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6132739515346⟩,⟨false,6134983058298⟩⟩, [
        ⟨⟨false,6109467517670⟩,⟨false,6111723145757⟩⟩,
        ⟨⟨true,493696841533⟩,⟨true,493068154784⟩⟩,
        ⟨⟨false,46368981012⟩,⟨false,46461657486⟩⟩, ⟨⟨true,4577445354⟩,⟨true,4564853391⟩⟩,
        ⟨⟨false,464714460⟩,⟨false,466364185⟩⟩, ⟨⟨true,48566982⟩,⟨true,48354968⟩⟩,
        ⟨⟨false,5114615⟩,⟨false,5141680⟩⟩, ⟨⟨true,551341⟩,⟨true,547750⟩⟩,
        ⟨⟨false,59186⟩,⟨false,59825⟩⟩, ⟨⟨true,6641⟩,⟨true,6357⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6132739515346⟩,⟨false,6134983058298⟩⟩,
        ⟨⟨true,495988894404⟩,⟨true,495359387026⟩⟩,
        ⟨⟨false,46602251392⟩,⟨false,46695210568⟩⟩, ⟨⟨true,4601769854⟩,⟨true,4589127464⟩⟩,
        ⟨⟨false,467282167⟩,⟨false,468939520⟩⟩, ⟨⟨true,48843105⟩,⟨true,48630014⟩⟩,
        ⟨⟨false,5144377⟩,⟨false,5171585⟩⟩, ⟨⟨true,554610⟩,⟨true,550995⟩⟩,
        ⟨⟨false,59546⟩,⟨false,60184⟩⟩, ⟨⟨true,6683⟩,⟨true,6396⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6221499864535⟩,⟨false,6223772081645⟩⟩, [
        ⟨⟨false,6198145064327⟩,⟨false,6200429591395⟩⟩,
        ⟨⟨true,489948220304⟩,⟨true,489313208799⟩⟩,
        ⟨⟨false,46534023691⟩,⟨false,46627196116⟩⟩, ⟨⟨true,4569896161⟩,⟨true,4557272591⟩⟩,
        ⟨⟨false,465071704⟩,⟨false,466723541⟩⟩, ⟨⟨true,48549583⟩,⟨true,48337402⟩⟩,
        ⟨⟨false,5115462⟩,⟨false,5142582⟩⟩, ⟨⟨true,551319⟩,⟨true,547680⟩⟩,
        ⟨⟨false,59170⟩,⟨false,59857⟩⟩, ⟨⟨true,6657⟩,⟨true,6325⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6221499864535⟩,⟨false,6223772081645⟩⟩,
        ⟨⟨true,492236486103⟩,⟨true,491600658755⟩⟩,
        ⟨⟨false,46767473377⟩,⟨false,46860928408⟩⟩, ⟨⟨true,4594211915⟩,⟨true,4581537913⟩⟩,
        ⟨⟨false,467639847⟩,⟨false,469299315⟩⟩, ⟨⟨true,48825685⟩,⟨true,48612425⟩⟩,
        ⟨⟨false,5145227⟩,⟨false,5172488⟩⟩, ⟨⟨true,554588⟩,⟨true,550925⟩⟩,
        ⟨⟨false,59530⟩,⟨false,60216⟩⟩, ⟨⟨true,6699⟩,⟨true,6364⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6261012853573⟩,⟨false,6263302007546⟩⟩, [
        ⟨⟨false,6237552078452⟩,⟨false,6239853699819⟩⟩,
        ⟨⟨true,487082834975⟩,⟨true,486444801737⟩⟩,
        ⟨⟨false,46745310716⟩,⟨false,46838893342⟩⟩, ⟨⟨true,4554095526⟩,⟨true,4541428898⟩⟩,
        ⟨⟨false,466269625⟩,⟨false,467925613⟩⟩, ⟨⟨true,48457586⟩,⟨true,48244971⟩⟩,
        ⟨⟨false,5122597⟩,⟨false,5149797⟩⟩, ⟨⟨true,550780⟩,⟨true,547092⟩⟩,
        ⟨⟨false,59190⟩,⟨false,59925⟩⟩, ⟨⟨true,6673⟩,⟨true,6293⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6261012853573⟩,⟨false,6263302007546⟩⟩,
        ⟨⟨true,489363175862⟩,⟨true,488724331376⟩⟩,
        ⟨⟨false,46979361237⟩,⟨false,47073226586⟩⟩, ⟨⟨true,4578365120⟩,⟨true,4565648023⟩⟩,
        ⟨⟨false,468841357⟩,⟨false,470504982⟩⟩, ⟨⟨true,48733408⟩,⟨true,48519707⟩⟩,
        ⟨⟨false,5152385⟩,⟨false,5179727⟩⟩, ⟨⟨true,554049⟩,⟨true,550334⟩⟩,
        ⟨⟨false,59550⟩,⟨false,60284⟩⟩, ⟨⟨true,6715⟩,⟨true,6332⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6278029289876⟩,⟨false,6280327567038⟩⟩, [
        ⟨⟨false,6254477037227⟩,⟨false,6256787860519⟩⟩,
        ⟨⟨true,485332786503⟩,⟨true,484693095268⟩⟩,
        ⟨⟨false,46927544754⟩,⟨false,47021399421⟩⟩, ⟨⟨true,4534984083⟩,⟨true,4522277124⟩⟩,
        ⟨⟨false,468288235⟩,⟨false,469949647⟩⟩, ⟨⟨true,48242881⟩,⟨true,48029550⟩⟩,
        ⟨⟨false,5145570⟩,⟨false,5172902⟩⟩, ⟨⟨true,548326⟩,⟨true,544577⟩⟩,
        ⟨⟨false,59437⟩,⟨false,60220⟩⟩, ⟨⟨true,6669⟩,⟨true,6241⟩⟩,
        ⟨⟨false,566⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6278029289876⟩,⟨false,6280327567038⟩⟩,
        ⟨⟨true,487603532971⟩,⟨true,486963033853⟩⟩,
        ⟨⟨false,47162608628⟩,⟨false,47256746407⟩⟩, ⟨⟨true,4559145881⟩,⟨true,4546388359⟩⟩,
        ⟨⟨false,470871513⟩,⟨false,472540578⟩⟩, ⟨⟨true,48517456⟩,⟨true,48303040⟩⟩,
        ⟨⟨false,5175495⟩,⟨false,5202969⟩⟩, ⟨⟨true,551577⟩,⟨true,547805⟩⟩,
        ⟨⟨false,59797⟩,⟨false,60580⟩⟩, ⟨⟨true,6711⟩,⟨true,6280⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,454605769176⟩,⟨true,444033541986⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,454605769176⟩,⟨true,444033541986⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z30B1
