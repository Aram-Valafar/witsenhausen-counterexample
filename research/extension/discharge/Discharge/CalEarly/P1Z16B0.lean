import Discharge.CalEarly.P1Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z16B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z16D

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

private def midA : Iv := ⟨⟨false,7145372324716⟩,⟨false,7148634090646⟩⟩
private def halfA : Iv := ⟨⟨false,3664612286176⟩,⟨false,3664652079604⟩⟩
private def midB : Iv := ⟨⟨false,14604693196032⟩,⟨false,14608072920032⟩⟩
private def halfB : Iv := ⟨⟨false,3794708585135⟩,⟨false,3794786749785⟩⟩
private def midDiff : Iv := ⟨⟨true,7459438829386⟩,⟨true,7459320871313⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704988229070⟩,⟨true,3704926025141⟩⟩,
    ⟨⟨false,128640022276⟩,⟨false,128640114643⟩⟩, ⟨⟨false,429778846⟩,⟨false,429962978⟩⟩,
    ⟨⟨true,20312523⟩,⟨true,20310484⟩⟩, ⟨⟨true,478696⟩,⟨true,478518⟩⟩,
    ⟨⟨false,23976⟩,⟨false,23985⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704922942380⟩,⟨false,3704991367157⟩⟩,
    ⟨⟨false,129387311771⟩,⟨false,129388016280⟩⟩, ⟨⟨false,814597323⟩,⟨false,814756762⟩⟩,
    ⟨⟨true,15759246⟩,⟨true,15757570⟩⟩, ⟨⟨true,770981⟩,⟨true,770873⟩⟩,
    ⟨⟨false,15059⟩,⟨false,15065⟩⟩, ⟨⟨false,810⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,927619600011⟩,⟨false,927918385469⟩⟩, [
        ⟨⟨false,923828539078⟩,⟨false,924132521824⟩⟩,
        ⟨⟨true,82196479042⟩,⟨true,82109533593⟩⟩, ⟨⟨false,7551743268⟩,⟨false,7567136368⟩⟩,
        ⟨⟨true,718233082⟩,⟨true,715932730⟩⟩, ⟨⟨false,69668294⟩,⟨false,69986876⟩⟩,
        ⟨⟨true,6972773⟩,⟨true,6930353⟩⟩, ⟨⟨false,702135⟩,⟨false,707683⟩⟩,
        ⟨⟨true,72946⟩,⟨true,72211⟩⟩, ⟨⟨false,7505⟩,⟨false,7631⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,927619600011⟩,⟨false,927918385469⟩⟩,
        ⟨⟨true,82556021270⟩,⟨true,82468814777⟩⟩, ⟨⟨false,7586709068⟩,⟨false,7602174633⟩⟩,
        ⟨⟨true,721724176⟩,⟨true,719411371⟩⟩, ⟨⟨false,70020770⟩,⟨false,70341206⟩⟩,
        ⟨⟨true,7009293⟩,⟨true,6966609⟩⟩, ⟨⟨false,705915⟩,⟨false,711495⟩⟩,
        ⟨⟨true,73351⟩,⟨true,72608⟩⟩, ⟨⟨false,7550⟩,⟨false,7672⟩⟩, ⟨⟨true,828⟩,⟨true,775⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1601780588417⟩,⟨false,1602159331109⟩⟩, [
        ⟨⟨false,1597563478137⟩,⟨false,1597947937780⟩⟩,
        ⟨⟨true,103356978219⟩,⟨true,103219046760⟩⟩, ⟨⟨false,8400540375⟩,⟨false,8420594093⟩⟩,
        ⟨⟨true,756488040⟩,⟨true,753848562⟩⟩, ⟨⟨false,71462786⟩,⟨false,71805140⟩⟩,
        ⟨⟨true,7062522⟩,⟨true,7018435⟩⟩, ⟨⟨false,706552⟩,⟨false,712251⟩⟩,
        ⟨⟨true,73206⟩,⟨true,72420⟩⟩, ⟨⟨false,7498⟩,⟨false,7672⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1601780588417⟩,⟨false,1602159331109⟩⟩,
        ⟨⟨true,103735605300⟩,⟨true,103597350653⟩⟩, ⟨⟨false,8436406600⟩,⟨false,8456539429⟩⟩,
        ⟨⟨true,760023890⟩,⟨true,757371419⟩⟩, ⟨⟨false,71817492⟩,⟨false,72161735⟩⟩,
        ⟨⟨true,7099160⟩,⟨true,7054808⟩⟩, ⟨⟨false,710337⟩,⟨false,716071⟩⟩,
        ⟨⟨true,73611⟩,⟨true,72818⟩⟩, ⟨⟨false,7543⟩,⟨false,7713⟩⟩, ⟨⟨true,860⟩,⟨true,759⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2040619613818⟩,⟨false,2041057930110⟩⟩, [
        ⟨⟨false,2036185356189⟩,⟨false,2036629769883⟩⟩,
        ⟨⟨true,91709946360⟩,⟨true,91537787489⟩⟩, ⟨⟨false,8833241213⟩,⟨false,8855299194⟩⟩,
        ⟨⟨true,738099060⟩,⟨true,735318646⟩⟩, ⟨⟨false,72303140⟩,⟨false,72655227⟩⟩,
        ⟨⟨true,7022362⟩,⟨true,6977582⟩⟩, ⟨⟨false,708514⟩,⟨false,714295⟩⟩,
        ⟨⟨true,73126⟩,⟨true,72292⟩⟩, ⟨⟨false,7485⟩,⟨false,7707⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2040619613818⟩,⟨false,2041057930110⟩⟩,
        ⟨⟨true,92079318284⟩,⟨true,91906876999⟩⟩, ⟨⟨false,8869529291⟩,⟨false,8891668396⟩⟩,
        ⟨⟨true,741614726⟩,⟨true,738821150⟩⟩, ⟨⟨false,72658839⟩,⟨false,73012832⟩⟩,
        ⟨⟨true,7058949⟩,⟨true,7013901⟩⟩, ⟨⟨false,712301⟩,⟨false,718119⟩⟩,
        ⟨⟨true,73531⟩,⟨true,72690⟩⟩, ⟨⟨false,7530⟩,⟨false,7748⟩⟩, ⟨⟨true,876⟩,⟨true,727⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2296473263984⟩,⟨false,2297008425272⟩⟩, [
        ⟨⟨false,2291081235306⟩,⟨false,2291623576802⟩⟩,
        ⟨⟨true,70074901624⟩,⟨true,69877199851⟩⟩, ⟨⟨false,10741864002⟩,⟨false,10767332267⟩⟩,
        ⟨⟨true,563591939⟩,⟨true,560380523⟩⟩, ⟨⟨false,88773749⟩,⟨false,89185393⟩⟩,
        ⟨⟨true,5424239⟩,⟨true,5371480⟩⟩, ⟨⟨false,867239⟩,⟨false,874093⟩⟩,
        ⟨⟨true,57062⟩,⟨true,56065⟩⟩, ⟨⟨false,9121⟩,⟨false,9399⟩⟩, ⟨⟨true,724⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2296473263984⟩,⟨false,2297008425272⟩⟩,
        ⟨⟨true,70356689255⟩,⟨true,70158749932⟩⟩, ⟨⟨false,10786423984⟩,⟨false,10811969822⟩⟩,
        ⟨⟨true,566305143⟩,⟨true,563079333⟩⟩, ⟨⟨false,89209149⟩,⟨false,89622974⟩⟩,
        ⟨⟨true,5452750⟩,⟨true,5399682⟩⟩, ⟨⟨false,871861⟩,⟨false,878750⟩⟩,
        ⟨⟨true,57380⟩,⟨true,56372⟩⟩, ⟨⟨false,9176⟩,⟨false,9449⟩⟩, ⟨⟨true,727⟩,⟨true,528⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1935606716991⟩,⟨false,1936578681640⟩⟩, [
        ⟨⟨false,1927234791701⟩,⟨false,1928207055899⟩⟩,
        ⟨⟨true,176778505971⟩,⟨true,176512360414⟩⟩,
        ⟨⟨false,16680494916⟩,⟨false,16725778479⟩⟩, ⟨⟨true,1626356826⟩,⟨true,1619699769⟩⟩,
        ⟨⟨false,160935082⟩,⟨false,161850858⟩⟩, ⟨⟨true,16422206⟩,⟨true,16300568⟩⟩,
        ⟨⟨false,1677455⟩,⟨false,1693311⟩⟩, ⟨⟨true,176955⟩,⟨true,174894⟩⟩,
        ⟨⟨false,18421⟩,⟨false,18714⟩⟩, ⟨⟨true,2016⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1935606716991⟩,⟨false,1936578681640⟩⟩,
        ⟨⟨true,177592620784⟩,⟨true,177325370479⟩⟩,
        ⟨⟨false,16761284738⟩,⟨false,16806803579⟩⟩, ⟨⟨true,1634578496⟩,⟨true,1627883527⟩⟩,
        ⟨⟨false,161777348⟩,⟨false,162698622⟩⟩, ⟨⟨true,16510798⟩,⟨true,16388392⟩⟩,
        ⟨⟨false,1686717⟩,⟨false,1702673⟩⟩, ⟨⟨true,177952⟩,⟨true,175878⟩⟩,
        ⟨⟨false,18522⟩,⟨false,18818⟩⟩, ⟨⟨true,2026⟩,⟨true,1949⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2814073487409⟩,⟨false,2815340584041⟩⟩, [
        ⟨⟨false,2805069334783⟩,⟨false,2806336582155⟩⟩,
        ⟨⟨true,206819203070⟩,⟨true,206458008541⟩⟩,
        ⟨⟨false,17940236790⟩,⟨false,17993826456⟩⟩, ⟨⟨true,1685001124⟩,⟨true,1677733920⟩⟩,
        ⟨⟨false,163747832⟩,⟨false,164706666⟩⟩, ⟨⟨true,16566039⟩,⟨true,16441395⟩⟩,
        ⟨⟨false,1684652⟩,⟨false,1700747⟩⟩, ⟨⟨true,177369⟩,⟨true,175251⟩⟩,
        ⟨⟨false,18422⟩,⟨false,18763⟩⟩, ⟨⟨true,2048⟩,⟨true,1923⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2814073487409⟩,⟨false,2815340584041⟩⟩,
        ⟨⟨true,207662566424⟩,⟨true,207300144754⟩⟩,
        ⟨⟨false,18022438492⟩,⟨false,18076275777⟩⟩, ⟨⟨true,1693294503⟩,⟨true,1685988391⟩⟩,
        ⟨⟨false,164593721⟩,⟨false,165558127⟩⟩, ⟨⟨true,16654823⟩,⟨true,16529409⟩⟩,
        ⟨⟨false,1693924⟩,⟨false,1710122⟩⟩, ⟨⟨true,178366⟩,⟨true,176236⟩⟩,
        ⟨⟨false,18523⟩,⟨false,18867⟩⟩, ⟨⟨true,2058⟩,⟨true,1933⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3168355787297⟩,⟨false,3169755584144⟩⟩, [
        ⟨⟨false,3159199801069⟩,⟨false,3160600186730⟩⟩,
        ⟨⟨true,198311964240⟩,⟨true,197915922698⟩⟩,
        ⟨⟨false,18242522575⟩,⟨false,18297716156⟩⟩, ⟨⟨true,1672485628⟩,⟨true,1665120038⟩⟩,
        ⟨⟨false,164310212⟩,⟨false,165275685⟩⟩, ⟨⟨true,16539473⟩,⟨true,16414353⟩⟩,
        ⟨⟨false,1685934⟩,⟨false,1702097⟩⟩, ⟨⟨true,177323⟩,⟨true,175157⟩⟩,
        ⟨⟨false,18407⟩,⟨false,18796⟩⟩, ⟨⟨true,2064⟩,⟨true,1891⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3168355787297⟩,⟨false,3169755584144⟩⟩,
        ⟨⟨true,199149029093⟩,⟨true,198751786057⟩⟩,
        ⟨⟨false,18325007528⟩,⟨false,18380448251⟩⟩, ⟨⟨true,1680765644⟩,⟨true,1673361050⟩⟩,
        ⟨⟨false,165156757⟩,⟨false,166127804⟩⟩, ⟨⟨true,16628224⟩,⟨true,16502332⟩⟩,
        ⟨⟨false,1695208⟩,⟨false,1711476⟩⟩, ⟨⟨true,178320⟩,⟨true,176142⟩⟩,
        ⟨⟨false,18508⟩,⟨false,18900⟩⟩, ⟨⟨true,2074⟩,⟨true,1901⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3295316229658⟩,⟨false,3296803755734⟩⟩, [
        ⟨⟨false,3285705242898⟩,⟨false,3287194025406⟩⟩,
        ⟨⟨true,187813604009⟩,⟨true,187403842757⟩⟩,
        ⟨⟨false,19148952821⟩,⟨false,19206163761⟩⟩, ⟨⟨true,1591174342⟩,⟨true,1583574283⟩⟩,
        ⟨⟨false,171863258⟩,⟨false,172856861⟩⟩, ⟨⟨true,15815966⟩,⟨true,15687190⟩⟩,
        ⟨⟨false,1757089⟩,⟨false,1773751⟩⟩, ⟨⟨true,170179⟩,⟨true,167921⟩⟩,
        ⟨⟨false,19117⟩,⟨false,19560⟩⟩, ⟨⟨true,2010⟩,⟨true,1789⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3295316229658⟩,⟨false,3296803755734⟩⟩,
        ⟨⟨true,188609857398⟩,⟨true,188198907483⟩⟩,
        ⟨⟨false,19235230190⟩,⟨false,19292688423⟩⟩, ⟨⟨true,1599090868⟩,⟨true,1591451648⟩⟩,
        ⟨⟨false,172745562⟩,⟨false,173744809⟩⟩, ⟨⟨true,15901122⟩,⟨true,15771556⟩⟩,
        ⟨⟨false,1766733⟩,⟨false,1783503⟩⟩, ⟨⟨true,171141⟩,⟨true,168868⟩⟩,
        ⟨⟨false,19223⟩,⟨false,19668⟩⟩, ⟨⟨true,2020⟩,⟨true,1799⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,755914244096⟩,⟨true,738734374912⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,755914244096⟩,⟨true,738734374912⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z16B0
