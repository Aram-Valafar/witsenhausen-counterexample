import Discharge.CalEarly.P1Z35D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z35B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z35D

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

private def midA : Iv := ⟨⟨false,7272490713142⟩,⟨false,7275751128597⟩⟩
private def halfA : Iv := ⟨⟨false,3666118620347⟩,⟨false,3666157733052⟩⟩
private def midB : Iv := ⟨⟨false,14736323911454⟩,⟨false,14739700971103⟩⟩
private def halfB : Iv := ⟨⟨false,3797714577962⟩,⟨false,3797792109460⟩⟩
private def midDiff : Iv := ⟨⟨true,7463949842509⟩,⟨true,7463833198310⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707426178535⟩,⟨true,3707363374164⟩⟩,
    ⟨⟨false,128643246408⟩,⟨false,128643333164⟩⟩, ⟨⟨false,436950518⟩,⟨false,437134168⟩⟩,
    ⟨⟨true,20234210⟩,⟨true,20232187⟩⟩, ⟨⟨true,485402⟩,⟨true,485226⟩⟩,
    ⟨⟨false,23800⟩,⟨false,23808⟩⟩, ⟨⟨false,531⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707363049628⟩,⟨false,3707426558390⟩⟩,
    ⟨⟨false,129413812420⟩,⟨false,129414502394⟩⟩, ⟨⟨false,820809987⟩,⟨false,820969161⟩⟩,
    ⟨⟨true,15694601⟩,⟨true,15692948⟩⟩, ⟨⟨true,775003⟩,⟨true,774895⟩⟩,
    ⟨⟨false,14951⟩,⟨false,14957⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,938723405546⟩,⟨false,939024663129⟩⟩, [
        ⟨⟨false,934879114486⟩,⟨false,935185708851⟩⟩,
        ⟨⟨true,83268649885⟩,⟨true,83179739870⟩⟩, ⟨⟨false,7657612999⟩,⟨false,7673357039⟩⟩,
        ⟨⟨true,728966289⟩,⟨true,726613660⟩⟩, ⟨⟨false,70764969⟩,⟨false,71090786⟩⟩,
        ⟨⟨true,7088078⟩,⟨true,7044688⟩⟩, ⟨⟨false,714219⟩,⟨false,719885⟩⟩,
        ⟨⟨true,74259⟩,⟨true,73497⟩⟩, ⟨⟨false,7645⟩,⟨false,7771⟩⟩, ⟨⟨true,836⟩,⟨true,785⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,938723405546⟩,⟨false,939024663129⟩⟩,
        ⟨⟨true,83633562481⟩,⟨true,83544386504⟩⟩, ⟨⟨false,7693129731⟩,⟨false,7708947705⟩⟩,
        ⟨⟨true,732515088⟩,⟨true,730149741⟩⟩, ⟨⟨false,71123514⟩,⟨false,71451223⟩⟩,
        ⟨⟨true,7125253⟩,⟨true,7081598⟩⟩, ⟨⟨false,718062⟩,⟨false,723770⟩⟩,
        ⟨⟨true,74668⟩,⟨true,73901⟩⟩, ⟨⟨false,7690⟩,⟨false,7812⟩⟩, ⟨⟨true,842⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1615704762672⟩,⟨false,1616087529609⟩⟩, [
        ⟨⟨false,1611430625390⟩,⟨false,1611819077961⟩⟩,
        ⟨⟨true,104585896464⟩,⟨true,104445163921⟩⟩, ⟨⟨false,8514135105⟩,⟨false,8534608182⟩⟩,
        ⟨⟨true,767626215⟩,⟨true,764929301⟩⟩, ⟨⟨false,72580751⟩,⟨false,72930709⟩⟩,
        ⟨⟨true,7179008⟩,⟨true,7133930⟩⟩, ⟨⟨false,718701⟩,⟨false,724516⟩⟩,
        ⟨⟨true,74521⟩,⟨true,73710⟩⟩, ⟨⟨false,7638⟩,⟨false,7812⟩⟩, ⟨⟨true,868⟩,⟨true,769⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1615704762672⟩,⟨false,1616087529609⟩⟩,
        ⟨⟨true,104970095721⟩,⟨true,104829034132⟩⟩, ⟨⟨false,8550562944⟩,⟨false,8571116728⟩⟩,
        ⟨⟨true,771220358⟩,⟨true,768510175⟩⟩, ⟨⟨false,72941553⟩,⟨false,73293446⟩⟩,
        ⟨⟨true,7216300⟩,⟨true,7170955⟩⟩, ⟨⟨false,722550⟩,⟨false,728407⟩⟩,
        ⟨⟨true,74931⟩,⟨true,74114⟩⟩, ⟨⟨false,7683⟩,⟨false,7853⟩⟩, ⟨⟨true,874⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2052950054047⟩,⟨false,2053393227605⟩⟩, [
        ⟨⟨false,2048460727337⟩,⟨false,2048909972205⟩⟩,
        ⟨⟨true,93024914870⟩,⟨true,92849737236⟩⟩, ⟨⟨false,8942918889⟩,⟨false,8965393153⟩⟩,
        ⟨⟨true,749429652⟩,⟨true,746592464⟩⟩, ⟨⟨false,73411239⟩,⟨false,73770868⟩⟩,
        ⟨⟨true,7139369⟩,⟨true,7093597⟩⟩, ⟨⟨false,720636⟩,⟨false,726534⟩⟩,
        ⟨⟨true,74443⟩,⟨true,73583⟩⟩, ⟨⟨false,7625⟩,⟨false,7847⟩⟩, ⟨⟨true,884⟩,⟨true,737⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2052950054047⟩,⟨false,2053393227605⟩⟩,
        ⟨⟨true,93399955569⟩,⟨true,93224489348⟩⟩, ⟨⟨false,8979763647⟩,⟨false,9002320599⟩⟩,
        ⟨⟨true,753003878⟩,⟨true,750153246⟩⟩, ⟨⟨false,73773021⟩,⟨false,74134598⟩⟩,
        ⟨⟨true,7176613⟩,⟨true,7130573⟩⟩, ⟨⟨false,724488⟩,⟨false,730426⟩⟩,
        ⟨⟨true,74853⟩,⟨true,73986⟩⟩, ⟨⟨false,7670⟩,⟨false,7888⟩⟩, ⟨⟨true,890⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2305867749495⟩,⟨false,2306407413165⟩⟩, [
        ⟨⟨false,2300433618418⟩,⟨false,2300980438520⟩⟩,
        ⟨⟨true,71661346404⟩,⟨true,71460773034⟩⟩, ⟨⟨false,10825675397⟩,⟨false,10851547494⟩⟩,
        ⟨⟨true,577447006⟩,⟨true,574181957⟩⟩, ⟨⟨false,89629894⟩,⟨false,90048490⟩⟩,
        ⟨⟨true,5566899⟩,⟨true,5513238⟩⟩, ⟨⟨false,876704⟩,⟨false,883662⟩⟩,
        ⟨⟨true,58658⟩,⟨true,57634⟩⟩, ⟨⟨false,9232⟩,⟨false,9509⟩⟩, ⟨⟨true,738⟩,⟨true,543⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2305867749495⟩,⟨false,2306407413165⟩⟩,
        ⟨⟨true,71950069296⟩,⟨true,71749251717⟩⟩, ⟨⟨false,10870665553⟩,⟨false,10896616882⟩⟩,
        ⟨⟨true,580231632⟩,⟨true,576951955⟩⟩, ⟨⟨false,90070038⟩,⟨false,90490864⟩⟩,
        ⟨⟨true,5596207⟩,⟨true,5542242⟩⟩, ⟨⟨false,881372⟩,⟨false,888373⟩⟩,
        ⟨⟨true,58981⟩,⟨true,57955⟩⟩, ⟨⟨false,9285⟩,⟨false,9559⟩⟩, ⟨⟨true,744⟩,⟨true,546⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1962507662153⟩,⟨false,1963501850353⟩⟩, [
        ⟨⟨false,1954019785306⟩,⟨false,1955013385773⟩⟩,
        ⟨⟨true,179233867825⟩,⟨true,178971391747⟩⟩,
        ⟨⟨false,16913117776⟩,⟨false,16957620473⟩⟩, ⟨⟨true,1648809553⟩,⟨true,1642262581⟩⟩,
        ⟨⟨false,163168759⟩,⟨false,164070845⟩⟩, ⟨⟨true,16645431⟩,⟨true,16525396⟩⟩,
        ⟨⟨false,1700392⟩,⟨false,1716069⟩⟩, ⟨⟨true,179302⟩,⟨true,177255⟩⟩,
        ⟨⟨false,18665⟩,⟨false,18955⟩⟩, ⟨⟨true,2043⟩,⟨true,1966⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1962507662153⟩,⟨false,1963501850353⟩⟩,
        ⟨⟨true,180059296901⟩,⟨true,179795651536⟩⟩,
        ⟨⟨false,16995021557⟩,⟨false,17039764182⟩⟩, ⟨⟨true,1657143692⟩,⟨true,1650558489⟩⟩,
        ⟨⟨false,164022464⟩,⟨false,164930079⟩⟩, ⟨⟨true,16735200⟩,⟨true,16614406⟩⟩,
        ⟨⟨false,1709778⟩,⟨false,1725549⟩⟩, ⟨⟨true,180312⟩,⟨true,178257⟩⟩,
        ⟨⟨false,18771⟩,⟨false,19067⟩⟩, ⟨⟨true,2051⟩,⟨true,1978⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2845457820307⟩,⟨false,2846753266779⟩⟩, [
        ⟨⟨false,2836334737724⟩,⟨false,2837629299894⟩⟩,
        ⟨⟨true,209422666180⟩,⟨true,209068134285⟩⟩,
        ⟨⟨false,18179060334⟩,⟨false,18231671251⟩⟩, ⟨⟨true,1707707665⟩,⟨true,1700562741⟩⟩,
        ⟨⟨false,165993132⟩,⟨false,166937538⟩⟩, ⟨⟨true,16789727⟩,⟨true,16666735⟩⟩,
        ⟨⟨false,1707610⟩,⟨false,1723524⟩⟩, ⟨⟨true,179716⟩,⟨true,177613⟩⟩,
        ⟨⟨false,18666⟩,⟨false,19004⟩⟩, ⟨⟨true,2075⟩,⟨true,1950⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2845457820307⟩,⟨false,2846753266779⟩⟩,
        ⟨⟨true,210277475923⟩,⟨true,209921648147⟩⟩,
        ⟨⟨false,18262381577⟩,⟨false,18315244857⟩⟩, ⟨⟨true,1716113756⟩,⟨true,1708929606⟩⟩,
        ⟨⟨false,166850470⟩,⟨false,167800481⟩⟩, ⟨⟨true,16879690⟩,⟨true,16755935⟩⟩,
        ⟨⟨false,1717007⟩,⟨false,1733014⟩⟩, ⟨⟨true,180727⟩,⟨true,178615⟩⟩,
        ⟨⟨false,18772⟩,⟨false,19116⟩⟩, ⟨⟨true,2083⟩,⟨true,1962⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3198394002324⟩,⟨false,3199823671524⟩⟩, [
        ⟨⟨false,3189119575497⟩,⟨false,3190548761803⟩⟩,
        ⟨⟨true,200941860292⟩,⟨true,200554107044⟩⟩,
        ⟨⟨false,18480444500⟩,⟨false,18534579002⟩⟩, ⟨⟨true,1695222401⟩,⟨true,1687983608⟩⟩,
        ⟨⟨false,166554587⟩,⟨false,167505382⟩⟩, ⟨⟨true,16763180⟩,⟨true,16639726⟩⟩,
        ⟨⟨false,1708893⟩,⟨false,1724874⟩⟩, ⟨⟨true,179670⟩,⟨true,177519⟩⟩,
        ⟨⟨false,18651⟩,⟨false,19037⟩⟩, ⟨⟨true,2091⟩,⟨true,1918⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3198394002324⟩,⟨false,3199823671524⟩⟩,
        ⟨⟨true,201790388201⟩,⟨true,201401363877⟩⟩,
        ⟨⟨false,18564048568⟩,⟨false,18618434760⟩⟩, ⟨⟨true,1703615141⟩,⟨true,1696337027⟩⟩,
        ⟨⟨false,167412582⟩,⟨false,168368985⟩⟩, ⟨⟨true,16853112⟩,⟨true,16728891⟩⟩,
        ⟨⟨false,1718292⟩,⟨false,1734367⟩⟩, ⟨⟨true,180681⟩,⟨true,178521⟩⟩,
        ⟨⟨false,18757⟩,⟨false,19149⟩⟩, ⟨⟨true,2099⟩,⟨true,1930⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3323728345336⟩,⟨false,3325245450399⟩⟩, [
        ⟨⟨false,3314004453483⟩,⟨false,3315521689695⟩⟩,
        ⟨⟨true,190573829683⟩,⟨true,190173107353⟩⟩,
        ⟨⟨false,19375936819⟩,⟨false,19431973124⟩⟩, ⟨⟨true,1614865172⟩,⟨true,1607406422⟩⟩,
        ⟨⟨false,174021635⟩,⟨false,174998779⟩⟩, ⟨⟨true,16047641⟩,⟨true,15920742⟩⟩,
        ⟨⟨false,1779291⟩,⟨false,1795748⟩⟩, ⟨⟨true,172601⟩,⟨true,170360⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19794⟩⟩, ⟨⟨true,2038⟩,⟨true,1817⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3323728345336⟩,⟨false,3325245450399⟩⟩,
        ⟨⟨true,191382028962⟩,⟨true,190980046052⟩⟩,
        ⟨⟨false,19463289753⟩,⟨false,19519577917⟩⟩, ⟨⟨true,1622898462⟩,⟨true,1615400248⟩⟩,
        ⟨⟨false,174915009⟩,⟨false,175897827⟩⟩, ⟨⟨true,16134014⟩,⟨true,16006330⟩⟩,
        ⟨⟨false,1789056⟩,⟨false,1805611⟩⟩, ⟨⟨true,173573⟩,⟨true,171322⟩⟩,
        ⟨⟨false,19465⟩,⟨false,19910⟩⟩, ⟨⟨true,2046⟩,⟨true,1828⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,85899345920⟩,⟨true,68719476736⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,85899345920⟩,⟨true,68719476736⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z35B1
