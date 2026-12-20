import Discharge.CalEarly.P1Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z3B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z3D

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

private def midA : Iv := ⟨⟨false,7089979273368⟩,⟨false,7091610455072⟩⟩
private def halfA : Iv := ⟨⟨false,3663964515491⟩,⟨false,3663984562824⟩⟩
private def midB : Iv := ⟨⟨false,14547350306028⟩,⟨false,14549040757937⟩⟩
private def halfB : Iv := ⟨⟨false,3793406517165⟩,⟨false,3793445740047⟩⟩
private def midDiff : Iv := ⟨⟨true,7457430302867⟩,⟨true,7457371032657⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703902599689⟩,⟨true,3703871649562⟩⟩,
    ⟨⟨false,128638687177⟩,⟨false,128638734647⟩⟩, ⟨⟨false,426646925⟩,⟨false,426739102⟩⟩,
    ⟨⟨true,20346456⟩,⟨true,20345429⟩⟩, ⟨⟨true,475663⟩,⟨true,475570⟩⟩,
    ⟨⟨false,24053⟩,⟨false,24060⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703869471639⟩,⟨false,3703904791448⟩⟩,
    ⟨⟨false,129375947434⟩,⟨false,129376302931⟩⟩, ⟨⟨false,811885948⟩,⟨false,811965731⟩⟩,
    ⟨⟨true,15787692⟩,⟨true,15786846⟩⟩, ⟨⟨true,769173⟩,⟨true,769116⟩⟩,
    ⟨⟨false,15108⟩,⟨false,15114⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922827910724⟩,⟨false,922983422949⟩⟩, [
        ⟨⟨false,919057758007⟩,⟨false,919216718331⟩⟩,
        ⟨⟨true,81743539703⟩,⟨true,81696650534⟩⟩, ⟨⟨false,7514777927⟩,⟨false,7524149559⟩⟩,
        ⟨⟨true,714047286⟩,⟨true,712528032⟩⟩, ⟨⟨false,69347421⟩,⟨false,69570320⟩⟩,
        ⟨⟨true,6930558⟩,⟨true,6899561⟩⟩, ⟨⟨false,699139⟩,⟨false,703343⟩⟩,
        ⟨⟨true,72493⟩,⟨true,71915⟩⟩, ⟨⟨false,7477⟩,⟨false,7582⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922827910724⟩,⟨false,922983422949⟩⟩,
        ⟨⟨true,82101201776⟩,⟨true,82054007795⟩⟩, ⟨⟨false,7549562243⟩,⟨false,7558999721⟩⟩,
        ⟨⟨true,717519235⟩,⟨true,715989222⟩⟩, ⟨⟨false,69698192⟩,⟨false,69922677⟩⟩,
        ⟨⟨true,6966874⟩,⟨true,6935650⟩⟩, ⟨⟨false,702900⟩,⟨false,707127⟩⟩,
        ⟨⟨true,72893⟩,⟨true,72312⟩⟩, ⟨⟨false,7519⟩,⟨false,7626⟩⟩, ⟨⟨true,823⟩,⟨true,772⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1595765687650⟩,⟨false,1595964375016⟩⟩, [
        ⟨⟨false,1591570610570⟩,⟨false,1591772766954⟩⟩,
        ⟨⟨true,102851290330⟩,⟨true,102774273309⟩⟩, ⟨⟨false,8362467082⟩,⟨false,8375214233⟩⟩,
        ⟨⟨true,752187286⟩,⟨true,750405888⟩⟩, ⟨⟨false,71140757⟩,⟨false,71382852⟩⟩,
        ⟨⟨true,7020013⟩,⟨true,6987623⟩⟩, ⟨⟨false,703556⟩,⟨false,707895⟩⟩,
        ⟨⟨true,72752⟩,⟨true,72124⟩⟩, ⟨⟨false,7470⟩,⟨false,7623⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595765687650⟩,⟨false,1595964375016⟩⟩,
        ⟨⟨true,103228004089⟩,⟨true,103150609994⟩⟩, ⟨⟨false,8398150156⟩,⟨false,8410969689⟩⟩,
        ⟨⟨true,755703900⟩,⟨true,753911231⟩⟩, ⟨⟨false,71493750⟩,⟨false,71737471⟩⟩,
        ⟨⟨true,7056446⟩,⟨true,7023825⟩⟩, ⟨⟨false,707322⟩,⟨false,711685⟩⟩,
        ⟨⟨true,73152⟩,⟨true,72523⟩⟩, ⟨⟨false,7512⟩,⟨false,7667⟩⟩, ⟨⟨true,855⟩,⟨true,756⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035321631329⟩,⟨false,2035558972718⟩⟩, [
        ⟨⟨false,2030909154078⟩,⟨false,2031150027119⟩⟩,
        ⟨⟨true,91176727765⟩,⟨true,91078774476⟩⟩, ⟨⟨false,8796337859⟩,⟨false,8810395436⟩⟩,
        ⟨⟨true,733744635⟩,⟨true,731860662⟩⟩, ⟨⟨false,71983683⟩,⟨false,72233357⟩⟩,
        ⟨⟨true,6979724⟩,⟨true,6946765⟩⟩, ⟨⟨false,705526⟩,⟨false,709938⟩⟩,
        ⟨⟨true,72672⟩,⟨true,71996⟩⟩, ⟨⟨false,7457⟩,⟨false,7658⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035321631329⟩,⟨false,2035558972718⟩⟩,
        ⟨⟨true,91544171766⟩,⟨true,91445876843⟩⟩, ⟨⟨false,8832443553⟩,⟨false,8846575490⟩⟩,
        ⟨⟨true,737241030⟩,⟨true,735345625⟩⟩, ⟨⟨false,72337680⟩,⟨false,72588984⟩⟩,
        ⟨⟨true,7016106⟩,⟨true,6982916⟩⟩, ⟨⟨false,709294⟩,⟨false,713732⟩⟩,
        ⟨⟨true,73072⟩,⟨true,72395⟩⟩, ⟨⟨false,7499⟩,⟨false,7702⟩⟩, ⟨⟨true,871⟩,⟨true,724⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292502560578⟩,⟨false,2292798779237⟩⟩, [
        ⟨⟨false,2287127612649⟩,⟨false,2287427982914⟩⟩,
        ⟨⟨true,69425302440⟩,⟨true,69312388113⟩⟩, ⟨⟨false,10715570076⟩,⟨false,10731500103⟩⟩,
        ⟨⟨true,558239933⟩,⟨true,556116195⟩⟩, ⟨⟨false,88550683⟩,⟨false,88837368⟩⟩,
        ⟨⟨true,5372069⟩,⟨true,5333735⟩⟩, ⟨⟨false,865216⟩,⟨false,870397⟩⟩,
        ⟨⟨true,56510⟩,⟨true,55704⟩⟩, ⟨⟨false,9104⟩,⟨false,9357⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292502560578⟩,⟨false,2292798779237⟩⟩,
        ⟨⟨true,69704716284⟩,⟨true,69591492820⟩⟩, ⟨⟨false,10759991071⟩,⟨false,10775990444⟩⟩,
        ⟨⟨true,560929595⟩,⟨true,558793481⟩⟩, ⟨⟨false,88984814⟩,⟨false,89273356⟩⟩,
        ⟨⟨true,5400329⟩,⟨true,5361736⟩⟩, ⟨⟨false,869818⟩,⟨false,875031⟩⟩,
        ⟨⟨true,56822⟩,⟨true,56015⟩⟩, ⟨⟨false,9154⟩,⟨false,9410⟩⟩, ⟨⟨true,720⟩,⟨true,524⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1924026477087⟩,⟨false,1924641866471⟩⟩, [
        ⟨⟨false,1915714139701⟩,⟨false,1916326119790⟩⟩,
        ⟨⟨true,175583628404⟩,⟨true,175411168524⟩⟩,
        ⟨⟨false,16572471610⟩,⟨false,16603475176⟩⟩, ⟨⟨true,1613631586⟩,⟨true,1608866251⟩⟩,
        ⟨⟨false,159828281⟩,⟨false,160507331⟩⟩, ⟨⟨true,16278542⟩,⟨true,16185732⟩⟩,
        ⟨⟨false,1665390⟩,⟨false,1677782⟩⟩, ⟨⟨true,175262⟩,⟨true,173610⟩⟩,
        ⟨⟨false,18280⟩,⟨false,18528⟩⟩, ⟨⟨true,1993⟩,⟨true,1923⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1924026477087⟩,⟨false,1924641866471⟩⟩,
        ⟨⟨true,176391878329⟩,⟨true,176218232546⟩⟩,
        ⟨⟨false,16652656404⟩,⟨false,16683876807⟩⟩, ⟨⟨true,1621786218⟩,⟨true,1616987442⟩⟩,
        ⟨⟨false,160663992⟩,⟨false,161347816⟩⟩, ⟨⟨true,16366334⟩,⟨true,16272870⟩⟩,
        ⟨⟨false,1674574⟩,⟨false,1687054⟩⟩, ⟨⟨true,176249⟩,⟨true,174589⟩⟩,
        ⟨⟨false,18388⟩,⟨false,18633⟩⟩, ⟨⟨true,2003⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2800552076296⟩,⟨false,2801402190866⟩⟩, [
        ⟨⟨false,2791610449670⟩,⟨false,2792456161808⟩⟩,
        ⟨⟨true,205509532068⟩,⟨true,205271446195⟩⟩,
        ⟨⟨false,17828167478⟩,⟨false,17865512111⟩⟩, ⟨⟨true,1671951637⟩,⟨true,1666699427⟩⟩,
        ⟨⟨false,162630740⟩,⟨false,163345272⟩⟩, ⟨⟨true,16421377⟩,⟨true,16326020⟩⟩,
        ⟨⟨false,1672557⟩,⟨false,1685163⟩⟩, ⟨⟨true,175671⟩,⟨true,173965⟩⟩,
        ⟨⟨false,18281⟩,⟨false,18577⟩⟩, ⟨⟨true,2025⟩,⟨true,1907⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2800552076296⟩,⟨false,2801402190866⟩⟩,
        ⟨⟨true,206346906976⟩,⟨true,206107497216⟩⟩,
        ⟨⟨false,17909757220⟩,⟨false,17947330814⟩⟩, ⟨⟨true,1680177565⟩,⟨true,1674890975⟩⟩,
        ⟨⟨false,163470056⟩,⟨false,164189428⟩⟩, ⟨⟨true,16509359⟩,⟨true,16413346⟩⟩,
        ⟨⟨false,1681751⟩,⟨false,1694445⟩⟩, ⟨⟨true,176659⟩,⟨true,174945⟩⟩,
        ⟨⟨false,18389⟩,⟨false,18682⟩⟩, ⟨⟨true,2035⟩,⟨true,1920⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3155439592663⟩,⟨false,3156404353771⟩⟩, [
        ⟨⟨false,3146345710763⟩,⟨false,3147306261760⟩⟩,
        ⟨⟨true,196970614874⟩,⟨true,196709016580⟩⟩,
        ⟨⟨false,18131811872⟩,⟨false,18170220071⟩⟩, ⟨⟨true,1659371708⟩,⟨true,1654049600⟩⟩,
        ⟨⟨false,163196347⟩,⟨false,163915950⟩⟩, ⟨⟨true,16394642⟩,⟨true,16298897⟩⟩,
        ⟨⟨false,1673848⟩,⟨false,1686519⟩⟩, ⟨⟨true,175625⟩,⟨true,173870⟩⟩,
        ⟨⟨false,18266⟩,⟨false,18610⟩⟩, ⟨⟨true,2041⟩,⟨true,1875⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3155439592663⟩,⟨false,3156404353771⟩⟩,
        ⟨⟨true,197801668124⟩,⟨true,197538767652⟩⟩,
        ⟨⟨false,18213686107⟩,⟨false,18252322757⟩⟩, ⟨⟨true,1667584205⟩,⟨true,1662227632⟩⟩,
        ⟨⟨false,164036319⟩,⟨false,164760773⟩⟩, ⟨⟨true,16482591⟩,⟨true,16386189⟩⟩,
        ⟨⟨false,1683044⟩,⟨false,1695802⟩⟩, ⟨⟨true,176613⟩,⟨true,174850⟩⟩,
        ⟨⟨false,18374⟩,⟨false,18715⟩⟩, ⟨⟨true,2051⟩,⟨true,1888⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3283135294307⟩,⟨false,3284166751519⟩⟩, [
        ⟨⟨false,3273583659901⟩,⟨false,3274611338749⟩⟩,
        ⟨⟨true,186406228954⟩,⟨true,186136541860⟩⟩,
        ⟨⟨false,19044367524⟩,⟨false,19083995738⟩⟩, ⟨⟨true,1577476086⟩,⟨true,1572016955⟩⟩,
        ⟨⟨false,170806584⟩,⟨false,171543041⟩⟩, ⟨⟨true,15665409⟩,⟨true,15567284⟩⟩,
        ⟨⟨false,1745590⟩,⟨false,1758614⟩⟩, ⟨⟨true,168420⟩,⟨true,166591⟩⟩,
        ⟨⟨false,18984⟩,⟨false,19379⟩⟩, ⟨⟨true,1987⟩,⟨true,1773⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3283135294307⟩,⟨false,3284166751519⟩⟩,
        ⟨⟨true,187196205336⟩,⟨true,186925222775⟩⟩,
        ⟨⟨false,19130060393⟩,⟨false,19169916462⟩⟩, ⟨⟨true,1585322448⟩,⟨true,1579828882⟩⟩,
        ⟨⟨false,171682587⟩,⟨false,172423937⟩⟩, ⟨⟨true,15749734⟩,⟨true,15650940⟩⟩,
        ⟨⟨false,1755155⟩,⟨false,1768273⟩⟩, ⟨⟨true,169370⟩,⟨true,167530⟩⟩,
        ⟨⟨false,19096⟩,⟨false,19486⟩⟩, ⟨⟨true,1997⟩,⟨true,1786⟩⟩,
        ⟨⟨false,143⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1047972020224⟩,⟨true,1039382085632⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1047972020224⟩,⟨true,1039382085632⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z3B0
