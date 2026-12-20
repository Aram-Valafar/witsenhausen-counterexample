import Discharge.CalEarly.P1Z44D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z44B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z44D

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

private def midA : Iv := ⟨⟨false,7327917342899⟩,⟨false,7331178035367⟩⟩
private def halfA : Iv := ⟨⟨false,3666783318000⟩,⟨false,3666822570332⟩⟩
private def midB : Iv := ⟨⟨false,14793733070873⟩,⟨false,14797110676978⟩⟩
private def halfB : Iv := ⟨⟨false,3799032409970⟩,⟨false,3799110071285⟩⟩
private def midDiff : Iv := ⟨⟨true,7465932641614⟩,⟨true,7465815727972⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708497402178⟩,⟨true,3708433294076⟩⟩,
    ⟨⟨false,128644717361⟩,⟨false,128644805264⟩⟩, ⟨⟨false,440070637⟩,⟨false,440254386⟩⟩,
    ⟨⟨true,20199894⟩,⟨true,20197866⟩⟩, ⟨⟨true,488302⟩,⟨true,488126⟩⟩,
    ⟨⟨false,23722⟩,⟨false,23730⟩⟩, ⟨⟨false,533⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708433830712⟩,⟨false,3708496920855⟩⟩,
    ⟨⟨false,129425536109⟩,⟨false,129426229063⟩⟩, ⟨⟨false,823514749⟩,⟨false,823673977⟩⟩,
    ⟨⟨true,15666702⟩,⟨true,15665045⟩⟩, ⟨⟨true,776754⟩,⟨true,776646⟩⟩,
    ⟨⟨false,14904⟩,⟨false,14910⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,943611569859⟩,⟨false,943914051095⟩⟩, [
        ⟨⟨false,939750639764⟩,⟨false,940058595446⟩⟩,
        ⟨⟨true,83664937848⟩,⟨true,83574267225⟩⟩, ⟨⟨false,7690541039⟩,⟨false,7706586679⟩⟩,
        ⟨⟨true,731818961⟩,⟨true,729424937⟩⟩, ⟨⟨false,71008445⟩,⟨false,71339493⟩⟩,
        ⟨⟨true,7109912⟩,⟨true,7065887⟩⟩, ⟨⟨false,716051⟩,⟨false,721800⟩⟩,
        ⟨⟨true,74423⟩,⟨true,73652⟩⟩, ⟨⟨false,7658⟩,⟨false,7784⟩⟩, ⟨⟨true,838⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,943611569859⟩,⟨false,943914051095⟩⟩,
        ⟨⟨true,84031268240⟩,⟨true,83940333408⟩⟩, ⟨⟨false,7726180802⟩,⟨false,7742300874⟩⟩,
        ⟨⟨true,735378594⟩,⟨true,732971738⟩⟩, ⟨⟨false,71367924⟩,⟨false,71700873⟩⟩,
        ⟨⟨true,7147166⟩,⟨true,7102871⟩⟩, ⟨⟨false,719902⟩,⟨false,725692⟩⟩,
        ⟨⟨true,74834⟩,⟨true,74060⟩⟩, ⟨⟨false,7702⟩,⟨false,7827⟩⟩, ⟨⟨true,843⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1621828392864⟩,⟨false,1622213189028⟩⟩, [
        ⟨⟨false,1617537699330⟩,⟨false,1617928245483⟩⟩,
        ⟨⟨true,104995670145⟩,⟨true,104852170734⟩⟩, ⟨⟨false,8546940630⟩,⟨false,8567777417⟩⟩,
        ⟨⟨true,770445804⟩,⟨true,767703934⟩⟩, ⟨⟨false,72820924⟩,⟨false,73176312⟩⟩,
        ⟨⟨true,7200609⟩,⟨true,7154887⟩⟩, ⟨⟨false,720515⟩,⟨false,726415⟩⟩,
        ⟨⟨true,74684⟩,⟨true,73865⟩⟩, ⟨⟨false,7651⟩,⟨false,7825⟩⟩, ⟨⟨true,870⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1621828392864⟩,⟨false,1622213189028⟩⟩,
        ⟨⟨true,105381269644⟩,⟨true,105237443120⟩⟩, ⟨⟨false,8583489884⟩,⟨false,8604407899⟩⟩,
        ⟨⟨true,774050666⟩,⟨true,771295415⟩⟩, ⟨⟨false,73182656⟩,⟨false,73539984⟩⟩,
        ⟨⟨true,7237981⟩,⟨true,7191985⟩⟩, ⟨⟨false,724371⟩,⟨false,730314⟩⟩,
        ⟨⟨true,75095⟩,⟨true,74273⟩⟩, ⟨⟨false,7695⟩,⟨false,7868⟩⟩, ⟨⟨true,875⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2058380648099⟩,⟨false,2058826240832⟩⟩, [
        ⟨⟨false,2053874658572⟩,⟨false,2054326402771⟩⟩,
        ⟨⟨true,93436490904⟩,⟨true,93258034942⟩⟩, ⟨⟨false,8975909399⟩,⟨false,8998771202⟩⟩,
        ⟨⟨true,752227865⟩,⟨true,749344284⟩⟩, ⟨⟨false,73653067⟩,⟨false,74018215⟩⟩,
        ⟨⟨true,7160856⟩,⟨true,7114437⟩⟩, ⟨⟨false,722456⟩,⟨false,728440⟩⟩,
        ⟨⟨true,74605⟩,⟨true,73737⟩⟩, ⟨⟨false,7638⟩,⟨false,7860⟩⟩, ⟨⟨true,886⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2058380648099⟩,⟨false,2058826240832⟩⟩,
        ⟨⟨true,93812920683⟩,⟨true,93634178265⟩⟩, ⟨⟨false,9012876425⟩,⟨false,9035821425⟩⟩,
        ⟨⟨true,755812750⟩,⟨true,752915614⟩⟩, ⟨⟨false,74015784⟩,⟨false,74382885⟩⟩,
        ⟨⟨true,7198179⟩,⟨true,7151483⟩⟩, ⟨⟨false,726315⟩,⟨false,732342⟩⟩,
        ⟨⟨true,75016⟩,⟨true,74145⟩⟩, ⟨⟨false,7682⟩,⟨false,7903⟩⟩, ⟨⟨true,891⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2310027924543⟩,⟨false,2310569900222⟩⟩, [
        ⟨⟨false,2304580976617⟩,⟨false,2305130210807⟩⟩,
        ⟨⟨true,72169994558⟩,⟨true,71965958777⟩⟩, ⟨⟨false,10850945442⟩,⟨false,10877244683⟩⟩,
        ⟨⟨true,580877863⟩,⟨true,577561646⟩⟩, ⟨⟨false,89818731⟩,⟨false,90243393⟩⟩,
        ⟨⟨true,5592882⟩,⟨true,5538508⟩⟩, ⟨⟨false,878142⟩,⟨false,885195⟩⟩,
        ⟨⟨true,58853⟩,⟨true,57821⟩⟩, ⟨⟨false,9242⟩,⟨false,9518⟩⟩, ⟨⟨true,740⟩,⟨true,545⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2310027924543⟩,⟨false,2310569900222⟩⟩,
        ⟨⟨true,72460421895⟩,⟨true,72256144683⟩⟩, ⟨⟨false,10896031434⟩,⟨false,10922410470⟩⟩,
        ⟨⟨true,583675380⟩,⟨true,580344428⟩⟩, ⟨⟨false,90259624⟩,⟨false,90686515⟩⟩,
        ⟨⟨true,5622284⟩,⟨true,5567595⟩⟩, ⟨⟨false,882818⟩,⟨false,889913⟩⟩,
        ⟨⟨true,59178⟩,⟨true,58144⟩⟩, ⟨⟨false,9295⟩,⟨false,9572⟩⟩, ⟨⟨true,745⟩,⟨true,547⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1974377286633⟩,⟨false,1975381985223⟩⟩, [
        ⟨⟨false,1965823289400⟩,⟨false,1966827283958⟩⟩,
        ⟨⟨true,180479164520⟩,⟨true,180215063358⟩⟩,
        ⟨⟨false,17044957366⟩,⟨false,17089730538⟩⟩, ⟨⟨true,1662954526⟩,⟨true,1656364371⟩⟩,
        ⟨⟨false,164691697⟩,⟨false,165600352⟩⟩, ⟨⟨true,16812377⟩,⟨true,16691385⟩⟩,
        ⟨⟨false,1718638⟩,⟨false,1734443⟩⟩, ⟨⟨true,181340⟩,⟨true,179275⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19184⟩⟩, ⟨⟨true,2065⟩,⟨true,1992⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1974377286633⟩,⟨false,1975381985223⟩⟩,
        ⟨⟨true,181311684890⟩,⟨true,181046396932⟩⟩,
        ⟨⟨false,17127625222⟩,⟨false,17172640982⟩⟩, ⟨⟨true,1671372347⟩,⟨true,1664743570⟩⟩,
        ⟨⟨false,165554561⟩,⟨false,166468794⟩⟩, ⟨⟨true,16903171⟩,⟨true,16781410⟩⟩,
        ⟨⟨false,1728131⟩,⟨false,1744040⟩⟩, ⟨⟨true,182367⟩,⟨true,180286⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19295⟩⟩, ⟨⟨true,2077⟩,⟨true,2002⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2859294544876⟩,⟨false,2860603314670⟩⟩, [
        ⟨⟨false,2850101526986⟩,⟨false,2851409279745⟩⟩,
        ⟨⟨true,210806186087⟩,⟨true,210449922109⟩⟩,
        ⟨⟨false,18318528348⟩,⟨false,18371433296⟩⟩, ⟨⟨true,1722281949⟩,⟨true,1715091158⟩⟩,
        ⟨⟨false,167540210⟩,⟨false,168491433⟩⟩, ⟨⟨true,16958069⟩,⟨true,16834099⟩⟩,
        ⟨⟨false,1725939⟩,⟨false,1741980⟩⟩, ⟨⟨true,181758⟩,⟨true,179638⟩⟩,
        ⟨⟨false,18891⟩,⟨false,19233⟩⟩, ⟨⟨true,2097⟩,⟨true,1976⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2859294544876⟩,⟨false,2860603314670⟩⟩,
        ⟨⟨true,211668301886⟩,⟨true,211310723312⟩⟩,
        ⟨⟨false,18402625755⟩,⟨false,18455785834⟩⟩, ⟨⟨true,1730772424⟩,⟨true,1723542005⟩⟩,
        ⟨⟨false,168406750⟩,⟨false,169363625⟩⟩, ⟨⟨true,17049062⟩,⟨true,16924316⟩⟩,
        ⟨⟨false,1735441⟩,⟨false,1751587⟩⟩, ⟨⟨true,182786⟩,⟨true,180650⟩⟩,
        ⟨⟨false,18998⟩,⟨false,19344⟩⟩, ⟨⟨true,2109⟩,⟨true,1986⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3211645045742⟩,⟨false,3213088737349⟩⟩, [
        ⟨⟨false,3202301586309⟩,⟨false,3203744657197⟩⟩,
        ⟨⟨true,202366048839⟩,⟨true,201976708920⟩⟩,
        ⟨⟨false,18618118746⟩,⟨false,18672536473⟩⟩, ⟨⟨true,1709884465⟩,⟨true,1702600673⟩⟩,
        ⟨⟨false,168097145⟩,⟨false,169054692⟩⟩, ⟨⟨true,16931764⟩,⟨true,16807334⟩⟩,
        ⟨⟨false,1727209⟩,⟨false,1743317⟩⟩, ⟨⟨true,181712⟩,⟨true,179544⟩⟩,
        ⟨⟨false,18876⟩,⟨false,19266⟩⟩, ⟨⟨true,2113⟩,⟨true,1944⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3211645045742⟩,⟨false,3213088737349⟩⟩,
        ⟨⟨true,203221927040⟩,⟨true,202831297130⟩⟩,
        ⟨⟨false,18702496695⟩,⟨false,18757168887⟩⟩, ⟨⟨true,1718361711⟩,⟨true,1711038198⟩⟩,
        ⟨⟨false,168964333⟩,⟨false,169927538⟩⟩, ⟨⟨true,17022724⟩,⟨true,16897517⟩⟩,
        ⟨⟨false,1736712⟩,⟨false,1752926⟩⟩, ⟨⟨true,182740⟩,⟨true,180556⟩⟩,
        ⟨⟨false,18983⟩,⟨false,19377⟩⟩, ⟨⟨true,2125⟩,⟨true,1954⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3336275869400⟩,⟨false,3337806908679⟩⟩, [
        ⟨⟨false,3326486178753⟩,⟨false,3328017204031⟩⟩,
        ⟨⟨true,192064633385⟩,⟨true,191662446298⟩⟩,
        ⟨⟨false,19507176117⟩,⟨false,19563476896⟩⟩, ⟨⟨true,1630160786⟩,⟨true,1622659438⟩⟩,
        ⟨⟨false,175500565⟩,⟨false,176484138⟩⟩, ⟨⟨true,16222742⟩,⟨true,16094910⟩⟩,
        ⟨⟨false,1796932⟩,⟨false,1813506⟩⟩, ⟨⟨true,174715⟩,⟨true,172454⟩⟩,
        ⟨⟨false,19573⟩,⟨false,20014⟩⟩, ⟨⟨true,2061⟩,⟨true,1844⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3336275869400⟩,⟨false,3337806908679⟩⟩,
        ⟨⟨true,192880501299⟩,⟨true,192477034414⟩⟩,
        ⟨⟨false,19595270947⟩,⟨false,19651826372⟩⟩, ⟨⟨true,1638281856⟩,⟨true,1630740648⟩⟩,
        ⟨⟨false,176402784⟩,⟨false,177392085⟩⟩, ⟨⟨true,16310178⟩,⟨true,16181554⟩⟩,
        ⟨⟨false,1806795⟩,⟨false,1823478⟩⟩, ⟨⟨true,175704⟩,⟨true,173431⟩⟩,
        ⟨⟨false,19684⟩,⟨false,20128⟩⟩, ⟨⟨true,2073⟩,⟨true,1853⟩⟩,
        ⟨⟨false,150⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,206158430208⟩,⟨false,223338299392⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,206158430208⟩,⟨false,223338299392⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z44B0
