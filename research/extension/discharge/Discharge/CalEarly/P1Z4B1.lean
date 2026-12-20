import Discharge.CalEarly.P1Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z4B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z4D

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

private def midA : Iv := ⟨⟨false,7094866558985⟩,⟨false,7096497714709⟩⟩
private def halfA : Iv := ⟨⟨false,3664021502035⟩,⟨false,3664041536268⟩⟩
private def midB : Iv := ⟨⟨false,14552409308024⟩,⟨false,14554099708619⟩⟩
private def halfB : Iv := ⟨⟨false,3793521247000⟩,⟨false,3793560457647⟩⟩
private def midDiff : Iv := ⟨⟨true,7457601993911⟩,⟨true,7457542749036⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703995444025⟩,⟨true,3703964495140⟩⟩,
    ⟨⟨false,128638803667⟩,⟨false,128638851023⟩⟩, ⟨⟨false,426923412⟩,⟨false,427015580⟩⟩,
    ⟨⟨true,20343466⟩,⟨true,20342440⟩⟩, ⟨⟨true,475924⟩,⟨true,475831⟩⟩,
    ⟨⟨false,24046⟩,⟨false,24053⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703962357538⟩,⟨false,3703997595465⟩⟩,
    ⟨⟨false,129376946596⟩,⟨false,129377301808⟩⟩, ⟨⟨false,812125268⟩,⟨false,812205046⟩⟩,
    ⟨⟨true,15785177⟩,⟨true,15784329⟩⟩, ⟨⟨true,769329⟩,⟨true,769271⟩⟩,
    ⟨⟨false,15104⟩,⟨false,15110⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923249621330⟩,⟨false,923405161883⟩⟩, [
        ⟨⟨false,919475327243⟩,⟨false,919634319072⟩⟩,
        ⟨⟨true,81807895373⟩,⟨true,81760967863⟩⟩, ⟨⟨false,7523023972⟩,⟨false,7532404658⟩⟩,
        ⟨⟨true,715038544⟩,⟨true,713517495⟩⟩, ⟨⟨false,69462934⟩,⟨false,69686155⟩⟩,
        ⟨⟨true,6943946⟩,⟨true,6912893⟩⟩, ⟨⟨false,700672⟩,⟨false,704881⟩⟩,
        ⟨⟨true,72672⟩,⟨true,72089⟩⟩, ⟨⟨false,7498⟩,⟨false,7601⟩⟩, ⟨⟨true,819⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923249621330⟩,⟨false,923405161883⟩⟩,
        ⟨⟨true,82166054500⟩,⟨true,82118821779⟩⟩, ⟨⟨false,7557866271⟩,⟨false,7567312899⟩⟩,
        ⟨⟨true,718517204⟩,⟨true,716985380⟩⟩, ⟨⟨false,69814477⟩,⟨false,70039278⟩⟩,
        ⟨⟨true,6980344⟩,⟨true,6949078⟩⟩, ⟨⟨false,704443⟩,⟨false,708679⟩⟩,
        ⟨⟨true,73070⟩,⟨true,72493⟩⟩, ⟨⟨false,7540⟩,⟨false,7646⟩⟩, ⟨⟨true,825⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1596295190503⟩,⟨false,1596493951441⟩⟩, [
        ⟨⟨false,1592095278827⟩,⟨false,1592297506069⟩⟩,
        ⟨⟨true,102939066938⟩,⟨true,102861997026⟩⟩, ⟨⟨false,8372102847⟩,⟨false,8384861922⟩⟩,
        ⟨⟨true,753260257⟩,⟨true,751476682⟩⟩, ⟨⟨false,71261021⟩,⟨false,71503474⟩⟩,
        ⟨⟨true,7033682⟩,⟨true,7001232⟩⟩, ⟨⟨false,705106⟩,⟨false,709450⟩⟩,
        ⟨⟨true,72932⟩,⟨true,72300⟩⟩, ⟨⟨false,7491⟩,⟨false,7642⟩⟩, ⟨⟨true,851⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596295190503⟩,⟨false,1596493951441⟩⟩,
        ⟨⟨true,103316318603⟩,⟨true,103238871104⟩⟩, ⟨⟨false,8407846288⟩,⟨false,8420677850⟩⟩,
        ⟨⟨true,756783720⟩,⟨true,754988860⟩⟩, ⟨⟨false,71614796⟩,⟨false,71858867⟩⟩,
        ⟨⟨true,7070199⟩,⟨true,7037531⟩⟩, ⟨⟨false,708883⟩,⟨false,713255⟩⟩,
        ⟨⟨true,73330⟩,⟨true,72704⟩⟩, ⟨⟨false,7533⟩,⟨false,7687⟩⟩, ⟨⟨true,857⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035789643095⟩,⟨false,2036027093653⟩⟩, [
        ⟨⟨false,2031372710418⟩,⟨false,2031613689453⟩⟩,
        ⟨⟨true,91279217378⟩,⟨true,91181210646⟩⟩, ⟨⟨false,8805216686⟩,⟨false,8819285449⟩⟩,
        ⟨⟨true,734858779⟩,⟨true,732972771⟩⟩, ⟨⟨false,72101660⟩,⟨false,72351668⟩⟩,
        ⟨⟨true,6993522⟩,⟨true,6960503⟩⟩, ⟨⟨false,707067⟩,⟨false,711487⟩⟩,
        ⟨⟨true,72852⟩,⟨true,72172⟩⟩, ⟨⟨false,7478⟩,⟨false,7677⟩⟩, ⟨⟨true,867⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035789643095⟩,⟨false,2036027093653⟩⟩,
        ⟨⟨true,91647219951⟩,⟨true,91548871019⟩⟩, ⟨⟨false,8841381594⟩,⟨false,8855524825⟩⟩,
        ⟨⟨true,738362088⟩,⟨true,736464634⟩⟩, ⟨⟨false,72456427⟩,⟨false,72708068⟩⟩,
        ⟨⟨true,7029987⟩,⟨true,6996750⟩⟩, ⟨⟨false,710848⟩,⟨false,715294⟩⟩,
        ⟨⟨true,73250⟩,⟨true,72576⟩⟩, ⟨⟨false,7520⟩,⟨false,7722⟩⟩, ⟨⟨true,873⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292856569976⟩,⟨false,2293152901700⟩⟩, [
        ⟨⟨false,2287478235444⟩,⟨false,2287778715244⟩⟩,
        ⟨⟨true,69544938585⟩,⟨true,69431977690⟩⟩, ⟨⟨false,10722319339⟩,⟨false,10738259117⟩⟩,
        ⟨⟨true,559601191⟩,⟨true,557475683⟩⟩, ⟨⟨false,88640689⟩,⟨false,88927666⟩⟩,
        ⟨⟨true,5389005⟩,⟨true,5350624⟩⟩, ⟨⟨false,866401⟩,⟨false,871591⟩⟩,
        ⟨⟨true,56730⟩,⟨true,55921⟩⟩, ⟨⟨false,9120⟩,⟨false,9372⟩⟩, ⟨⟨true,718⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292856569976⟩,⟨false,2293152901700⟩⟩,
        ⟨⟨true,69825035037⟩,⟨true,69711764399⟩⟩, ⟨⟨false,10766785509⟩,⟨false,10782794740⟩⟩,
        ⟨⟨true,562299348⟩,⟨true,560161452⟩⟩, ⟨⟨false,89075413⟩,⟨false,89364244⟩⟩,
        ⟨⟨true,5417375⟩,⟨true,5378738⟩⟩, ⟨⟨false,871015⟩,⟨false,876236⟩⟩,
        ⟨⟨true,57041⟩,⟨true,56235⟩⟩, ⟨⟨false,9170⟩,⟨false,9425⟩⟩, ⟨⟨true,723⟩,⟨true,528⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1925045138481⟩,⟨false,1925661171121⟩⟩, [
        ⟨⟨false,1916732967086⟩,⟨false,1917345573265⟩⟩,
        ⟨⟨true,175627248955⟩,⟨true,175454803403⟩⟩,
        ⟨⟨false,16572183188⟩,⟨false,16603175480⟩⟩, ⟨⟨true,1613192530⟩,⟨true,1608429836⟩⟩,
        ⟨⟨false,159745688⟩,⟨false,160424243⟩⟩, ⟨⟨true,16266207⟩,⟨true,16173482⟩⟩,
        ⟨⟨false,1663734⟩,⟨false,1676113⟩⟩, ⟨⟨true,175047⟩,⟨true,173397⟩⟩,
        ⟨⟨false,18254⟩,⟨false,18500⟩⟩, ⟨⟨true,1988⟩,⟨true,1921⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1925045138481⟩,⟨false,1925661171121⟩⟩,
        ⟨⟨true,176435279024⟩,⟨true,176261646467⟩⟩,
        ⟨⟨false,16652326346⟩,⟨false,16683535491⟩⟩, ⟨⟨true,1621340980⟩,⟨true,1616544863⟩⟩,
        ⟨⟨false,160580565⟩,⟨false,161263891⟩⟩, ⟨⟨true,16353890⟩,⟨true,16260510⟩⟩,
        ⟨⟨false,1672908⟩,⟨false,1685370⟩⟩, ⟨⟨true,176032⟩,⟨true,174371⟩⟩,
        ⟨⟨false,18360⟩,⟨false,18604⟩⟩, ⟨⟨true,1999⟩,⟨true,1930⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2801741737617⟩,⟨false,2802592712588⟩⟩, [
        ⟨⟨false,2792800938282⟩,⟨false,2793647490926⟩⟩,
        ⟨⟨true,205536110082⟩,⟨true,205298079117⟩⟩,
        ⟨⟨false,17826563287⟩,⟨false,17863891156⟩⟩, ⟨⟨true,1671424199⟩,⟨true,1666175248⟩⟩,
        ⟨⟨false,162542580⟩,⟨false,163256555⟩⟩, ⟨⟨true,16408688⟩,⟨true,16313429⟩⟩,
        ⟨⟨false,1670883⟩,⟨false,1683471⟩⟩, ⟨⟨true,175456⟩,⟨true,173751⟩⟩,
        ⟨⟨false,18255⟩,⟨false,18549⟩⟩, ⟨⟨true,2020⟩,⟨true,1905⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2801741737617⟩,⟨false,2802592712588⟩⟩,
        ⟨⟨true,206373221040⟩,⟨true,206133865118⟩⟩,
        ⟨⟨false,17908108595⟩,⟨false,17945665430⟩⟩, ⟨⟨true,1679643773⟩,⟨true,1674360461⟩⟩,
        ⟨⟨false,163381049⟩,⟨false,164099868⟩⟩, ⟨⟨true,16496564⟩,⟨true,16400644⟩⟩,
        ⟨⟨false,1680065⟩,⟨false,1692739⟩⟩, ⟨⟨true,176441⟩,⟨true,174725⟩⟩,
        ⟨⟨false,18361⟩,⟨false,18653⟩⟩, ⟨⟨true,2031⟩,⟨true,1914⟩⟩,
        ⟨⟨false,170⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3156577352998⟩,⟨false,3157543036309⟩⟩, [
        ⟨⟨false,3147484094491⟩,⟨false,3148445547812⟩⟩,
        ⟨⟨true,196989028896⟩,⟨true,196727513914⟩⟩,
        ⟨⟨false,18130615662⟩,⟨false,18169006062⟩⟩, ⟨⟨true,1658821828⟩,⟨true,1653502993⟩⟩,
        ⟨⟨false,163109457⟩,⟨false,163828504⟩⟩, ⟨⟨true,16381882⟩,⟨true,16286233⟩⟩,
        ⟨⟨false,1672179⟩,⟨false,1684829⟩⟩, ⟨⟨true,175410⟩,⟨true,173656⟩⟩,
        ⟨⟨false,18240⟩,⟨false,18582⟩⟩, ⟨⟨true,2036⟩,⟨true,1873⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3156577352998⟩,⟨false,3157543036309⟩⟩,
        ⟨⟨true,197819806971⟩,⟨true,197556988742⟩⟩,
        ⟨⟨false,18212446097⟩,⟨false,18251064955⟩⟩, ⟨⟨true,1667027938⟩,⟨true,1661674654⟩⟩,
        ⟨⟨false,163948583⟩,⟨false,164672487⟩⟩, ⟨⟨true,16469725⟩,⟨true,16373416⟩⟩,
        ⟨⟨false,1681363⟩,⟨false,1694100⟩⟩, ⟨⟨true,176394⟩,⟨true,174630⟩⟩,
        ⟨⟨false,18346⟩,⟨false,18686⟩⟩, ⟨⟨true,2047⟩,⟨true,1882⟩⟩,
        ⟨⟨false,154⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3284209900614⟩,⟨false,3285242279647⟩⟩, [
        ⟨⟨false,3274658829792⟩,⟨false,3275687409739⟩⟩,
        ⟨⟨true,186426434312⟩,⟨true,186156844954⟩⟩,
        ⟨⟨false,19043291306⟩,⟨false,19082900085⟩⟩, ⟨⟨true,1576892572⟩,⟨true,1571436884⟩⟩,
        ⟨⟨false,170724820⟩,⟨false,171460699⟩⟩, ⟨⟨true,15651976⟩,⟨true,15553948⟩⟩,
        ⟨⟨false,1744003⟩,⟨false,1757006⟩⟩, ⟨⟨true,168196⟩,⟨true,166366⟩⟩,
        ⟨⟨false,18960⟩,⟨false,19351⟩⟩, ⟨⟨true,1982⟩,⟨true,1771⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3284209900614⟩,⟨false,3285242279647⟩⟩,
        ⟨⟨true,187216118687⟩,⟨true,186945232737⟩⟩,
        ⟨⟨false,19128942939⟩,⟨false,19168779585⟩⟩, ⟨⟨true,1584732210⟩,⟨true,1579242102⟩⟩,
        ⟨⟨false,171600016⟩,⟨false,172340800⟩⟩, ⟨⟨true,15736188⟩,⟨true,15637488⟩⟩,
        ⟨⟨false,1753558⟩,⟨false,1766654⟩⟩, ⟨⟨true,169141⟩,⟨true,167299⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19459⟩⟩, ⟨⟨true,1993⟩,⟨true,1780⟩⟩,
        ⟨⟨false,142⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1022202216448⟩,⟨true,1013612281856⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1022202216448⟩,⟨true,1013612281856⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z4B1
