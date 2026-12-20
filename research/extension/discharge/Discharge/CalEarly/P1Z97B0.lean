import Discharge.CalEarly.P1Z97D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z97B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z97D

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

private def midA : Iv := ⟨⟨false,7494256797934⟩,⟨false,7495072409356⟩⟩
private def halfA : Iv := ⟨⟨false,3668807430439⟩,⟨false,3668817464478⟩⟩
private def midB : Iv := ⟨⟨false,14966077984824⟩,⟨false,14966923251406⟩⟩
private def halfB : Iv := ⟨⟨false,3803013756447⟩,⟨false,3803033377578⟩⟩
private def midDiff : Iv := ⟨⟨true,7471850842053⟩,⟨true,7471821186888⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711690758344⟩,⟨true,3711673549149⟩⟩,
    ⟨⟨false,128649380817⟩,⟨false,128649404646⟩⟩, ⟨⟨false,449409996⟩,⟨false,449456096⟩⟩,
    ⟨⟨true,20096314⟩,⟨true,20095797⟩⟩, ⟨⟨true,496797⟩,⟨true,496749⟩⟩,
    ⟨⟨false,23494⟩,⟨false,23500⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711674159675⟩,⟨false,3711690151267⟩⟩,
    ⟨⟨false,129461350039⟩,⟨false,129461528017⟩⟩, ⟨⟨false,831617765⟩,⟨false,831657666⟩⟩,
    ⟨⟨true,15583993⟩,⟨true,15583565⟩⟩, ⟨⟨true,781925⟩,⟨true,781893⟩⟩,
    ⟨⟨false,14767⟩,⟨false,14772⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958454967581⟩,⟨false,958539030889⟩⟩, [
        ⟨⟨false,954529201202⟩,⟨false,954616053261⟩⟩,
        ⟨⟨true,85007864180⟩,⟨true,84976731598⟩⟩, ⟨⟨false,7827015590⟩,⟨false,7834170584⟩⟩,
        ⟨⟨true,744253331⟩,⟨true,743004507⟩⟩, ⟨⟨false,72386055⟩,⟨false,72577845⟩⟩,
        ⟨⟨true,7235496⟩,⟨true,7207969⟩⟩, ⟨⟨false,730912⟩,⟨false,734727⟩⟩,
        ⟨⟨true,75768⟩,⟨true,75223⟩⟩, ⟨⟨false,7827⟩,⟨false,7927⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958454967581⟩,⟨false,958539030889⟩⟩,
        ⟨⟨true,85380756160⟩,⟨true,85349277087⟩⟩, ⟨⟨false,7863314888⟩,⟨false,7870536767⟩⟩,
        ⟨⟨true,747878961⟩,⟨true,746619519⟩⟩, ⟨⟨false,72752679⟩,⟨false,72946012⟩⟩,
        ⟨⟨true,7273454⟩,⟨true,7245712⟩⟩, ⟨⟨false,734845⟩,⟨false,738691⟩⟩,
        ⟨⟨true,76186⟩,⟨true,75642⟩⟩, ⟨⟨false,7873⟩,⟨false,7971⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640400865400⟩,⟨false,1640514390689⟩⟩, [
        ⟨⟨false,1636041848853⟩,⟨false,1636157458690⟩⟩,
        ⟨⟨true,106492748892⟩,⟨true,106439589939⟩⟩, ⟨⟨false,8692305379⟩,⟨false,8702367118⟩⟩,
        ⟨⟨true,783217180⟩,⟨true,781732460⟩⟩, ⟨⟨false,74221946⟩,⟨false,74431484⟩⟩,
        ⟨⟨true,7327056⟩,⟨true,7298215⟩⟩, ⟨⟨false,735446⟩,⟨false,739387⟩⟩,
        ⟨⟨true,76032⟩,⟨true,75438⟩⟩, ⟨⟨false,7820⟩,⟨false,7968⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640400865400⟩,⟨false,1640514390689⟩⟩,
        ⟨⟨true,106885115239⟩,⟨true,106831529693⟩⟩, ⟨⟨false,8729524243⟩,⟨false,8739659650⟩⟩,
        ⟨⟨true,786888553⟩,⟨true,785392691⟩⟩, ⟨⟨false,74590847⟩,⟨false,74801973⟩⟩,
        ⟨⟨true,7365133⟩,⟨true,7336076⟩⟩, ⟨⟨false,739386⟩,⟨false,743357⟩⟩,
        ⟨⟨true,76450⟩,⟨true,75857⟩⟩, ⟨⟨false,7866⟩,⟨false,8012⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074910498788⟩,⟨false,2075055597800⟩⟩, [
        ⟨⟨false,2070338342066⟩,⟨false,2070485459277⟩⟩,
        ⟨⟨true,95011763882⟩,⟨true,94943395727⟩⟩, ⟨⟨false,9117957492⟩,⟨false,9128994248⟩⟩,
        ⟨⟨true,765150984⟩,⟨true,763582989⟩⟩, ⟨⟨false,75046820⟩,⟨false,75262797⟩⟩,
        ⟨⟨true,7287661⟩,⟨true,7258314⟩⟩, ⟨⟨false,737369⟩,⟨false,741382⟩⟩,
        ⟨⟨true,75954⟩,⟨true,75312⟩⟩, ⟨⟨false,7807⟩,⟨false,8003⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074910498788⟩,⟨false,2075055597800⟩⟩,
        ⟨⟨true,95395055289⟩,⟨true,95326292676⟩⟩, ⟨⟨false,9155589702⟩,⟨false,9166702021⟩⟩,
        ⟨⟨true,768802597⟩,⟨true,767223306⟩⟩, ⟨⟨false,75416698⟩,⟨false,75634271⟩⟩,
        ⟨⟨true,7325688⟩,⟨true,7296126⟩⟩, ⟨⟨false,741311⟩,⟨false,745355⟩⟩,
        ⟨⟨true,76372⟩,⟨true,75731⟩⟩, ⟨⟨false,7853⟩,⟨false,8047⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322835523444⟩,⟨false,2323021542735⟩⟩, [
        ⟨⟨false,2317338187211⟩,⟨false,2317526645121⟩⟩,
        ⟨⟨true,74070996471⟩,⟨true,73992885364⟩⟩, ⟨⟨false,10963335705⟩,⟨false,10975525748⟩⟩,
        ⟨⟨true,596586561⟩,⟨true,594872765⟩⟩, ⟨⟨false,90943623⟩,⟨false,91184983⟩⟩,
        ⟨⟨true,5746248⟩,⟨true,5712917⟩⟩, ⟨⟨false,890380⟩,⟨false,894999⟩⟩,
        ⟨⟨true,60477⟩,⟨true,59721⟩⟩, ⟨⟨false,9380⟩,⟨false,9630⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322835523444⟩,⟨false,2323021542735⟩⟩,
        ⟨⟨true,74369763383⟩,⟨true,74291282991⟩⟩, ⟨⟨false,11008944509⟩,⟨false,11021204817⟩⟩,
        ⟨⟨true,599464837⟩,⟨true,597739121⟩⟩, ⟨⟨false,91390266⟩,⟨false,91633408⟩⟩,
        ⟨⟨true,5776499⟩,⟨true,5742924⟩⟩, ⟨⟨false,895123⟩,⟨false,899777⟩⟩,
        ⟨⟨true,60811⟩,⟨true,60059⟩⟩, ⟨⟨false,9438⟩,⟨false,9682⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2010524550899⟩,⟨false,2011014851271⟩⟩, [
        ⟨⟨false,2001808042872⟩,⟨false,2002292058340⟩⟩,
        ⟨⟨true,183799048151⟩,⟨true,183666822095⟩⟩,
        ⟨⟨false,17384650139⟩,⟨false,17409562476⟩⟩, ⟨⟨true,1694519371⟩,⟨true,1690532750⟩⟩,
        ⟨⟨false,168192254⟩,⟨false,168778448⟩⟩, ⟨⟨true,17137672⟩,⟨true,17055546⟩⟩,
        ⟨⟨false,1757002⟩,⟨false,1768193⟩⟩, ⟨⟨true,184882⟩,⟨true,183361⟩⟩,
        ⟨⟨false,19328⟩,⟨false,19558⟩⟩, ⟨⟨true,2105⟩,⟨true,2040⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2010524550899⟩,⟨false,2011014851271⟩⟩,
        ⟨⟨true,184648127684⟩,⟨true,184514550392⟩⟩,
        ⟨⟨false,17469001669⟩,⟨false,17494137746⟩⟩, ⟨⟨true,1703107397⟩,⟨true,1699087445⟩⟩,
        ⟨⟨false,169073639⟩,⟨false,169664530⟩⟩, ⟨⟨true,17230310⟩,⟨true,17147547⟩⟩,
        ⟨⟨false,1766711⟩,⟨false,1777984⟩⟩, ⟨⟨true,185924⟩,⟨true,184395⟩⟩,
        ⟨⟨false,19441⟩,⟨false,19672⟩⟩, ⟨⟨true,2117⟩,⟨true,2051⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2901390806145⟩,⟨false,2902105022637⟩⟩, [
        ⟨⟨false,2892030252861⟩,⟨false,2892736624875⟩⟩,
        ⟨⟨true,214350128751⟩,⟨true,214166620786⟩⟩,
        ⟨⟨false,18670861888⟩,⟨false,18701201718⟩⟩, ⟨⟨true,1754310984⟩,⟨true,1749891552⟩⟩,
        ⟨⟨false,171073354⟩,⟨false,171691927⟩⟩, ⟨⟨true,17284474⟩,⟨true,17199975⟩⟩,
        ⟨⟨false,1764394⟩,⟨false,1775786⟩⟩, ⟨⟨true,185303⟩,⟨true,183729⟩⟩,
        ⟨⟨false,19329⟩,⟨false,19607⟩⟩, ⟨⟨true,2137⟩,⟨true,2024⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2901390806145⟩,⟨false,2902105022637⟩⟩,
        ⟨⟨true,215229090820⟩,⟨true,215044078168⟩⟩,
        ⟨⟨false,18756656749⟩,⟨false,18787232820⟩⟩, ⟨⟨true,1762972334⟩,⟨true,1758518634⟩⟩,
        ⟨⟨false,171958452⟩,⟨false,172581788⟩⟩, ⟨⟨true,17377307⟩,⟨true,17292172⟩⟩,
        ⟨⟨false,1774111⟩,⟨false,1785587⟩⟩, ⟨⟨true,186345⟩,⟨true,184763⟩⟩,
        ⟨⟨false,19442⟩,⟨false,19721⟩⟩, ⟨⟨true,2149⟩,⟨true,2035⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3252014003530⟩,⟨false,3252839525521⟩⟩, [
        ⟨⟨false,3242504227959⟩,⟨false,3243321958444⟩⟩,
        ⟨⟨true,205955434010⟩,⟨true,205754897148⟩⟩,
        ⟨⟨false,18968742378⟩,⟨false,18999826303⟩⟩, ⟨⟨true,1741981697⟩,⟨true,1737510377⟩⟩,
        ⟨⟨false,171627478⟩,⟨false,172250107⟩⟩, ⟨⟨true,17258283⟩,⟨true,17173453⟩⟩,
        ⟨⟨false,1765659⟩,⟨false,1777110⟩⟩, ⟨⟨true,185257⟩,⟨true,183635⟩⟩,
        ⟨⟨false,19314⟩,⟨false,19640⟩⟩, ⟨⟨true,2153⟩,⟨true,1992⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3252014003530⟩,⟨false,3252839525521⟩⟩,
        ⟨⟨true,206828205804⟩,⟨true,206626182987⟩⟩,
        ⟨⟨false,19054815824⟩,⟨false,19086135295⟩⟩, ⟨⟨true,1750629903⟩,⟨true,1746124235⟩⟩,
        ⟨⟨false,172513219⟩,⟨false,173140618⟩⟩, ⟨⟨true,17351084⟩,⟨true,17265618⟩⟩,
        ⟨⟨false,1775377⟩,⟨false,1786914⟩⟩, ⟨⟨true,186299⟩,⟨true,184669⟩⟩,
        ⟨⟨false,19427⟩,⟨false,19754⟩⟩, ⟨⟨true,2165⟩,⟨true,2003⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3374584014708⟩,⟨false,3375466098570⟩⟩, [
        ⟨⟨false,3364635727295⟩,⟨false,3365510296965⟩⟩,
        ⟨⟨true,195823050613⟩,⟨true,195617823783⟩⟩,
        ⟨⟨false,19843293343⟩,⟨false,19875117702⟩⟩, ⟨⟨true,1663550777⟩,⟨true,1659000769⟩⟩,
        ⟨⟨false,178911884⟩,⟨false,179544391⟩⟩, ⟨⟨true,16560520⟩,⟨true,16474144⟩⟩,
        ⟨⟨false,1834291⟩,⟨false,1845999⟩⟩, ⟨⟨true,178367⟩,⟨true,176680⟩⟩,
        ⟨⟨false,20000⟩,⟨false,20375⟩⟩, ⟨⟨true,2103⟩,⟨true,1894⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3374584014708⟩,⟨false,3375466098570⟩⟩,
        ⟨⟨true,196656498066⟩,⟨true,196449788783⟩⟩,
        ⟨⟨false,19933020488⟩,⟨false,19965079557⟩⟩, ⟨⟨true,1671848786⟩,⟨true,1667264553⟩⟩,
        ⟨⟨false,179832081⟩,⟨false,180469379⟩⟩, ⟨⟨true,16649855⟩,⟨true,16562829⟩⟩,
        ⟨⟨false,1844365⟩,⟨false,1856161⟩⟩, ⟨⟨true,179373⟩,⟨true,177676⟩⟩,
        ⟨⟨false,20117⟩,⟨false,20492⟩⟩, ⟨⟨true,2114⟩,⟨true,1903⟩⟩,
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
        (hz : (⟨⟨false,1082331758592⟩,⟨false,1086626725888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1082331758592⟩,⟨false,1086626725888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z97B0
