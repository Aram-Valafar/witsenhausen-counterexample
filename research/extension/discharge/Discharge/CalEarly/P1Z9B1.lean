import Discharge.CalEarly.P1Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z9B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z9D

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

private def midA : Iv := ⟨⟨false,7111158073873⟩,⟨false,7112789143004⟩⟩
private def halfA : Iv := ⟨⟨false,3664211740952⟩,⟨false,3664231731526⟩⟩
private def midB : Iv := ⟨⟨false,14569273759607⟩,⟨false,14570963989178⟩⟩
private def halfB : Iv := ⟨⟨false,3793903944777⟩,⟨false,3793943114654⟩⟩
private def midDiff : Iv := ⟨⟨true,7458174846176⟩,⟨true,7458115685730⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704305222755⟩,⟨true,3704274231869⟩⟩,
    ⟨⟨false,128639194176⟩,⟨false,128639241159⟩⟩, ⟨⟨false,427844841⟩,⟨false,427936977⟩⟩,
    ⟨⟨true,20333492⟩,⟨true,20332468⟩⟩, ⟨⟨true,476792⟩,⟨true,476700⟩⟩,
    ⟨⟨false,24024⟩,⟨false,24031⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704272274789⟩,⟨false,3704307193672⟩⟩,
    ⟨⟨false,129380283119⟩,⟨false,129380637393⟩⟩, ⟨⟨false,812922889⟩,⟨false,813002649⟩⟩,
    ⟨⟨true,15776797⟩,⟨true,15775953⟩⟩, ⟨⟨true,769846⟩,⟨true,769788⟩⟩,
    ⟨⟨false,15090⟩,⟨false,15095⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924656933765⟩,⟨false,924812568321⟩⟩, [
        ⟨⟨false,920876493815⟩,⟨false,921035591757⟩⟩,
        ⟨⟨true,81937066860⟩,⟨true,81889984192⟩⟩, ⟨⟨false,7535259651⟩,⟨false,7544668744⟩⟩,
        ⟨⟨true,716233171⟩,⟨true,714707833⟩⟩, ⟨⟨false,69581263⟩,⟨false,69805074⟩⟩,
        ⟨⟨true,6956001⟩,⟨true,6924870⟩⟩, ⟨⟨false,701902⟩,⟨false,706122⟩⟩,
        ⟨⟨true,72800⟩,⟨true,72221⟩⟩, ⟨⟨false,7514⟩,⟨false,7616⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924656933765⟩,⟨false,924812568321⟩⟩,
        ⟨⟨true,82295824129⟩,⟨true,82248435460⟩⟩, ⟨⟨false,7570161338⟩,⟨false,7579636532⟩⟩,
        ⟨⟨true,719717869⟩,⟨true,718181731⟩⟩, ⟨⟨false,69933419⟩,⟨false,70158824⟩⟩,
        ⟨⟨true,6992470⟩,⟨true,6961111⟩⟩, ⟨⟨false,705680⟩,⟨false,709928⟩⟩,
        ⟨⟨true,73204⟩,⟨true,72616⟩⟩, ⟨⟨false,7553⟩,⟨false,7658⟩⟩, ⟨⟨true,826⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1598062017102⟩,⟨false,1598261023055⟩⟩, [
        ⟨⟨false,1593855628086⟩,⟨false,1594058092771⟩⟩,
        ⟨⟨true,103083322658⟩,⟨true,103006024540⟩⟩, ⟨⟨false,8385017931⟩,⟨false,8397811110⟩⟩,
        ⟨⟨true,754487829⟩,⟨true,752699555⟩⟩, ⟨⟨false,71380963⟩,⟨false,71624038⟩⟩,
        ⟨⟨true,7045820⟩,⟨true,7013291⟩⟩, ⟨⟨false,706340⟩,⟨false,710696⟩⟩,
        ⟨⟨true,73060⟩,⟨true,72432⟩⟩, ⟨⟨false,7507⟩,⟨false,7657⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598062017102⟩,⟨false,1598261023055⟩⟩,
        ⟨⟨true,103461188920⟩,⟨true,103383512278⟩⟩, ⟨⟨false,8420821563⟩,⟨false,8433687409⟩⟩,
        ⟨⟨true,758017372⟩,⟨true,756217783⟩⟩, ⟨⟨false,71735354⟩,⟨false,71980063⟩⟩,
        ⟨⟨true,7082407⟩,⟨true,7049648⟩⟩, ⟨⟨false,710124⟩,⟨false,714507⟩⟩,
        ⟨⟨true,73464⟩,⟨true,72827⟩⟩, ⟨⟨false,7546⟩,⟨false,7699⟩⟩, ⟨⟨true,858⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037351557276⟩,⟨false,2037589371677⟩⟩, [
        ⟨⟨false,2032928314413⟩,⟨false,2033169650468⟩⟩,
        ⟨⟨true,91431349524⟩,⟨true,91333093831⟩⟩, ⟨⟨false,8817797097⟩,⟨false,8831899579⟩⟩,
        ⟨⟨true,736101691⟩,⟨true,734211036⟩⟩, ⟨⟨false,72220865⟩,⟨false,72471491⟩⟩,
        ⟨⟨true,7005698⟩,⟨true,6972598⟩⟩, ⟨⟨false,708301⟩,⟨false,712731⟩⟩,
        ⟨⟨true,72980⟩,⟨true,72304⟩⟩, ⟨⟨false,7494⟩,⟨false,7692⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037351557276⟩,⟨false,2037589371677⟩⟩,
        ⟨⟨true,91799974392⟩,⟨true,91701375537⟩⟩, ⟨⟨false,8854021830⟩,⟨false,8868198956⟩⟩,
        ⟨⟨true,739611097⟩,⟨true,737708969⟩⟩, ⟨⟨false,72576249⟩,⟨false,72828521⟩⟩,
        ⟨⟨true,7042234⟩,⟨true,7008905⟩⟩, ⟨⟨false,712086⟩,⟨false,716545⟩⟩,
        ⟨⟨true,73384⟩,⟨true,72699⟩⟩, ⟨⟨false,7533⟩,⟨false,7734⟩⟩, ⟨⟨true,874⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294038800454⟩,⟨false,2294335509039⟩⟩, [
        ⟨⟨false,2288655675502⟩,⟨false,2288956525753⟩⟩,
        ⟨⟨true,69730344888⟩,⟨true,69617145359⟩⟩, ⟨⟨false,10731866796⟩,⟨false,10747840123⟩⟩,
        ⟨⟨true,561129240⟩,⟨true,558999295⟩⟩, ⟨⟨false,88732351⟩,⟨false,89019896⟩⟩,
        ⟨⟨true,5403911⟩,⟨true,5365445⟩⟩, ⟨⟨false,867359⟩,⟨false,872559⟩⟩,
        ⟨⟨true,56886⟩,⟨true,56079⟩⟩, ⟨⟨false,9133⟩,⟨false,9384⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294038800454⟩,⟨false,2294335509039⟩⟩,
        ⟨⟨true,70011206632⟩,⟨true,69897696328⟩⟩, ⟨⟨false,10776378966⟩,⟨false,10792421939⟩⟩,
        ⟨⟨true,563834847⟩,⟨true,561692513⟩⟩, ⟨⟨false,89167553⟩,⟨false,89456970⟩⟩,
        ⟨⟨true,5432358⟩,⟨true,5393637⟩⟩, ⟨⟨false,871979⟩,⟨false,877210⟩⟩,
        ⟨⟨true,57203⟩,⟨true,56388⟩⟩, ⟨⟨false,9182⟩,⟨false,9435⟩⟩, ⟨⟨true,725⟩,⟨true,530⟩⟩,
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
    ⟨true, ⟨⟨false,1928445473045⟩,⟨false,1929063655138⟩⟩, [
        ⟨⟨false,1920117375963⟩,⟨false,1920732063190⟩⟩,
        ⟨⟨true,175951294762⟩,⟨true,175778922596⟩⟩,
        ⟨⟨false,16604031358⟩,⟨false,16635003225⟩⟩, ⟨⟨true,1616389116⟩,⟨true,1611628674⟩⟩,
        ⟨⟨false,160072957⟩,⟨false,160751364⟩⟩, ⟨⟨true,16300211⟩,⟨true,16207483⟩⟩,
        ⟨⟨false,1667314⟩,⟨false,1679693⟩⟩, ⟨⟨true,175429⟩,⟨true,173773⟩⟩,
        ⟨⟨false,18296⟩,⟨false,18540⟩⟩, ⟨⟨true,1995⟩,⟨true,1926⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1928445473045⟩,⟨false,1929063655138⟩⟩,
        ⟨⟨true,176760930970⟩,⟨true,176587365739⟩⟩,
        ⟨⟨false,16684338266⟩,⟨false,16715527579⟩⟩, ⟨⟨true,1624554646⟩,⟨true,1619760716⟩⟩,
        ⟨⟨false,160909625⟩,⟨false,161592810⟩⟩, ⟨⟨true,16388084⟩,⟨true,16294700⟩⟩,
        ⟨⟨false,1676507⟩,⟨false,1688972⟩⟩, ⟨⟨true,176415⟩,⟨true,174754⟩⟩,
        ⟨⟨false,18401⟩,⟨false,18647⟩⟩, ⟨⟨true,2003⟩,⟨true,1937⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2805712504335⟩,⟨false,2806566353824⟩⟩, [
        ⟨⟨false,2796755181063⟩,⟨false,2797604528945⟩⟩,
        ⟨⟨true,205885418324⟩,⟨true,205647611374⟩⟩,
        ⟨⟨false,17859622316⟩,⟨false,17896921249⟩⟩, ⟨⟨true,1674680830⟩,⟨true,1669434546⟩⟩,
        ⟨⟨false,162872960⟩,⟨false,163586773⟩⟩, ⟨⟨true,16442856⟩,⟨true,16347590⟩⟩,
        ⟨⟨false,1674470⟩,⟨false,1687060⟩⟩, ⟨⟨true,175838⟩,⟨true,174127⟩⟩,
        ⟨⟨false,18297⟩,⟨false,18589⟩⟩, ⟨⟨true,2027⟩,⟨true,1910⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2805712504335⟩,⟨false,2806566353824⟩⟩,
        ⟨⟨true,206724165762⟩,⟨true,206485027405⟩⟩,
        ⟨⟨false,17941332924⟩,⟨false,17978861426⟩⟩, ⟨⟨true,1682917565⟩,⟨true,1677636854⟩⟩,
        ⟨⟨false,163713226⟩,⟨false,164431886⟩⟩, ⟨⟨true,16530924⟩,⟨true,16434997⟩⟩,
        ⟨⟨false,1683672⟩,⟨false,1696350⟩⟩, ⟨⟨true,176824⟩,⟨true,175109⟩⟩,
        ⟨⟨false,18402⟩,⟨false,18696⟩⟩, ⟨⟨true,2035⟩,⟨true,1921⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3160375154209⟩,⟨false,3161343918110⟩⟩, [
        ⟨⟨false,3151265495832⟩,⟨false,3152229948093⟩⟩,
        ⟨⟨true,197344370503⟩,⟨true,197083182252⟩⟩,
        ⟨⟨false,18163431784⟩,⟨false,18201787808⟩⟩, ⟨⟨true,1662089118⟩,⟨true,1656773281⟩⟩,
        ⟨⟨false,163439344⟩,⟨false,164158212⟩⟩, ⟨⟨true,16416072⟩,⟨true,16320418⟩⟩,
        ⟨⟨false,1675766⟩,⟨false,1688417⟩⟩, ⟨⟨true,175792⟩,⟨true,174032⟩⟩,
        ⟨⟨false,18282⟩,⟨false,18622⟩⟩, ⟨⟨true,2043⟩,⟨true,1878⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3160375154209⟩,⟨false,3161343918110⟩⟩,
        ⟨⟨true,198176790508⟩,⟨true,197914292488⟩⟩,
        ⟨⟨false,18245427264⟩,⟨false,18284012354⟩⟩, ⟨⟨true,1670312400⟩,⟨true,1664962045⟩⟩,
        ⟨⟨false,164280266⟩,⟨false,165003989⟩⟩, ⟨⟨true,16504108⟩,⟨true,16407793⟩⟩,
        ⟨⟨false,1684969⟩,⟨false,1697709⟩⟩, ⟨⟨true,176778⟩,⟨true,175014⟩⟩,
        ⟨⟨false,18387⟩,⟨false,18729⟩⟩, ⟨⟨true,2051⟩,⟨true,1889⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3287797371555⟩,⟨false,3288832829865⟩⟩, [
        ⟨⟨false,3278230692697⟩,⟨false,3279262266641⟩⟩,
        ⟨⟨true,186799581853⟩,⟨true,186530370950⟩⟩,
        ⟨⟨false,19074534727⟩,⟨false,19114101291⟩⟩, ⟨⟨true,1580303746⟩,⟨true,1574852038⟩⟩,
        ⟨⟨false,171041131⟩,⟨false,171776705⟩⟩, ⟨⟨true,15687478⟩,⟨true,15589467⟩⟩,
        ⟨⟨false,1747460⟩,⟨false,1760464⟩⟩, ⟨⟨true,168590⟩,⟨true,166754⟩⟩,
        ⟨⟨false,19000⟩,⟨false,19390⟩⟩, ⟨⟨true,1989⟩,⟨true,1776⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3287797371555⟩,⟨false,3288832829865⟩⟩,
        ⟨⟨true,187590980594⟩,⟨true,187320466418⟩⟩,
        ⟨⟨false,19160344572⟩,⟨false,19200139609⟩⟩, ⟨⟨true,1588161221⟩,⟨true,1582675024⟩⟩,
        ⟨⟨false,171918063⟩,⟨false,172658536⟩⟩, ⟨⟨true,15771891⟩,⟨true,15673204⟩⟩,
        ⟨⟨false,1757035⟩,⟨false,1770131⟩⟩, ⟨⟨true,169536⟩,⟨true,167698⟩⟩,
        ⟨⟨false,19109⟩,⟨false,19500⟩⟩, ⟨⟨true,1997⟩,⟨true,1787⟩⟩,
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
        (hz : (⟨⟨true,936302870528⟩,⟨true,927712935936⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,936302870528⟩,⟨true,927712935936⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z9B1
