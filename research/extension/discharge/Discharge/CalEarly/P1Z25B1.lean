import Discharge.CalEarly.P1Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z25B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z25D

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

private def midA : Iv := ⟨⟨false,7207295216223⟩,⟨false,7210556324217⟩⟩
private def halfA : Iv := ⟨⟨false,3665342824394⟩,⟨false,3665382286175⟩⟩
private def midB : Iv := ⟨⟨false,14668807994757⟩,⟨false,14672186420621⟩⟩
private def halfB : Iv := ⟨⟨false,3796169954136⟩,⟨false,3796247810234⟩⟩
private def midDiff : Iv := ⟨⟨true,7461630096407⟩,⟨true,7461512778533⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706172734171⟩,⟨true,3706110266006⟩⟩,
    ⟨⟨false,128641566395⟩,⟨false,128641656023⟩⟩, ⟨⟨false,433275062⟩,⟨false,433458960⟩⟩,
    ⟨⟨true,20274447⟩,⟨true,20272414⟩⟩, ⟨⟨true,481973⟩,⟨true,481795⟩⟩,
    ⟨⟨false,23890⟩,⟨false,23899⟩⟩, ⟨⟨false,527⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706108498811⟩,⟨false,3706174556687⟩⟩,
    ⟨⟨false,129400151930⟩,⟨false,129400849355⟩⟩, ⟨⟨false,817625307⟩,⟨false,817784618⟩⟩,
    ⟨⟨true,15727644⟩,⟨true,15725978⟩⟩, ⟨⟨true,772942⟩,⟨true,772833⟩⟩,
    ⟨⟨false,15006⟩,⟨false,15013⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,933010040987⟩,⟨false,933310032924⟩⟩, [
        ⟨⟨false,929190754412⟩,⟨false,929496010052⟩⟩,
        ⟨⟨true,82743564801⟩,⟨true,82655683450⟩⟩, ⟨⟨false,7607888092⟩,⟨false,7623452043⟩⟩,
        ⟨⟨true,724100587⟩,⟨true,721774137⟩⟩, ⟨⟨false,70283718⟩,⟨false,70606001⟩⟩,
        ⟨⟨true,7038896⟩,⟨true,6995967⟩⟩, ⟨⟨false,709209⟩,⟨false,714822⟩⟩,
        ⟨⟨true,73727⟩,⟨true,72980⟩⟩, ⟨⟨false,7590⟩,⟨false,7717⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,933010040987⟩,⟨false,933310032924⟩⟩,
        ⟨⟨true,83106043810⟩,⟨true,83017898808⟩⟩, ⟨⟨false,7643163032⟩,⟨false,7658800219⟩⟩,
        ⟨⟨true,727624776⟩,⟨true,725285742⟩⟩, ⟨⟨false,70639746⟩,⟨false,70963904⟩⟩,
        ⟨⟨true,7075803⟩,⟨true,7032613⟩⟩, ⟨⟨false,713029⟩,⟨false,718675⟩⟩,
        ⟨⟨true,74135⟩,⟨true,73378⟩⟩, ⟨⟨false,7632⟩,⟨false,7759⟩⟩, ⟨⟨true,836⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1608542619767⟩,⟨false,1608923312702⟩⟩, [
        ⟨⟨false,1604294827576⟩,⟨false,1604681212421⟩⟩,
        ⟨⟨true,103999819788⟩,⟨true,103860561123⟩⟩, ⟨⟨false,8461667919⟩,⟨false,8481927592⟩⟩,
        ⟨⟨true,762626813⟩,⟨true,759958389⟩⟩, ⟨⟨false,72092970⟩,⟨false,72439243⟩⟩,
        ⟨⟨true,7129484⟩,⟨true,7084878⟩⟩, ⟨⟨false,713674⟩,⟨false,719435⟩⟩,
        ⟨⟨true,73988⟩,⟨true,73192⟩⟩, ⟨⟨false,7583⟩,⟨false,7758⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1608542619767⟩,⟨false,1608923312702⟩⟩,
        ⟨⟨true,104381518925⟩,⟨true,104241933965⟩⟩, ⟨⟨false,8497850692⟩,⟨false,8518190311⟩⟩,
        ⟨⟨true,766196177⟩,⟨true,763514622⟩⟩, ⟨⟨false,72451250⟩,⟨false,72799435⟩⟩,
        ⟨⟨true,7166511⟩,⟨true,7121637⟩⟩, ⟨⟨false,717500⟩,⟨false,723295⟩⟩,
        ⟨⟨true,74396⟩,⟨true,73591⟩⟩, ⟨⟨false,7625⟩,⟨false,7800⟩⟩, ⟨⟨true,868⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2046604538526⟩,⟨false,2047045209299⟩⟩, [
        ⟨⟨false,2042140892216⟩,⟨false,2042587636688⟩⟩,
        ⟨⟨true,92407447165⟩,⟨true,92233866776⟩⟩, ⟨⟨false,8891784294⟩,⟨false,8914045039⟩⟩,
        ⟨⟨true,744369204⟩,⟨true,741560381⟩⟩, ⟨⟨false,72926386⟩,⟨false,73282344⟩⟩,
        ⟨⟨true,7089700⟩,⟨true,7044402⟩⟩, ⟨⟨false,715616⟩,⟨false,721459⟩⟩,
        ⟨⟨true,73909⟩,⟨true,73064⟩⟩, ⟨⟨false,7570⟩,⟨false,7793⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2046604538526⟩,⟨false,2047045209299⟩⟩,
        ⟨⟨true,92779957112⟩,⟨true,92606091005⟩⟩, ⟨⟨false,8928385446⟩,⟨false,8950728126⟩⟩,
        ⟨⟨true,747918580⟩,⟨true,745096450⟩⟩, ⟨⟨false,73285650⟩,⟨false,73643533⟩⟩,
        ⟨⟨true,7126677⟩,⟨true,7081110⟩⟩, ⟨⟨false,719444⟩,⟨false,725321⟩⟩,
        ⟨⟨true,74317⟩,⟨true,73463⟩⟩, ⟨⟨false,7612⟩,⟨false,7835⟩⟩, ⟨⟨true,884⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2301024095660⟩,⟨false,2301561437815⟩⟩, [
        ⟨⟨false,2295609639876⟩,⟨false,2296154138807⟩⟩,
        ⟨⟨true,70912339774⟩,⟨true,70713296246⟩⟩, ⟨⟨false,10786523890⟩,⟨false,10812186303⟩⟩,
        ⟨⟨true,571260565⟩,⟨true,568022680⟩⟩, ⟨⟨false,89253760⟩,⟨false,89668919⟩⟩,
        ⟨⟨true,5506487⟩,⟨true,5453265⟩⟩, ⟨⟨false,872765⟩,⟨false,879673⟩⟩,
        ⟨⟨true,58012⟩,⟨true,57005⟩⟩, ⟨⟨false,9187⟩,⟨false,9468⟩⟩, ⟨⟨true,734⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2301024095660⟩,⟨false,2301561437815⟩⟩,
        ⟨⟨true,71197967160⟩,⟨true,70998682509⟩⟩, ⟨⟨false,10831325020⟩,⟨false,10857065860⟩⟩,
        ⟨⟨true,574014949⟩,⟨true,570762567⟩⟩, ⟨⟨false,89691933⟩,⟨false,90109295⟩⟩,
        ⟨⟨true,5535476⟩,⟨true,5481944⟩⟩, ⟨⟨false,877417⟩,⟨false,884360⟩⟩,
        ⟨⟨true,58335⟩,⟨true,57319⟩⟩, ⟨⟨false,9240⟩,⟨false,9517⟩⟩, ⟨⟨true,737⟩,⟨true,540⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1948655236483⟩,⟨false,1949637954356⟩⟩, [
        ⟨⟨false,1940232232005⟩,⟨false,1941214825552⟩⟩,
        ⟨⟨true,177913601359⟩,⟨true,177649205601⟩⟩,
        ⟨⟨false,16783045636⟩,⟨false,16827945990⟩⟩, ⟨⟨true,1635785737⟩,⟨true,1629184431⟩⟩,
        ⟨⟨false,161829474⟩,⟨false,162738052⟩⟩, ⟨⟨true,16506890⟩,⟨true,16386134⟩⟩,
        ⟨⟨false,1685728⟩,⟨false,1701478⟩⟩, ⟨⟨true,177749⟩,⟨true,175697⟩⟩,
        ⟨⟨false,18497⟩,⟨false,18791⟩⟩, ⟨⟨true,2023⟩,⟨true,1946⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1948655236483⟩,⟨false,1949637954356⟩⟩,
        ⟨⟨true,178732470429⟩,⟨true,178466939557⟩⟩,
        ⟨⟨false,16864280852⟩,⟨false,16909418554⟩⟩, ⟨⟨true,1644050125⟩,⟨true,1637410798⟩⟩,
        ⟨⟨false,162675861⟩,⟨false,163589934⟩⟩, ⟨⟨true,16595881⟩,⟨true,16474364⟩⟩,
        ⟨⟨false,1695025⟩,⟨false,1710875⟩⟩, ⟨⟨true,178750⟩,⟨true,176684⟩⟩,
        ⟨⟨false,18603⟩,⟨false,18896⟩⟩, ⟨⟨true,2035⟩,⟨true,1961⟩⟩,
        ⟨⟨false,190⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2829301110365⟩,⟨false,2830581929725⟩⟩, [
        ⟨⟨false,2820245303167⟩,⟨false,2821525777887⟩⟩,
        ⟨⟨true,208000775794⟩,⟨true,207642771827⟩⟩,
        ⟨⟨false,18044060178⟩,⟨false,18097166574⟩⟩, ⟨⟨true,1694442933⟩,⟨true,1687238019⟩⟩,
        ⟨⟨false,164641127⟩,⟨false,165592341⟩⟩, ⟨⟨true,16650534⟩,⟨true,16526802⟩⟩,
        ⟨⟨false,1692911⟩,⟨false,1708898⟩⟩, ⟨⟨true,178162⟩,⟨true,176053⟩⟩,
        ⟨⟨false,18498⟩,⟨false,18840⟩⟩, ⟨⟨true,2055⟩,⟨true,1930⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2829301110365⟩,⟨false,2830581929725⟩⟩,
        ⟨⟨true,208848902419⟩,⟨true,208489639048⟩⟩,
        ⟨⟨false,18126706605⟩,⟨false,18180062715⟩⟩, ⟨⟨true,1702778939⟩,⟨true,1695535017⟩⟩,
        ⟨⟨false,165491130⟩,⟨false,166447916⟩⟩, ⟨⟨true,16739719⟩,⟨true,16615220⟩⟩,
        ⟨⟨false,1702218⟩,⟨false,1718306⟩⟩, ⟨⟨true,179164⟩,⟨true,177040⟩⟩,
        ⟨⟨false,18604⟩,⟨false,18945⟩⟩, ⟨⟨true,2067⟩,⟨true,1945⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3182927168330⟩,⟨false,3184341428177⟩⟩, [
        ⟨⟨false,3173719518523⟩,⟨false,3175133855027⟩⟩,
        ⟨⟨true,199496180081⟩,⟨true,199104115150⟩⟩,
        ⟨⟨false,18346399462⟩,⟨false,18401071902⟩⟩, ⟨⟨true,1681915904⟩,⟨true,1674614664⟩⟩,
        ⟨⟨false,165204509⟩,⟨false,166162249⟩⟩, ⟨⟨true,16623894⟩,⟨true,16499692⟩⟩,
        ⟨⟨false,1694197⟩,⟨false,1710252⟩⟩, ⟨⟨true,178116⟩,⟨true,175959⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18873⟩⟩, ⟨⟨true,2071⟩,⟨true,1898⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3182927168330⟩,⟨false,3184341428177⟩⟩,
        ⟨⟨true,200338003132⟩,⟨true,199944704064⟩⟩,
        ⟨⟨false,18429329663⟩,⟨false,18484251244⟩⟩, ⟨⟨true,1690238515⟩,⟨true,1682898169⟩⟩,
        ⟨⟨false,166055169⟩,⟨false,167018487⟩⟩, ⟨⟨true,16713047⟩,⟨true,16588077⟩⟩,
        ⟨⟨false,1703508⟩,⟨false,1719663⟩⟩, ⟨⟨true,179118⟩,⟨true,176945⟩⟩,
        ⟨⟨false,18589⟩,⟨false,18978⟩⟩, ⟨⟨true,2083⟩,⟨true,1913⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3309093282301⟩,⟨false,3310595128429⟩⟩, [
        ⟨⟨false,3299433032681⟩,⟨false,3300935597276⟩⟩,
        ⟨⟨true,189057861073⟩,⟨true,188652440827⟩⟩,
        ⟨⟨false,19248089989⟩,⟨false,19304724483⟩⟩, ⟨⟨true,1600992413⟩,⟨true,1593463580⟩⟩,
        ⟨⟨false,172724917⟩,⟨false,173709941⟩⟩, ⟨⟨true,15903191⟩,⟨true,15775431⟩⟩,
        ⟨⟨false,1765108⟩,⟨false,1781653⟩⟩, ⟨⟨true,170996⟩,⟨true,168745⟩⟩,
        ⟨⟨false,19193⟩,⟨false,19634⟩⟩, ⟨⟨true,2018⟩,⟨true,1796⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3309093282301⟩,⟨false,3310595128429⟩⟩,
        ⟨⟨true,189859069207⟩,⟨true,189452426509⟩⟩,
        ⟨⟨false,19334796041⟩,⟨false,19391679835⟩⟩, ⟨⟨true,1608952955⟩,⟨true,1601384874⟩⟩,
        ⟨⟨false,173611208⟩,⟨false,174601887⟩⟩, ⟨⟨true,15988760⟩,⟨true,15860215⟩⟩,
        ⟨⟨false,1774789⟩,⟨false,1791433⟩⟩, ⟨⟨true,171957⟩,⟨true,169695⟩⟩,
        ⟨⟨false,19303⟩,⟨false,19743⟩⟩, ⟨⟨true,2029⟩,⟨true,1811⟩⟩,
        ⟨⟨false,146⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,429496729600⟩,⟨true,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,429496729600⟩,⟨true,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z25B1
