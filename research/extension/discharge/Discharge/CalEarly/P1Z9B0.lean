import Discharge.CalEarly.P1Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z9B0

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

private def midA : Iv := ⟨⟨false,7109528883420⟩,⟨false,7111159961209⟩⟩
private def halfA : Iv := ⟨⟨false,3664192697415⟩,⟨false,3664212692354⟩⟩
private def midB : Iv := ⟨⟨false,14567587237496⟩,⟨false,14569277484168⟩⟩
private def halfB : Iv := ⟨⟨false,3793865656657⟩,⟨false,3793904830610⟩⟩
private def midDiff : Iv := ⟨⟨true,7458117522961⟩,⟨true,7458058354073⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704274232799⟩,⟨true,3704243232274⟩⟩,
    ⟨⟨false,128639154972⟩,⟨false,128639201992⟩⟩, ⟨⟨false,427752711⟩,⟨false,427844850⟩⟩,
    ⟨⟨true,20334490⟩,⟨true,20333466⟩⟩, ⟨⟨true,476705⟩,⟨true,476613⟩⟩,
    ⟨⟨false,24027⟩,⟨false,24034⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704241270981⟩,⟨false,3704276207928⟩⟩,
    ⟨⟨false,129379949051⟩,⟨false,129380303421⟩⟩, ⟨⟨false,812843135⟩,⟨false,812922896⟩⟩,
    ⟨⟨true,15777634⟩,⟨true,15776790⟩⟩, ⟨⟨true,769794⟩,⟨true,769737⟩⟩,
    ⟨⟨false,15091⟩,⟨false,15097⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924516090914⟩,⟨false,924671716149⟩⟩, [
        ⟨⟨false,920738574072⟩,⟨false,920897661931⟩⟩,
        ⟨⟨true,81898399916⟩,⟨true,81851324646⟩⟩, ⟨⟨false,7529439033⟩,⟨false,7538844728⟩⟩,
        ⟨⟨true,715478010⟩,⟨true,713953608⟩⟩, ⟨⟨false,69489062⟩,⟨false,69712679⟩⟩,
        ⟨⟨true,6944983⟩,⟨true,6913889⟩⟩, ⟨⟨false,700612⟩,⟨false,704824⟩⟩,
        ⟨⟨true,72650⟩,⟨true,72070⟩⟩, ⟨⟨false,7494⟩,⟨false,7600⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924516090914⟩,⟨false,924671716149⟩⟩,
        ⟨⟨true,82256778331⟩,⟨true,82209397322⟩⟩, ⟨⟨false,7564294433⟩,⟨false,7573766175⟩⟩,
        ⟨⟨true,718957183⟩,⟨true,717421991⟩⟩, ⟨⟨false,69840575⟩,⟨false,70065776⟩⟩,
        ⟨⟨true,6981370⟩,⟨true,6950059⟩⟩, ⟨⟨false,704381⟩,⟨false,708622⟩⟩,
        ⟨⟨true,73048⟩,⟨true,72467⟩⟩, ⟨⟨false,7537⟩,⟨false,7641⟩⟩, ⟨⟨true,825⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1597885208531⟩,⟨false,1598084190035⟩⟩, [
        ⟨⟨false,1593682371138⟩,⟨false,1593884812521⟩⟩,
        ⟨⟨true,103024204951⟩,⟨true,102946914209⟩⟩, ⟨⟨false,8377940336⟩,⟨false,8390728387⟩⟩,
        ⟨⟨true,753657351⟩,⟨true,751870304⟩⟩, ⟨⟨false,71284324⟩,⟨false,71527174⟩⟩,
        ⟨⟨true,7034536⟩,⟨true,7002049⟩⟩, ⟨⟨false,705033⟩,⟨false,709380⟩⟩,
        ⟨⟨true,72909⟩,⟨true,72281⟩⟩, ⟨⟨false,7487⟩,⟨false,7641⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597885208531⟩,⟨false,1598084190035⟩⟩,
        ⟨⟨true,103401654696⟩,⟨true,103323985781⟩⟩, ⟨⟨false,8413695464⟩,⟨false,8426556108⟩⟩,
        ⟨⟨true,757181237⟩,⟨true,755382891⟩⟩, ⟨⟨false,71638066⟩,⟨false,71882531⟩⟩,
        ⟨⟨true,7071044⟩,⟨true,7038333⟩⟩, ⟨⟨false,708809⟩,⟨false,713184⟩⟩,
        ⟨⟨true,73307⟩,⟨true,72678⟩⟩, ⟨⟨false,7530⟩,⟨false,7682⟩⟩, ⟨⟨true,857⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037195235953⟩,⟨false,2037433014004⟩⟩, [
        ⟨⟨false,2032775198730⟩,⟨false,2033016500191⟩⟩,
        ⟨⟨true,91359081892⟩,⟨true,91260829979⟩⟩, ⟨⟨false,8811409994⟩,⟨false,8825508012⟩⟩,
        ⟨⟨true,735233084⟩,⟨true,733343527⟩⟩, ⟨⟨false,72126371⟩,⟨false,72376788⟩⟩,
        ⟨⟨true,6994290⟩,⟨true,6961233⟩⟩, ⟨⟨false,707000⟩,⟨false,711422⟩⟩,
        ⟨⟨true,72829⟩,⟨true,72153⟩⟩, ⟨⟨false,7474⟩,⟨false,7676⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037195235953⟩,⟨false,2037433014004⟩⟩,
        ⟨⟨true,91727271115⟩,⟨true,91628676426⟩⟩, ⟨⟨false,8847587298⟩,⟨false,8861759889⟩⟩,
        ⟨⟨true,738736774⟩,⟨true,736835755⟩⟩, ⟨⟨false,72481109⟩,⟨false,72733156⟩⟩,
        ⟨⟨true,7030747⟩,⟨true,6997469⟩⟩, ⟨⟨false,710779⟩,⟨false,715228⟩⟩,
        ⟨⟨true,73227⟩,⟨true,72550⟩⟩, ⟨⟨false,7517⟩,⟨false,7717⟩⟩, ⟨⟨true,873⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293920425073⟩,⟨false,2294217096002⟩⟩, [
        ⟨⟨false,2288539741539⟩,⟨false,2288840556325⟩⟩,
        ⟨⟨true,69647597540⟩,⟨true,69534396996⟩⟩, ⟨⟨false,10727001373⟩,⟨false,10742971640⟩⟩,
        ⟨⟨true,560070690⟩,⟨true,557941622⟩⟩, ⟨⟨false,88660299⟩,⟨false,88947676⟩⟩,
        ⟨⟨true,5389904⟩,⟨true,5351481⟩⟩, ⟨⟨false,866357⟩,⟨false,871548⟩⟩,
        ⟨⟨true,56701⟩,⟨true,55893⟩⟩, ⟨⟨false,9117⟩,⟨false,9371⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293920425073⟩,⟨false,2294217096002⟩⟩,
        ⟨⟨true,69927928281⟩,⟨true,69814417356⟩⟩, ⟨⟨false,10771477382⟩,⟨false,10787517223⟩⟩,
        ⟨⟨true,562769275⟩,⟨true,560627831⟩⟩, ⟨⟨false,89095007⟩,⟨false,89384236⟩⟩,
        ⟨⟨true,5418259⟩,⟨true,5379583⟩⟩, ⟨⟨false,870971⟩,⟨false,876195⟩⟩,
        ⟨⟨true,57012⟩,⟨true,56202⟩⟩, ⟨⟨false,9169⟩,⟨false,9420⟩⟩, ⟨⟨true,723⟩,⟨true,526⟩⟩,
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
    ⟨true, ⟨⟨false,1928105107108⟩,⟨false,1928723074013⟩⟩, [
        ⟨⟨false,1919773648960⟩,⟨false,1920388124310⟩⟩,
        ⟨⟨true,175972507321⟩,⟨true,175800135378⟩⟩,
        ⟨⟨false,16610709180⟩,⟨false,16641688263⟩⟩, ⟨⟨true,1617471112⟩,⟨true,1612708467⟩⟩,
        ⟨⟨false,160221534⟩,⟨false,160900403⟩⟩, ⟨⟨true,16319419⟩,⟨true,16226605⟩⟩,
        ⟨⟨false,1669692⟩,⟨false,1682088⟩⟩, ⟨⟨true,175720⟩,⟨true,174067⟩⟩,
        ⟨⟨false,18334⟩,⟨false,18575⟩⟩, ⟨⟨true,1998⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1928105107108⟩,⟨false,1928723074013⟩⟩,
        ⟨⟨true,176782686449⟩,⟨true,176609121311⟩⟩,
        ⟨⟨false,16691090738⟩,⟨false,16722287377⟩⟩, ⟨⟨true,1625646276⟩,⟨true,1620850114⟩⟩,
        ⟨⟨false,161059395⟩,⟨false,161743053⟩⟩, ⟨⟨true,16407441⟩,⟨true,16313969⟩⟩,
        ⟨⟨false,1678904⟩,⟨false,1691383⟩⟩, ⟨⟨true,176709⟩,⟨true,175049⟩⟩,
        ⟨⟨false,18436⟩,⟨false,18681⟩⟩, ⟨⟨true,2010⟩,⟨true,1940⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2805315065225⟩,⟨false,2806168626970⟩⟩, [
        ⟨⟨false,2796353597912⟩,⟨false,2797202661874⟩⟩,
        ⟨⟨true,205928777405⟩,⟨true,205690960165⟩⟩,
        ⟨⟨false,17867862131⟩,⟨false,17905172049⟩⟩, ⟨⟨true,1675863487⟩,⟨true,1670614471⟩⟩,
        ⟨⟨false,163027746⟩,⟨false,163742074⟩⟩, ⟨⟨true,16462448⟩,⟨true,16367090⟩⟩,
        ⟨⟨false,1676870⟩,⟨false,1689479⟩⟩, ⟨⟨true,176130⟩,⟨true,174423⟩⟩,
        ⟨⟨false,18335⟩,⟨false,18624⟩⟩, ⟨⟨true,2030⟩,⟨true,1912⟩⟩,
        ⟨⟨false,170⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2805315065225⟩,⟨false,2806168626970⟩⟩,
        ⟨⟨true,206768118064⟩,⟨true,206528969175⟩⟩,
        ⟨⟨false,17949650495⟩,⟨false,17987190119⟩⟩, ⟨⟨true,1684110047⟩,⟨true,1678826571⟩⟩,
        ⟨⟨false,163869218⟩,⟨false,164588404⟩⟩, ⟨⟨true,16550662⟩,⟨true,16454644⟩⟩,
        ⟨⟨false,1686092⟩,⟨false,1698785⟩⟩, ⟨⟨true,177119⟩,⟨true,175406⟩⟩,
        ⟨⟨false,18437⟩,⟨false,18730⟩⟩, ⟨⟨true,2042⟩,⟨true,1924⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3159995009035⟩,⟨false,3160963464579⟩⟩, [
        ⟨⟨false,3150881435536⟩,⟨false,3151845582771⟩⟩,
        ⟨⟨true,197397111547⟩,⟨true,197135905154⟩⟩,
        ⟨⟨false,18171214615⟩,⟨false,18209581580⟩⟩, ⟨⟨true,1663296368⟩,⟨true,1657977849⟩⟩,
        ⟨⟨false,163592759⟩,⟨false,164312142⟩⟩, ⟨⟨true,16435741⟩,⟨true,16339998⟩⟩,
        ⟨⟨false,1678160⟩,⟨false,1690833⟩⟩, ⟨⟨true,176084⟩,⟨true,174329⟩⟩,
        ⟨⟨false,18320⟩,⟨false,18657⟩⟩, ⟨⟨true,2046⟩,⟨true,1880⟩⟩,
        ⟨⟨false,154⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3159995009035⟩,⟨false,3160963464579⟩⟩,
        ⟨⟨true,198230137096⟩,⟨true,197967620683⟩⟩,
        ⟨⟨false,18253287168⟩,⟨false,18291883331⟩⟩, ⟨⟨true,1671529513⟩,⟨true,1666176450⟩⟩,
        ⟨⟨false,164434890⟩,⟨false,165159132⟩⟩, ⟨⟨true,16523922⟩,⟨true,16427518⟩⟩,
        ⟨⟨false,1687383⟩,⟨false,1700141⟩⟩, ⟨⟨true,177073⟩,⟨true,175311⟩⟩,
        ⟨⟨false,18422⟩,⟨false,18763⟩⟩, ⟨⟨true,2058⟩,⟨true,1892⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3287438246736⟩,⟨false,3288473396819⟩⟩, [
        ⟨⟨false,3277867871100⟩,⟨false,3278899140254⟩⟩,
        ⟨⟨true,186854097573⟩,⟨true,186584864484⟩⟩,
        ⟨⟨false,19081882696⟩,⟨false,19121460265⟩⟩, ⟨⟨true,1581573426⟩,⟨true,1576119062⟩⟩,
        ⟨⟨false,171186705⟩,⟨false,171922791⟩⟩, ⟨⟨true,15708084⟩,⟨true,15609984⟩⟩,
        ⟨⟨false,1749743⟩,⟨false,1762770⟩⟩, ⟨⟨true,168895⟩,⟨true,167065⟩⟩,
        ⟨⟨false,19036⟩,⟨false,19423⟩⟩, ⟨⟨true,1992⟩,⟨true,1778⟩⟩,
        ⟨⟨false,142⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3287438246736⟩,⟨false,3288473396819⟩⟩,
        ⟨⟨true,187646133188⟩,⟨true,187375596588⟩⟩,
        ⟨⟨false,19167765677⟩,⟨false,19207571856⟩⟩, ⟨⟨true,1589441235⟩,⟨true,1583952353⟩⟩,
        ⟨⟨false,172064789⟩,⟨false,172805778⟩⟩, ⟨⟨true,15792649⟩,⟨true,15693876⟩⟩,
        ⟨⟨false,1759339⟩,⟨false,1772450⟩⟩, ⟨⟨true,169849⟩,⟨true,168006⟩⟩,
        ⟨⟨false,19143⟩,⟨false,19533⟩⟩, ⟨⟨true,2004⟩,⟨true,1790⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,944892805120⟩,⟨true,936302870528⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,944892805120⟩,⟨true,936302870528⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z9B0
