import Discharge.CalEarly.P1Z89D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z89B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z89D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7482022888844⟩,⟨false,7482838467791⟩⟩
private def halfA : Iv := ⟨⟨false,3668657053253⟩,⟨false,3668667070918⟩⟩
private def midB : Iv := ⟨⟨false,14953399521246⟩,⟨false,14954244723684⟩⟩
private def halfB : Iv := ⟨⟨false,3802719579144⟩,⟨false,3802739184979⟩⟩
private def midDiff : Iv := ⟨⟨true,7471406255895⟩,⟨true,7471376632400⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711450961255⟩,⟨true,3711433843474⟩⟩,
    ⟨⟨false,128649024801⟩,⟨false,128649048487⟩⟩, ⟨⟨false,448724386⟩,⟨false,448770474⟩⟩,
    ⟨⟨true,20103962⟩,⟨true,20103446⟩⟩, ⟨⟨true,496168⟩,⟨true,496119⟩⟩,
    ⟨⟨false,23511⟩,⟨false,23517⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711434414543⟩,⟨false,3711450393641⟩⟩,
    ⟨⟨false,129458683448⟩,⟨false,129458861071⟩⟩, ⟨⟨false,831022539⟩,⟨false,831062432⟩⟩,
    ⟨⟨true,15590024⟩,⟨true,15589595⟩⟩, ⟨⟨true,781540⟩,⟨true,781508⟩⟩,
    ⟨⟨false,14777⟩,⟨false,14783⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957354439664⟩,⟨false,957438503173⟩⟩, [
        ⟨⟨false,953432249145⟩,⟨false,953519105275⟩⟩,
        ⟨⟨true,84920465780⟩,⟨true,84889487376⟩⟩, ⟨⟨false,7819886349⟩,⟨false,7827013630⟩⟩,
        ⟨⟨true,743655996⟩,⟨true,742411120⟩⟩, ⟨⟨false,72336274⟩,⟨false,72527557⟩⟩,
        ⟨⟨true,7231277⟩,⟨true,7203811⟩⟩, ⟨⟨false,730570⟩,⟨false,734381⟩⟩,
        ⟨⟨true,75741⟩,⟨true,75200⟩⟩, ⟨⟨false,7825⟩,⟨false,7925⟩⟩, ⟨⟨true,857⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957354439664⟩,⟨false,957438503173⟩⟩,
        ⟨⟨true,85293059356⟩,⟨true,85261734859⟩⟩, ⟨⟨false,7856160639⟩,⟨false,7863354697⟩⟩,
        ⟨⟨true,747279518⟩,⟨true,746024049⟩⟩, ⟨⟨false,72702727⟩,⟨false,72895550⟩⟩,
        ⟨⟨true,7269224⟩,⟨true,7241546⟩⟩, ⟨⟨false,734505⟩,⟨false,738345⟩⟩,
        ⟨⟨true,76161⟩,⟨true,75614⟩⟩, ⟨⟨false,7870⟩,⟨false,7969⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639024989604⟩,⟨false,1639138365305⟩⟩, [
        ⟨⟨false,1634669499389⟩,⟨false,1634784962597⟩⟩,
        ⟨⟨true,106403658037⟩,⟨true,106350742783⟩⟩, ⟨⟨false,8685278802⟩,⟨false,8695307010⟩⟩,
        ⟨⟨true,782632295⟩,⟨true,781151832⟩⟩, ⟨⟨false,74173176⟩,⟨false,74382191⟩⟩,
        ⟨⟨true,7322906⟩,⟨true,7294127⟩⟩, ⟨⟨false,735110⟩,⟨false,739048⟩⟩,
        ⟨⟨true,76005⟩,⟨true,75415⟩⟩, ⟨⟨false,7818⟩,⟨false,7966⟩⟩, ⟨⟨true,889⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639024989604⟩,⟨false,1639138365305⟩⟩,
        ⟨⟨true,106795732291⟩,⟨true,106742390842⟩⟩, ⟨⟨false,8722473161⟩,⟨false,8732574923⟩⟩,
        ⟨⟨true,786301593⟩,⟨true,784810019⟩⟩, ⟨⟨false,74541909⟩,⟨false,74752508⟩⟩,
        ⟨⟨true,7360976⟩,⟨true,7331981⟩⟩, ⟨⟨false,739048⟩,⟨false,743016⟩⟩,
        ⟨⟨true,76426⟩,⟨true,75829⟩⟩, ⟨⟨false,7863⟩,⟨false,8010⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073686753136⟩,⟨false,2073831603103⟩⟩, [
        ⟨⟨false,2069118166949⟩,⟨false,2069265036625⟩⟩,
        ⟨⟨true,94923147028⟩,⟨true,94855063661⟩⟩, ⟨⟨false,9110844657⟩,⟨false,9121846750⟩⟩,
        ⟨⟨true,764573319⟩,⟨true,763009659⟩⟩, ⟨⟨false,74997547⟩,⟨false,75212993⟩⟩,
        ⟨⟨true,7283543⟩,⟨true,7254260⟩⟩, ⟨⟨false,737033⟩,⟨false,741039⟩⟩,
        ⟨⟨true,75927⟩,⟨true,75289⟩⟩, ⟨⟨false,7805⟩,⟨false,8001⟩⟩, ⟨⟨true,905⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073686753136⟩,⟨false,2073831603103⟩⟩,
        ⟨⟨true,95306149984⟩,⟨true,95237672538⟩⟩, ⟨⟨false,9148452106⟩,⟨false,9159529648⟩⟩,
        ⟨⟨true,768222872⟩,⟨true,766647955⟩⟩, ⟨⟨false,75367250⟩,⟨false,75584294⟩⟩,
        ⟨⟨true,7321564⟩,⟨true,7292065⟩⟩, ⟨⟨false,740973⟩,⟨false,745012⟩⟩,
        ⟨⟨true,76348⟩,⟨true,75703⟩⟩, ⟨⟨false,7850⟩,⟨false,8045⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321887865822⟩,⟨false,2322073601135⟩⟩, [
        ⟨⟨false,2316393303690⟩,⟨false,2316581477415⟩⟩,
        ⟨⟨true,73961779615⟩,⟨true,73883964859⟩⟩, ⟨⟨false,10957816542⟩,⟨false,10969968673⟩⟩,
        ⟨⟨true,595882517⟩,⟨true,594173343⟩⟩, ⟨⟨false,90904516⟩,⟨false,91145322⟩⟩,
        ⟨⟨true,5741309⟩,⟨true,5708049⟩⟩, ⟨⟨false,890108⟩,⟨false,894720⟩⟩,
        ⟨⟨true,60443⟩,⟨true,59693⟩⟩, ⟨⟨false,9379⟩,⟨false,9628⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321887865822⟩,⟨false,2322073601135⟩⟩,
        ⟨⟨true,74260194856⟩,⟨true,74182011196⟩⟩, ⟨⟨false,11003405673⟩,⟨false,11015627950⟩⟩,
        ⟨⟨true,598758322⟩,⟨true,597037271⟩⟩, ⟨⟨false,91351017⟩,⟨false,91593607⟩⟩,
        ⟨⟨true,5771554⟩,⟨true,5738049⟩⟩, ⟨⟨false,894850⟩,⟨false,899500⟩⟩,
        ⟨⟨true,60781⟩,⟨true,60026⟩⟩, ⟨⟨false,9434⟩,⟨false,9680⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,2007839424479⟩,⟨false,2008328164258⟩⟩, [
        ⟨⟨false,1999138246926⟩,⟨false,1999620718500⟩⟩,
        ⟨⟨true,183513418436⟩,⟨true,183381551275⟩⟩,
        ⟨⟨false,17354094106⟩,⟨false,17378943095⟩⟩, ⟨⟨true,1691214319⟩,⟨true,1687237753⟩⟩,
        ⟨⟨false,167834023⟩,⟨false,168418713⟩⟩, ⟨⟨true,17098187⟩,⟨true,17016279⟩⟩,
        ⟨⟨false,1752665⟩,⟨false,1763824⟩⟩, ⟨⟨true,184395⟩,⟨true,182878⟩⟩,
        ⟨⟨false,19276⟩,⟨false,19505⟩⟩, ⟨⟨true,2099⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2007839424479⟩,⟨false,2008328164258⟩⟩,
        ⟨⟨true,184360841351⟩,⟨true,184227626304⟩⟩,
        ⟨⟨false,17438265881⟩,⟨false,17463338047⟩⟩, ⟨⟨true,1699782561⟩,⟨true,1695772738⟩⟩,
        ⟨⟨false,168713232⟩,⟨false,169302606⟩⟩, ⟨⟨true,17190583⟩,⟨true,17108037⟩⟩,
        ⟨⟨false,1762346⟩,⟨false,1773590⟩⟩, ⟨⟨true,185436⟩,⟨true,183908⟩⟩,
        ⟨⟨false,19387⟩,⟨false,19617⟩⟩, ⟨⟨true,2112⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2898265845105⟩,⟨false,2898977932800⟩⟩, [
        ⟨⟨false,2888921534307⟩,⟨false,2889625796241⟩⟩,
        ⟨⟨true,214031902558⟩,⟨true,213848840409⟩⟩,
        ⟨⟨false,18638485512⟩,⟨false,18668753569⟩⟩, ⟨⟨true,1750902408⟩,⟨true,1746493805⟩⟩,
        ⟨⟨false,170709268⟩,⟨false,171326274⟩⟩, ⟨⟨true,17244643⟩,⟨true,17160374⟩⟩,
        ⟨⟨false,1760038⟩,⟨false,1771396⟩⟩, ⟨⟨true,184815⟩,⟨true,183245⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19554⟩⟩, ⟨⟨true,2131⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2898265845105⟩,⟨false,2898977932800⟩⟩,
        ⟨⟨true,214909156271⟩,⟨true,214724593038⟩⟩,
        ⟨⟨false,18724097681⟩,⟨false,18754601397⟩⟩, ⟨⟨true,1759543806⟩,⟨true,1755101006⟩⟩,
        ⟨⟨false,171592180⟩,⟨false,172213935⟩⟩, ⟨⟨true,17337238⟩,⟨true,17252323⟩⟩,
        ⟨⟨false,1769727⟩,⟨false,1781173⟩⟩, ⟨⟨true,185856⟩,⟨true,184276⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19666⟩⟩, ⟨⟨true,2144⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3249017744196⟩,⟨false,3249840972561⟩⟩, [
        ⟨⟨false,3239523998140⟩,⟨false,3240339453689⟩⟩,
        ⟨⟨true,205627603475⟩,⟨true,205427520419⟩⟩,
        ⟨⟨false,18936791720⟩,⟨false,18967803826⟩⟩, ⟨⟨true,1738552161⟩,⟨true,1734091618⟩⟩,
        ⟨⟨false,171264480⟩,⟨false,171885542⟩⟩, ⟨⟨true,17218394⟩,⟨true,17133794⟩⟩,
        ⟨⟨false,1761304⟩,⟨false,1772724⟩⟩, ⟨⟨true,184769⟩,⟨true,183151⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19587⟩⟩, ⟨⟨true,2147⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3249017744196⟩,⟨false,3249840972561⟩⟩,
        ⟨⟨true,206498656398⟩,⟨true,206297091019⟩⟩,
        ⟨⟨false,19022683021⟩,⟨false,19053930087⟩⟩, ⟨⟨true,1747180384⟩,⟨true,1742685564⟩⟩,
        ⟨⟨false,172148034⟩,⟨false,172773856⟩⟩, ⟨⟨true,17310957⟩,⟨true,17225710⟩⟩,
        ⟨⟨false,1770996⟩,⟨false,1782503⟩⟩, ⟨⟨true,185810⟩,⟨true,184182⟩⟩,
        ⟨⟨false,19373⟩,⟨false,19699⟩⟩, ⟨⟨true,2160⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3371740585856⟩,⟨false,3372620361785⟩⟩, [
        ⟨⟨false,3361807608397⟩,⟨false,3362679888991⟩⟩,
        ⟨⟨true,195480524902⟩,⟨true,195275747540⟩⟩,
        ⟨⟨false,19812777753⟩,⟨false,19844530837⟩⟩, ⟨⟨true,1659978799⟩,⟨true,1655439513⟩⟩,
        ⟨⟨false,178563285⟩,⟨false,179194233⟩⟩, ⟨⟨true,16519147⟩,⟨true,16432999⟩⟩,
        ⟨⟨false,1830090⟩,⟨false,1841770⟩⟩, ⟨⟨true,177861⟩,⟨true,176180⟩⟩,
        ⟨⟨false,19951⟩,⟨false,20325⟩⟩, ⟨⟨true,2097⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3371740585856⟩,⟨false,3372620361785⟩⟩,
        ⟨⟨true,196312182056⟩,⟨true,196105925882⟩⟩,
        ⟨⟨false,19902329975⟩,⟨false,19934317182⟩⟩, ⟨⟨true,1668256083⟩,⟨true,1663682641⟩⟩,
        ⟨⟨false,179481374⟩,⟨false,180117108⟩⟩, ⟨⟨true,16608237⟩,⟨true,16521429⟩⟩,
        ⟨⟨false,1840140⟩,⟨false,1851905⟩⟩, ⟨⟨true,178867⟩,⟨true,177171⟩⟩,
        ⟨⟨false,20065⟩,⟨false,20439⟩⟩, ⟨⟨true,2108⟩,⟨true,1896⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,1017907249152⟩,⟨false,1022202216448⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1017907249152⟩,⟨false,1022202216448⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z89B1
