import Discharge.CalEarly.P1Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z12B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z12D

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

private def midA : Iv := ⟨⟨false,7119303268643⟩,⟨false,7122565311648⟩⟩
private def halfA : Iv := ⟨⟨false,3664306576801⟩,⟨false,3664346509918⟩⟩
private def midB : Iv := ⟨⟨false,14577704875528⟩,⟨false,14581085146560⟩⟩
private def halfB : Iv := ⟨⟨false,3794095030078⟩,⟨false,3794173324999⟩⟩
private def midDiff : Iv := ⟨⟨true,7458519834914⟩,⟨true,7458401606881⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704491299991⟩,⟨true,3704429230509⟩⟩,
    ⟨⟨false,128639387040⟩,⟨false,128639480588⟩⟩, ⟨⟨false,428305438⟩,⟨false,428489669⟩⟩,
    ⟨⟨true,20328512⟩,⟨true,20326469⟩⟩, ⟨⟨true,477312⟩,⟨true,477134⟩⟩,
    ⟨⟨false,24011⟩,⟨false,24020⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704425570261⟩,⟨false,3704495015594⟩⟩,
    ⟨⟨false,129381945294⟩,⟨false,129382652802⟩⟩, ⟨⟨false,813321633⟩,⟨false,813481127⟩⟩,
    ⟨⟨true,15772612⟩,⟨true,15770932⟩⟩, ⟨⟨true,770155⟩,⟨true,770047⟩⟩,
    ⟨⟨false,15082⟩,⟨false,15088⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,925360727442⟩,⟨false,925659003731⟩⟩, [
        ⟨⟨false,921579522495⟩,⟨false,921882967400⟩⟩,
        ⟨⟨true,81989206187⟩,⟨true,81902665161⟩⟩, ⟨⟨false,7532142898⟩,⟨false,7547465231⟩⟩,
        ⟨⟨true,716317691⟩,⟨true,714027625⟩⟩, ⟨⟨false,69479080⟩,⟨false,69796269⟩⟩,
        ⟨⟨true,6953462⟩,⟨true,6911215⟩⟩, ⟨⟨false,700171⟩,⟨false,705697⟩⟩,
        ⟨⟨true,72741⟩,⟨true,72006⟩⟩, ⟨⟨false,7484⟩,⟨false,7608⟩⟩, ⟨⟨true,821⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925360727442⟩,⟨false,925659003731⟩⟩,
        ⟨⟨true,82347790429⟩,⟨true,82260989273⟩⟩, ⟨⟨false,7567013635⟩,⟨false,7582408155⟩⟩,
        ⟨⟨true,719799122⟩,⟨true,717496649⟩⟩, ⟨⟨false,69830569⟩,⟨false,70149605⟩⟩,
        ⟨⟨true,6989874⟩,⟨true,6947373⟩⟩, ⟨⟨false,703938⟩,⟨false,709498⟩⟩,
        ⟨⟨true,73142⟩,⟨true,72403⟩⟩, ⟨⟨false,7527⟩,⟨false,7652⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1598945570660⟩,⟨false,1599323521080⟩⟩, [
        ⟨⟨false,1594738845757⟩,⟨false,1595122514178⟩⟩,
        ⟨⟨true,103125583007⟩,⟨true,102988232508⟩⟩, ⟨⟨false,8379858736⟩,⟨false,8399828523⟩⟩,
        ⟨⟨true,754520074⟩,⟨true,751891794⟩⟩, ⟨⟨false,71271015⟩,⟨false,71611910⟩⟩,
        ⟨⟨true,7043077⟩,⟨true,6999171⟩⟩, ⟨⟨false,704581⟩,⟨false,710256⟩⟩,
        ⟨⟨true,73000⟩,⟨true,72215⟩⟩, ⟨⟨false,7477⟩,⟨false,7649⟩⟩, ⟨⟨true,853⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598945570660⟩,⟨false,1599323521080⟩⟩,
        ⟨⟨true,103503225943⟩,⟨true,103365553330⟩⟩, ⟨⟨false,8415628615⟩,⟨false,8435677213⟩⟩,
        ⟨⟨true,758046199⟩,⟨true,755404965⟩⟩, ⟨⟨false,71624728⟩,⟨false,71967509⟩⟩,
        ⟨⟨true,7079606⟩,⟨true,7035441⟩⟩, ⟨⟨false,708355⟩,⟨false,714065⟩⟩,
        ⟨⟨true,73402⟩,⟨true,72612⟩⟩, ⟨⟨false,7520⟩,⟨false,7693⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2038112182030⟩,⟨false,2038549536779⟩⟩, [
        ⟨⟨false,2033688043411⟩,⟨false,2034131495040⟩⟩,
        ⟨⟨true,91465980907⟩,⟨true,91294452698⟩⟩, ⟨⟨false,8813093613⟩,⟨false,8835067612⟩⟩,
        ⟨⟨true,736106618⟩,⟨true,733337356⟩⟩, ⟨⟨false,72112541⟩,⟨false,72463178⟩⟩,
        ⟨⟨true,7002856⟩,⟨true,6958257⟩⟩, ⟨⟨false,706546⟩,⟨false,712305⟩⟩,
        ⟨⟨true,72920⟩,⟨true,72087⟩⟩, ⟨⟨false,7464⟩,⟨false,7684⟩⟩, ⟨⟨true,869⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2038112182030⟩,⟨false,2038549536779⟩⟩,
        ⟨⟨true,91834356407⟩,⟨true,91662546904⟩⟩, ⟨⟨false,8849285938⟩,⟨false,8871340752⟩⟩,
        ⟨⟨true,739612533⟩,⟨true,736830142⟩⟩, ⟨⟨false,72467252⟩,⟨false,72819789⟩⟩,
        ⟨⟨true,7039336⟩,⟨true,6994477⟩⟩, ⟨⟨false,710323⟩,⟨false,716116⟩⟩,
        ⟨⟨true,73322⟩,⟨true,72484⟩⟩, ⟨⟨false,7507⟩,⟨false,7728⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294571804915⟩,⟨false,2295106078173⟩⟩, [
        ⟨⟨false,2289187469940⟩,⟨false,2289728922019⟩⟩,
        ⟨⟨true,69777836319⟩,⟨true,69580738442⟩⟩, ⟨⟨false,10726556127⟩,⟨false,10751941883⟩⟩,
        ⟨⟨true,561144522⟩,⟨true,557943777⟩⟩, ⟨⟨false,88627099⟩,⟨false,89037384⟩⟩,
        ⟨⟨true,5400385⟩,⟨true,5347795⟩⟩, ⟨⟨false,865712⟩,⟨false,872540⟩⟩,
        ⟨⟨true,56811⟩,⟨true,55813⟩⟩, ⟨⟨false,9105⟩,⟨false,9381⟩⟩, ⟨⟨true,720⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294571804915⟩,⟨false,2295106078173⟩⟩,
        ⟨⟨true,70058399332⟩,⟨true,69861065117⟩⟩, ⟨⟨false,10771042421⟩,⟨false,10796505413⟩⟩,
        ⟨⟨true,563845811⟩,⟨true,560630670⟩⟩, ⟨⟨false,89061729⟩,⟨false,89474193⟩⟩,
        ⟨⟨true,5428770⟩,⟨true,5375880⟩⟩, ⟨⟨false,870321⟩,⟨false,877190⟩⟩,
        ⟨⟨true,57128⟩,⟨true,56123⟩⟩, ⟨⟨false,9157⟩,⟨false,9433⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1930144780981⟩,⟨false,1931112259557⟩⟩, [
        ⟨⟨false,1921798451869⟩,⟨false,1922766411055⟩⟩,
        ⟨⟨true,176257753510⟩,⟨true,175990860362⟩⟩,
        ⟨⟨false,16629176300⟩,⟨false,16674614510⟩⟩, ⟨⟨true,1621216593⟩,⟨true,1614538447⟩⟩,
        ⟨⟨false,160406379⟩,⟨false,161324667⟩⟩, ⟨⟨true,16367494⟩,⟨true,16245573⟩⟩,
        ⟨⟨false,1671666⟩,⟨false,1687547⟩⟩, ⟨⟨true,176341⟩,⟨true,174274⟩⟩,
        ⟨⟨false,18353⟩,⟨false,18645⟩⟩, ⟨⟨true,2007⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1930144780981⟩,⟨false,1931112259557⟩⟩,
        ⟨⟨true,177069279366⟩,⟨true,176801294841⟩⟩,
        ⟨⟨false,16709702173⟩,⟨false,16755374655⟩⟩, ⟨⟨true,1629410713⟩,⟨true,1622694744⟩⟩,
        ⟨⟨false,161245751⟩,⟨false,162169534⟩⟩, ⟨⟨true,16455773⟩,⟨true,16333095⟩⟩,
        ⟨⟨false,1680887⟩,⟨false,1696878⟩⟩, ⟨⟨true,177337⟩,⟨true,175258⟩⟩,
        ⟨⟨false,18457⟩,⟨false,18753⟩⟩, ⟨⟨true,2018⟩,⟨true,1942⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2807696924757⟩,⟨false,2808958293573⟩⟩, [
        ⟨⟨false,2798719326201⟩,⟨false,2799981057056⟩⟩,
        ⟨⟨true,206257999257⟩,⟨true,205895440248⟩⟩,
        ⟨⟨false,17886954025⟩,⟨false,17940737140⟩⟩, ⟨⟨true,1679764734⟩,⟨true,1672474196⟩⟩,
        ⟨⟨false,163214049⟩,⟨false,164175515⟩⟩, ⟨⟨true,16511062⟩,⟨true,16386133⟩⟩,
        ⟨⟨false,1678847⟩,⟨false,1694971⟩⟩, ⟨⟨true,176754⟩,⟨true,174631⟩⟩,
        ⟨⟨false,18354⟩,⟨false,18694⟩⟩, ⟨⟨true,2039⟩,⟨true,1916⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2807696924757⟩,⟨false,2808958293573⟩⟩,
        ⟨⟨true,207098724522⟩,⟨true,206734952657⟩⟩,
        ⟨⟨false,17968889285⟩,⟨false,18022918978⟩⟩, ⟨⟨true,1688030428⟩,⟨true,1680701079⟩⟩,
        ⟨⟨false,164057037⟩,⟨false,165024071⟩⟩, ⟨⟨true,16599535⟩,⟨true,16473842⟩⟩,
        ⟨⟨false,1688079⟩,⟨false,1704312⟩⟩, ⟨⟨true,177751⟩,⟨true,175615⟩⟩,
        ⟨⟨false,18458⟩,⟨false,18802⟩⟩, ⟨⟨true,2050⟩,⟨true,1926⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3162255787809⟩,⟨false,3163649545998⟩⟩, [
        ⟨⟨false,3153126154909⟩,⟨false,3154520721228⟩⟩,
        ⟨⟨true,197741182857⟩,⟨true,197343438650⟩⟩,
        ⟨⟨false,18189624455⟩,⟨false,18245028735⟩⟩, ⟨⟨true,1667232402⟩,⟨true,1659842492⟩⟩,
        ⟨⟨false,163777206⟩,⟨false,164745366⟩⟩, ⟨⟨true,16484458⟩,⟨true,16359049⟩⟩,
        ⟨⟨false,1680131⟩,⟨false,1696325⟩⟩, ⟨⟨true,176708⟩,⟨true,174537⟩⟩,
        ⟨⟨false,18339⟩,⟨false,18727⟩⟩, ⟨⟨true,2055⟩,⟨true,1884⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3162255787809⟩,⟨false,3163649545998⟩⟩,
        ⟨⟨true,198575600861⟩,⟨true,198176669625⟩⟩,
        ⟨⟨false,18271843372⟩,⟨false,18327493750⟩⟩, ⟨⟨true,1675484714⟩,⟨true,1668055894⟩⟩,
        ⟨⟨false,164620850⟩,⟨false,165594585⟩⟩, ⟨⟨true,16572898⟩,⟨true,16446724⟩⟩,
        ⟨⟨false,1689365⟩,⟨false,1705667⟩⟩, ⟨⟨true,177705⟩,⟨true,175521⟩⟩,
        ⟨⟨false,18443⟩,⟨false,18835⟩⟩, ⟨⟨true,2066⟩,⟨true,1894⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3289551896688⟩,⟨false,3291033444339⟩⟩, [
        ⟨⟨false,3279965997258⟩,⟨false,3281449031983⟩⟩,
        ⟨⟨true,187214447469⟩,⟨true,186802826114⟩⟩,
        ⟨⟨false,19098557634⟩,⟨false,19156003847⟩⟩, ⟨⟨true,1585692396⟩,⟨true,1578064902⟩⟩,
        ⟨⟨false,171351810⟩,⟨false,172348476⟩⟩, ⟨⟨true,15758865⟩,⟨true,15629755⟩⟩,
        ⟨⟨false,1751493⟩,⟨false,1768192⟩⟩, ⟨⟨true,169546⟩,⟨true,167279⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19492⟩⟩, ⟨⟨true,2001⟩,⟨true,1782⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3289551896688⟩,⟨false,3291033444339⟩⟩,
        ⟨⟨true,188007938367⟩,⟨true,187595143298⟩⟩,
        ⟨⟨false,19184579871⟩,⟨false,19242272323⟩⟩, ⟨⟨true,1593580164⟩,⟨true,1585913600⟩⟩,
        ⟨⟨false,172231314⟩,⟨false,173233636⟩⟩, ⟨⟨true,15843701⟩,⟨true,15713806⟩⟩,
        ⟨⟨false,1761096⟩,⟨false,1777907⟩⟩, ⟨⟨true,170503⟩,⟨true,168225⟩⟩,
        ⟨⟨false,19161⟩,⟨false,19604⟩⟩, ⟨⟨true,2012⟩,⟨true,1792⟩⟩,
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
        (hz : (⟨⟨true,893353197568⟩,⟨true,876173328384⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,893353197568⟩,⟨true,876173328384⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z12B0
