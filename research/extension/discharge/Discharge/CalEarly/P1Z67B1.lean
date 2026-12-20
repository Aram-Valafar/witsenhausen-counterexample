import Discharge.CalEarly.P1Z67D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z67B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z67D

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

private def midA : Iv := ⟨⟨false,7420860644836⟩,⟨false,7422491480189⟩⟩
private def halfA : Iv := ⟨⟨false,3667908846353⟩,⟨false,3667928719068⟩⟩
private def midB : Iv := ⟨⟨false,14890021588293⟩,⟨false,14891711356344⟩⟩
private def halfB : Iv := ⟨⟨false,3801252097098⟩,⟨false,3801291157091⟩⟩
private def midDiff : Iv := ⟨⟨true,7469219876157⟩,⟨true,7469160943454⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710271796693⟩,⟨true,3710238438280⟩⟩,
    ⟨⟨false,128647276175⟩,⟨false,128647322163⟩⟩, ⟨⟨false,445293589⟩,⟨false,445385640⟩⟩,
    ⟨⟨true,20142125⟩,⟨true,20141103⟩⟩, ⟨⟨true,493050⟩,⟨true,492959⟩⟩,
    ⟨⟨false,23595⟩,⟨false,23602⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710239222516⟩,⟨false,3710271026285⟩⟩,
    ⟨⟨false,129445429691⟩,⟨false,129445781436⟩⟩, ⟨⟨false,828044969⟩,⟨false,828124682⟩⟩,
    ⟨⟨true,15620300⟩,⟨true,15619459⟩⟩, ⟨⟨true,779635⟩,⟨true,779579⟩⟩,
    ⟨⟨false,14827⟩,⟨false,14832⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,951873399297⟩,⟨false,952030988812⟩⟩, [
        ⟨⟨false,947973915959⟩,⟨false,948135279916⟩⟩,
        ⟨⟨true,84437508604⟩,⟨true,84386001067⟩⟩, ⟨⟨false,7772059877⟩,⟨false,7782268437⟩⟩,
        ⟨⟨true,739394531⟩,⟨true,737751657⟩⟩, ⟨⟨false,71872499⟩,⟨false,72112275⟩⟩,
        ⟨⟨true,7190035⟩,⟨true,7156817⟩⟩, ⟨⟨false,725736⟩,⟨false,730224⟩⟩,
        ⟨⟨true,75317⟩,⟨true,74696⟩⟩, ⟨⟨false,7771⟩,⟨false,7880⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,951873399297⟩,⟨false,952030988812⟩⟩,
        ⟨⟨true,84807851326⟩,⟨true,84756027811⟩⟩, ⟨⟨false,7808112578⟩,⟨false,7818390423⟩⟩,
        ⟨⟨true,742996317⟩,⟨true,741342081⟩⟩, ⟨⟨false,72236632⟩,⟨false,72478081⟩⟩,
        ⟨⟨true,7227757⟩,⟨true,7194308⟩⟩, ⟨⟨false,729644⟩,⟨false,734164⟩⟩,
        ⟨⟨true,75733⟩,⟨true,75109⟩⟩, ⟨⟨false,7817⟩,⟨false,7926⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1632169938031⟩,⟨false,1632374475692⟩⟩, [
        ⟨⟨false,1627838147633⟩,⟨false,1628046059672⟩⟩,
        ⟨⟨true,105873717270⟩,⟨true,105789610117⟩⟩, ⟨⟨false,8634835989⟩,⟨false,8648600125⟩⟩,
        ⟨⟨true,778284251⟩,⟨true,776366762⟩⟩, ⟨⟨false,73703147⟩,⟨false,73962969⟩⟩,
        ⟨⟨true,7281480⟩,⟨true,7246816⟩⟩, ⟨⟨false,730257⟩,⟨false,734881⟩⟩,
        ⟨⟨true,75581⟩,⟨true,74910⟩⟩, ⟨⟨false,7764⟩,⟨false,7921⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1632169938031⟩,⟨false,1632374475692⟩⟩,
        ⟨⟨true,106263484584⟩,⟨true,106178987347⟩⟩, ⟨⟨false,8671806199⟩,⟨false,8685646414⟩⟩,
        ⟨⟨true,781931687⟩,⟨true,780002314⟩⟩, ⟨⟨false,74069555⟩,⟨false,74331086⟩⟩,
        ⟨⟨true,7319324⟩,⟨true,7284422⟩⟩, ⟨⟨false,734172⟩,⟨false,738827⟩⟩,
        ⟨⟨true,75997⟩,⟨true,75324⟩⟩, ⟨⟨false,7810⟩,⟨false,7967⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2067582927229⟩,⟨false,2067828607409⟩⟩, [
        ⟨⟨false,2063037428811⟩,⟨false,2063286576704⟩⟩,
        ⟨⟨true,94370826293⟩,⟨true,94264747898⟩⟩, ⟨⟨false,9061283667⟩,⟨false,9076382911⟩⟩,
        ⟨⟨true,760188262⟩,⟨true,758167530⟩⟩, ⟨⟨false,74529122⟩,⟨false,74796521⟩⟩,
        ⟨⟨true,7242047⟩,⟨true,7206813⟩⟩, ⟨⟨false,732182⟩,⟨false,736881⟩⟩,
        ⟨⟨true,75503⟩,⟨true,74784⟩⟩, ⟨⟨false,7751⟩,⟨false,7956⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2067582927229⟩,⟨false,2067828607409⟩⟩,
        ⟨⟨true,94751497312⟩,⟨true,94645063892⟩⟩, ⟨⟨false,9098668043⟩,⟨false,9113845285⟩⟩,
        ⟨⟨true,763815902⟩,⟨true,761783136⟩⟩, ⟨⟨false,74896510⟩,⟨false,75165624⟩⟩,
        ⟨⟨true,7279840⟩,⟨true,7244370⟩⟩, ⟨⟨false,736098⟩,⟨false,740830⟩⟩,
        ⟨⟨true,75919⟩,⟨true,75198⟩⟩, ⟨⟨false,7797⟩,⟨false,8002⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317150057814⟩,⟨false,2317454957090⟩⟩, [
        ⟨⟨false,2311673126182⟩,⟨false,2311982150266⟩⟩,
        ⟨⟨true,73293565457⟩,⟨true,73172377309⟩⟩, ⟨⟨false,10918519167⟩,⟨false,10935546333⟩⟩,
        ⟨⟨true,590557320⟩,⟨true,588293243⟩⟩, ⟨⟨false,90524749⟩,⟨false,90829158⟩⟩,
        ⟨⟨true,5691246⟩,⟨true,5650677⟩⟩, ⟨⟨false,886100⟩,⟨false,891566⟩⟩,
        ⟨⟨true,59935⟩,⟨true,59085⟩⟩, ⟨⟨false,9336⟩,⟨false,9592⟩⟩, ⟨⟨true,758⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2317150057814⟩,⟨false,2317454957090⟩⟩,
        ⟨⟨true,73589149534⟩,⟨true,73467638640⟩⟩, ⟨⟨false,10963932271⟩,⟨false,10981032748⟩⟩,
        ⟨⟨true,593406678⟩,⟨true,591129750⟩⟩, ⟨⟨false,90969384⟩,⟨false,91275718⟩⟩,
        ⟨⟨true,5721220⟩,⟨true,5680381⟩⟩, ⟨⟨false,890822⟩,⟨false,896324⟩⟩,
        ⟨⟨true,60268⟩,⟨true,59417⟩⟩, ⟨⟨false,9391⟩,⟨false,9647⟩⟩, ⟨⟨true,760⟩,⟨true,565⟩⟩,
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
    ⟨true, ⟨⟨false,1994478204169⟩,⟨false,1995139853116⟩⟩, [
        ⟨⟨false,1985839965875⟩,⟨false,1986497253822⟩⟩,
        ⟨⟨true,182253601240⟩,⟨true,182077216062⟩⟩,
        ⟨⟨false,17223291503⟩,⟨false,17254845075⟩⟩, ⟨⟨true,1678717978⟩,⟨true,1673863258⟩⟩,
        ⟨⟨false,166443537⟩,⟨false,167136841⟩⟩, ⟨⟨true,16964647⟩,⟨true,16869666⟩⟩,
        ⟨⟨false,1737022⟩,⟨false,1749735⟩⟩, ⟨⟨true,182890⟩,⟨true,181192⟩⟩,
        ⟨⟨false,19092⟩,⟨false,19345⟩⟩, ⟨⟨true,2084⟩,⟨true,2013⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1994478204169⟩,⟨false,1995139853116⟩⟩,
        ⟨⟨true,183094509848⟩,⟨true,182916834704⟩⟩,
        ⟨⟨false,17306790272⟩,⟨false,17338573098⟩⟩, ⟨⟨true,1687216849⟩,⟨true,1682327132⟩⟩,
        ⟨⟨false,167315143⟩,⟨false,168013425⟩⟩, ⟨⟨true,17056265⟩,⟨true,16960607⟩⟩,
        ⟨⟨false,1746616⟩,⟨false,1759413⟩⟩, ⟨⟨true,183926⟩,⟨true,182215⟩⟩,
        ⟨⟨false,19202⟩,⟨false,19454⟩⟩, ⟨⟨true,2094⟩,⟨true,2025⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2882711141560⟩,⟨false,2883622772945⟩⟩, [
        ⟨⟨false,2873432101295⟩,⟨false,2874338235859⟩⟩,
        ⟨⟨true,212675380642⟩,⟨true,212434055282⟩⟩,
        ⟨⟨false,18502148427⟩,⟨false,18540028467⟩⟩, ⟨⟨true,1738173946⟩,⟨true,1732831056⟩⟩,
        ⟨⟨false,169303370⟩,⟨false,170032383⟩⟩, ⟨⟨true,17110468⟩,⟨true,17012923⟩⟩,
        ⟨⟨false,1744347⟩,⟨false,1757272⟩⟩, ⟨⟨true,183308⟩,⟨true,181557⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19394⟩⟩, ⟨⟨true,2116⟩,⟨true,1997⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2882711141560⟩,⟨false,2883622772945⟩⟩,
        ⟨⟨true,213545985448⟩,⟨true,213303225730⟩⟩,
        ⟨⟨false,18587080722⟩,⟨false,18625202512⟩⟩, ⟨⟨true,1746745610⟩,⟨true,1741366771⟩⟩,
        ⟨⟨false,170178659⟩,⟨false,170912720⟩⟩, ⟨⟨true,17202285⟩,⟨true,17104055⟩⟩,
        ⟨⟨false,1753952⟩,⟨false,1766961⟩⟩, ⟨⟨true,184345⟩,⟨true,182580⟩⟩,
        ⟨⟨false,19203⟩,⟨false,19503⟩⟩, ⟨⟨true,2126⟩,⟨true,2009⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3234098444071⟩,⟨false,3235128993552⟩⟩, [
        ⟨⟨false,3224669398548⟩,⟨false,3225694619467⟩⟩,
        ⟨⟨true,204248819110⟩,⟨true,203985100398⟩⟩,
        ⟨⟨false,18801349941⟩,⟨false,18840231729⟩⟩, ⟨⟨true,1725784432⟩,⟨true,1720375780⟩⟩,
        ⟨⟨false,169860396⟩,⟨false,170594238⟩⟩, ⟨⟨true,17084134⟩,⟨true,16986213⟩⟩,
        ⟨⟨false,1745618⟩,⟨false,1758608⟩⟩, ⟨⟨true,183262⟩,⟨true,181463⟩⟩,
        ⟨⟨false,19078⟩,⟨false,19427⟩⟩, ⟨⟨true,2132⟩,⟨true,1965⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3234098444071⟩,⟨false,3235128993552⟩⟩,
        ⟨⟨true,205113199036⟩,⟨true,204848066706⟩⟩,
        ⟨⟨false,18886562463⟩,⟨false,18925685310⟩⟩, ⟨⟨true,1734342871⟩,⟨true,1728898184⟩⟩,
        ⟨⟨false,170736332⟩,⟨false,171475226⟩⟩, ⟨⟨true,17175919⟩,⟨true,17077311⟩⟩,
        ⟨⟨false,1755225⟩,⟨false,1768298⟩⟩, ⟨⟨true,184299⟩,⟨true,182486⟩⟩,
        ⟨⟨false,19188⟩,⟨false,19536⟩⟩, ⟨⟨true,2142⟩,⟨true,1977⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3357577513833⟩,⟨false,3358674788556⟩⟩, [
        ⟨⟨false,3347706257266⟩,⟨false,3348798590983⟩⟩,
        ⟨⟨true,194037772132⟩,⟨true,193766647039⟩⟩,
        ⟨⟨false,19682982143⟩,⟨false,19722985340⟩⟩, ⟨⟨true,1646694812⟩,⟨true,1641161156⟩⟩,
        ⟨⟨false,177207882⟩,⟨false,177957000⟩⟩, ⟨⟨true,16380171⟩,⟨true,16280083⟩⟩,
        ⟨⟨false,1814872⟩,⟨false,1828190⟩⟩, ⟨⟨true,176308⟩,⟨true,174435⟩⟩,
        ⟨⟨false,19770⟩,⟨false,20169⟩⟩, ⟨⟨true,2080⟩,⟨true,1865⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3357577513833⟩,⟨false,3358674788556⟩⟩,
        ⟨⟨true,194862484603⟩,⟨true,194589952142⟩⟩,
        ⟨⟨false,19771881169⟩,⟨false,19812124919⟩⟩, ⟨⟨true,1654899835⟩,⟨true,1649330181⟩⟩,
        ⟨⟨false,178118602⟩,⟨false,178872804⟩⟩, ⟨⟨true,16468461⟩,⟨true,16367671⟩⟩,
        ⟨⟨false,1824840⟩,⟨false,1838239⟩⟩, ⟨⟨true,177307⟩,⟨true,175421⟩⟩,
        ⟨⟨false,19884⟩,⟨false,20284⟩⟩, ⟨⟨true,2090⟩,⟨true,1877⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,695784701952⟩,⟨false,704374636544⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,695784701952⟩,⟨false,704374636544⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z67B1
