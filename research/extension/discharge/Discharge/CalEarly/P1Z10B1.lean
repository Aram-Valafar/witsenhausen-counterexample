import Discharge.CalEarly.P1Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z10B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z10D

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

private def midA : Iv := ⟨⟨false,7114416480757⟩,⟨false,7116047532569⟩⟩
private def halfA : Iv := ⟨⟨false,3664249841123⟩,⟨false,3664269822964⟩⟩
private def midB : Iv := ⟨⟨false,14572646855129⟩,⟨false,14574337050498⟩⟩
private def halfB : Iv := ⟨⟨false,3793980533242⟩,⟨false,3794019694969⟩⟩
private def midDiff : Iv := ⟨⟨true,7458289517930⟩,⟨true,7458230374367⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704367229175⟩,⟨true,3704336229889⟩⟩,
    ⟨⟨false,128639272687⟩,⟨false,128639319596⟩⟩, ⟨⟨false,428029090⟩,⟨false,428121218⟩⟩,
    ⟨⟨true,20331497⟩,⟨true,20330472⟩⟩, ⟨⟨true,476966⟩,⟨true,476873⟩⟩,
    ⟨⟨false,24020⟩,⟨false,24027⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704334308908⟩,⟨false,3704369163989⟩⟩,
    ⟨⟨false,129380951529⟩,⟨false,129381305615⟩⟩, ⟨⟨false,813082392⟩,⟨false,813162149⟩⟩,
    ⟨⟨true,15775123⟩,⟨true,15774279⟩⟩, ⟨⟨true,769949⟩,⟨true,769892⟩⟩,
    ⟨⟨false,15087⟩,⟨false,15092⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924938693846⟩,⟨false,925094347134⟩⟩, [
        ⟨⟨false,921157023334⟩,⟨false,921316142455⟩⟩,
        ⟨⟨true,81962929484⟩,⟨true,81915815726⟩⟩, ⟨⟨false,7537709555⟩,⟨false,7547124338⟩⟩,
        ⟨⟨true,716472374⟩,⟨true,714946176⟩⟩, ⟨⟨false,69604955⟩,⟨false,69828887⟩⟩,
        ⟨⟨true,6958416⟩,⟨true,6927263⟩⟩, ⟨⟨false,702150⟩,⟨false,706371⟩⟩,
        ⟨⟨true,72828⟩,⟨true,72246⟩⟩, ⟨⟨false,7515⟩,⟨false,7620⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924938693846⟩,⟨false,925094347134⟩⟩,
        ⟨⟨true,82321806517⟩,⟨true,82274386609⟩⟩, ⟨⟨false,7572623131⟩,⟨false,7582104051⟩⟩,
        ⟨⟨true,719958282⟩,⟨true,718421274⟩⟩, ⟨⟨false,69957238⟩,⟨false,70182763⟩⟩,
        ⟨⟨true,6994897⟩,⟨true,6963524⟩⟩, ⟨⟨false,705928⟩,⟨false,710179⟩⟩,
        ⟨⟨true,73231⟩,⟨true,72642⟩⟩, ⟨⟨false,7554⟩,⟨false,7661⟩⟩, ⟨⟨true,826⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1598415718182⟩,⟨false,1598614773152⟩⟩, [
        ⟨⟨false,1594208032263⟩,⟨false,1594410544478⟩⟩,
        ⟨⟨true,103112203924⟩,⟨true,103034860086⟩⟩, ⟨⟨false,8387603803⟩,⟨false,8400403814⟩⟩,
        ⟨⟨true,754733627⟩,⟨true,752944409⟩⟩, ⟨⟨false,71404978⟩,⟨false,71648182⟩⟩,
        ⟨⟨true,7048252⟩,⟨true,7015700⟩⟩, ⟨⟨false,706590⟩,⟨false,710945⟩⟩,
        ⟨⟨true,73088⟩,⟨true,72457⟩⟩, ⟨⟨false,7508⟩,⟨false,7661⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598415718182⟩,⟨false,1598614773152⟩⟩,
        ⟨⟨true,103490193236⟩,⟨true,103412470705⟩⟩, ⟨⟨false,8423419491⟩,⟨false,8436292201⟩⟩,
        ⟨⟨true,758264389⟩,⟨true,756463845⟩⟩, ⟨⟨false,71759495⟩,⟨false,72004329⟩⟩,
        ⟨⟨true,7084851⟩,⟨true,7052075⟩⟩, ⟨⟨false,710373⟩,⟨false,714759⟩⟩,
        ⟨⟨true,73491⟩,⟨true,72853⟩⟩, ⟨⟨false,7547⟩,⟨false,7702⟩⟩, ⟨⟨true,858⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037664286555⟩,⟨false,2037902173749⟩⟩, [
        ⟨⟨false,2033239780199⟩,⟨false,2033481187715⟩⟩,
        ⟨⟨true,91461805518⟩,⟨true,91363499950⟩⟩, ⟨⟨false,8820316061⟩,⟨false,8834425304⟩⟩,
        ⟨⟨true,736350558⟩,⟨true,734458965⟩⟩, ⟨⟨false,72244732⟩,⟨false,72495489⟩⟩,
        ⟨⟨true,7008135⟩,⟨true,6975015⟩⟩, ⟨⟨false,708550⟩,⟨false,712980⟩⟩,
        ⟨⟨true,73008⟩,⟨true,72329⟩⟩, ⟨⟨false,7495⟩,⟨false,7696⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037664286555⟩,⟨false,2037902173749⟩⟩,
        ⟨⟨true,91830554977⟩,⟨true,91731906075⟩⟩, ⟨⟨false,8856552778⟩,⟨false,8870736690⟩⟩,
        ⟨⟨true,739861188⟩,⟨true,737958110⟩⟩, ⟨⟨false,72600242⟩,⟨false,72852640⟩⟩,
        ⟨⟨true,7044684⟩,⟨true,7011338⟩⟩, ⟨⟨false,712335⟩,⟨false,716797⟩⟩,
        ⟨⟨true,73411⟩,⟨true,72725⟩⟩, ⟨⟨false,7534⟩,⟨false,7737⟩⟩, ⟨⟨true,874⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294275652820⟩,⟨false,2294572436791⟩⟩, [
        ⟨⟨false,2288891568064⟩,⟨false,2289192492453⟩⟩,
        ⟨⟨true,69767450203⟩,⟨true,69654202873⟩⟩, ⟨⟨false,10733779694⟩,⟨false,10749759750⟩⟩,
        ⟨⟨true,561435086⟩,⟨true,559304241⟩⟩, ⟨⟨false,88750714⟩,⟨false,89038380⟩⟩,
        ⟨⟨true,5406890⟩,⟨true,5368412⟩⟩, ⟨⟨false,867554⟩,⟨false,872753⟩⟩,
        ⟨⟨true,56921⟩,⟨true,56112⟩⟩, ⟨⟨false,9133⟩,⟨false,9387⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294275652820⟩,⟨false,2294572436791⟩⟩,
        ⟨⟨true,70048465113⟩,⟨true,69934906816⟩⟩, ⟨⟨false,10778301083⟩,⟨false,10794350811⟩⟩,
        ⟨⟨true,564142184⟩,⟨true,561998947⟩⟩, ⟨⟨false,89186016⟩,⟨false,89475546⟩⟩,
        ⟨⟨true,5435354⟩,⟨true,5396619⟩⟩, ⟨⟨false,872171⟩,⟨false,877407⟩⟩,
        ⟨⟨true,57235⟩,⟨true,56418⟩⟩, ⟨⟨false,9182⟩,⟨false,9436⟩⟩, ⟨⟨true,725⟩,⟨true,531⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1929126426591⟩,⟨false,1929745039606⟩⟩, [
        ⟨⟨false,1920795139843⟩,⟨false,1921410244302⟩⟩,
        ⟨⟨true,176016192534⟩,⟨true,175843835081⟩⟩,
        ⟨⟨false,16610410081⟩,⟨false,16641377843⟩⟩, ⟨⟨true,1617029377⟩,⟨true,1612269389⟩⟩,
        ⟨⟨false,160138511⟩,⟨false,160816888⟩⟩, ⟨⟨true,16307019⟩,⟨true,16214295⟩⟩,
        ⟨⟨false,1668030⟩,⟨false,1680409⟩⟩, ⟨⟨true,175505⟩,⟨true,173853⟩⟩,
        ⟨⟨false,18305⟩,⟨false,18548⟩⟩, ⟨⟨true,1995⟩,⟨true,1926⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1929126426591⟩,⟨false,1929745039606⟩⟩,
        ⟨⟨true,176826150443⟩,⟨true,176652598709⟩⟩,
        ⟨⟨false,16690749780⟩,⟨false,16721935120⟩⟩, ⟨⟨true,1625198332⟩,⟨true,1620404837⟩⟩,
        ⟨⟨false,160975539⟩,⟨false,161658694⟩⟩, ⟨⟨true,16394931⟩,⟨true,16301552⟩⟩,
        ⟨⟨false,1677226⟩,⟨false,1689692⟩⟩, ⟨⟨true,176491⟩,⟨true,174833⟩⟩,
        ⟨⟨false,18409⟩,⟨false,18654⟩⟩, ⟨⟨true,2005⟩,⟨true,1938⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2806507624234⟩,⟨false,2807362049852⟩⟩, [
        ⟨⟨false,2797546991547⟩,⟨false,2798396899682⟩⟩,
        ⟨⟨true,205955372627⟩,⟨true,205717610532⟩⟩,
        ⟨⟨false,17866243433⟩,⟨false,17903536543⟩⟩, ⟨⟨true,1675333111⟩,⟨true,1670087362⟩⟩,
        ⟨⟨false,162939134⟩,⟨false,163652918⟩⟩, ⟨⟨true,16449697⟩,⟨true,16354438⟩⟩,
        ⟨⟨false,1675187⟩,⟨false,1687778⟩⟩, ⟨⟨true,175914⟩,⟨true,174207⟩⟩,
        ⟨⟨false,18306⟩,⟨false,18597⟩⟩, ⟨⟨true,2027⟩,⟨true,1910⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2806507624234⟩,⟨false,2807362049852⟩⟩,
        ⟨⟨true,206794447846⟩,⟨true,206555353040⟩⟩,
        ⟨⟨false,17947987132⟩,⟨false,17985509958⟩⟩, ⟨⟨true,1683573288⟩,⟨true,1678293094⟩⟩,
        ⟨⟨false,163779766⟩,⟨false,164498392⟩⟩, ⟨⟨true,16537802⟩,⟨true,16441880⟩⟩,
        ⟨⟨false,1684395⟩,⟨false,1697072⟩⟩, ⟨⟨true,176900⟩,⟨true,175189⟩⟩,
        ⟨⟨false,18410⟩,⟨false,18703⟩⟩, ⟨⟨true,2037⟩,⟨true,1922⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3161135687973⟩,⟨false,3162105069251⟩⟩, [
        ⟨⟨false,3152022744975⟩,⟨false,3152987798273⟩⟩,
        ⟨⟨true,197415531087⟩,⟨true,197154408222⟩⟩,
        ⟨⟨false,18170004341⟩,⟨false,18208353452⟩⟩, ⟨⟨true,1662743529⟩,⟨true,1657428291⟩⟩,
        ⟨⟨false,163505420⟩,⟨false,164224254⟩⟩, ⟨⟨true,16422919⟩,⟨true,16327273⟩⟩,
        ⟨⟨false,1676482⟩,⟨false,1689135⟩⟩, ⟨⟨true,175868⟩,⟨true,174112⟩⟩,
        ⟨⟨false,18291⟩,⟨false,18630⟩⟩, ⟨⟨true,2043⟩,⟨true,1878⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3161135687973⟩,⟨false,3162105069251⟩⟩,
        ⟨⟨true,198248279963⟩,⟨true,197985846011⟩⟩,
        ⟨⟨false,18252032858⟩,⟨false,18290611188⟩⟩, ⟨⟨true,1670970256⟩,⟨true,1665620486⟩⟩,
        ⟨⟨false,164346710⟩,⟨false,165070395⟩⟩, ⟨⟨true,16510989⟩,⟨true,16414682⟩⟩,
        ⟨⟨false,1685692⟩,⟨false,1698431⟩⟩, ⟨⟨true,176854⟩,⟨true,175094⟩⟩,
        ⟨⟨false,18395⟩,⟨false,18736⟩⟩, ⟨⟨true,2053⟩,⟨true,1890⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3288515873055⟩,⟨false,3289551948475⟩⟩, [
        ⟨⟨false,3278946067806⟩,⟨false,3279978241794⟩⟩,
        ⟨⟨true,186874300609⟩,⟨true,186605165423⟩⟩,
        ⟨⟨false,19080793023⟩,⟨false,19120351105⟩⟩, ⟨⟨true,1580986908⟩,⟨true,1575535996⟩⟩,
        ⟨⟨false,171104495⟩,⟨false,171840011⟩⟩, ⟨⟨true,15694586⟩,⟨true,15596587⟩⟩,
        ⟨⟨false,1748149⟩,⟨false,1761155⟩⟩, ⟨⟨true,168669⟩,⟨true,166839⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19398⟩⟩, ⟨⟨true,1989⟩,⟨true,1776⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3288515873055⟩,⟨false,3289551948475⟩⟩,
        ⟨⟨true,187666042693⟩,⟨true,187395602879⟩⟩,
        ⟨⟨false,19166634535⟩,⟨false,19206421252⟩⟩, ⟨⟨true,1588847960⟩,⟨true,1583362543⟩⟩,
        ⟨⟨false,171981781⟩,⟨false,172722191⟩⟩, ⟨⟨true,15779036⟩,⟨true,15680362⟩⟩,
        ⟨⟨false,1757733⟩,⟨false,1770826⟩⟩, ⟨⟨true,169619⟩,⟨true,167779⟩⟩,
        ⟨⟨false,19116⟩,⟨false,19507⟩⟩, ⟨⟨true,1999⟩,⟨true,1788⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,919123001344⟩,⟨true,910533066752⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,919123001344⟩,⟨true,910533066752⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z10B1
