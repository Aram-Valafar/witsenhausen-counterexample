import Discharge.CalEarly.P1Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z6B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z6D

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

private def midA : Iv := ⟨⟨false,7101383061034⟩,⟨false,7103014182119⟩⟩
private def halfA : Iv := ⟨⟨false,3664097545213⟩,⟨false,3664117561982⟩⟩
private def midB : Iv := ⟨⟨false,14559154883445⟩,⟨false,14560845215628⟩⟩
private def halfB : Iv := ⟨⟨false,3793674277195⟩,⟨false,3793713471531⟩⟩
private def midDiff : Iv := ⟨⟨true,7457831033510⟩,⟨true,7457771822409⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704119304837⟩,⟨true,3704088339152⟩⟩,
    ⟨⟨false,128638959462⟩,⟨false,128639006668⟩⟩, ⟨⟨false,427292020⟩,⟨false,427384174⟩⟩,
    ⟨⟨true,20339479⟩,⟨true,20338452⟩⟩, ⟨⟨true,476270⟩,⟨true,476178⟩⟩,
    ⟨⟨false,24037⟩,⟨false,24044⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704086273762⟩,⟨false,3704121384066⟩⟩,
    ⟨⟨false,129378280099⟩,⟨false,129378634937⟩⟩, ⟨⟨false,812444337⟩,⟨false,812524107⟩⟩,
    ⟨⟨true,15781822⟩,⟨true,15780978⟩⟩, ⟨⟨true,769535⟩,⟨true,769477⟩⟩,
    ⟨⟨false,15098⟩,⟨false,15105⟩⟩, ⟨⟨false,809⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923812248835⟩,⟨false,923967827086⟩⟩, [
        ⟨⟨false,920035497796⟩,⟨false,920194532169⟩⟩,
        ⟨⟨true,81859535659⟩,⟨true,81812546139⟩⟩, ⟨⟨false,7527915478⟩,⟨false,7537307519⟩⟩,
        ⟨⟨true,715516114⟩,⟨true,713993356⟩⟩, ⟨⟨false,69510238⟩,⟨false,69733694⟩⟩,
        ⟨⟨true,6948763⟩,⟨true,6917682⟩⟩, ⟨⟨false,701163⟩,⟨false,705379⟩⟩,
        ⟨⟨true,72726⟩,⟨true,72142⟩⟩, ⟨⟨false,7504⟩,⟨false,7607⟩⟩, ⟨⟨true,822⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923812248835⟩,⟨false,923967827086⟩⟩,
        ⟨⟨true,82217933905⟩,⟨true,82170638859⟩⟩, ⟨⟨false,7562781519⟩,⟨false,7572239564⟩⟩,
        ⟨⟨true,718997195⟩,⟨true,717463640⟩⟩, ⟨⟨false,69862028⟩,⟨false,70087068⟩⟩,
        ⟨⟨true,6985191⟩,⟨true,6953885⟩⟩, ⟨⟨false,704939⟩,⟨false,709180⟩⟩,
        ⟨⟨true,73123⟩,⟨true,72543⟩⟩, ⟨⟨false,7544⟩,⟨false,7652⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1597001585504⟩,⟨false,1597200444508⟩⟩, [
        ⟨⟨false,1592799084358⟩,⟨false,1593001406584⟩⟩,
        ⟨⟨true,102996739119⟩,⟨true,102919578002⟩⟩, ⟨⟨false,8377266029⟩,⟨false,8390038736⟩⟩,
        ⟨⟨true,753751001⟩,⟨true,751965554⟩⟩, ⟨⟨false,71308967⟩,⟨false,71551670⟩⟩,
        ⟨⟨true,7038532⟩,⟨true,7006054⟩⟩, ⟨⟨false,705599⟩,⟨false,709952⟩⟩,
        ⟨⟨true,72986⟩,⟨true,72353⟩⟩, ⟨⟨false,7497⟩,⟨false,7648⟩⟩, ⟨⟨true,854⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597001585504⟩,⟨false,1597200444508⟩⟩,
        ⟨⟨true,103374236486⟩,⟨true,103296697405⟩⟩, ⟨⟨false,8413033533⟩,⟨false,8425878796⟩⟩,
        ⟨⟨true,757276902⟩,⟨true,755480143⟩⟩, ⟨⟨false,71662991⟩,⟨false,71907317⟩⟩,
        ⟨⟨true,7075077⟩,⟨true,7042371⟩⟩, ⟨⟨false,709380⟩,⟨false,713756⟩⟩,
        ⟨⟨true,73383⟩,⟨true,72754⟩⟩, ⟨⟨false,7537⟩,⟨false,7693⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2036414062445⟩,⟨false,2036651658579⟩⟩, [
        ⟨⟨false,2031994607176⟩,⟨false,2032235729005⟩⟩,
        ⟨⟨true,91340040689⟩,⟨true,91241934444⟩⟩, ⟨⟨false,8810245970⟩,⟨false,8824328214⟩⟩,
        ⟨⟨true,735355660⟩,⟨true,733467799⟩⟩, ⟨⟨false,72149311⟩,⟨false,72399568⟩⟩,
        ⟨⟨true,6998386⟩,⟨true,6965339⟩⟩, ⟨⟨false,707560⟩,⟨false,711988⟩⟩,
        ⟨⟨true,72906⟩,⟨true,72225⟩⟩, ⟨⟨false,7484⟩,⟨false,7683⟩⟩, ⟨⟨true,870⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036414062445⟩,⟨false,2036651658579⟩⟩,
        ⟨⟨true,91708292041⟩,⟨true,91609843213⟩⟩, ⟨⟨false,8846434797⟩,⟨false,8860591572⟩⟩,
        ⟨⟨true,738861414⟩,⟨true,736962085⟩⟩, ⟨⟨false,72504327⟩,⟨false,72756223⟩⟩,
        ⟨⟨true,7034881⟩,⟨true,7001606⟩⟩, ⟨⟨false,711344⟩,⟨false,715794⟩⟩,
        ⟨⟨true,73303⟩,⟨true,72626⟩⟩, ⟨⟨false,7524⟩,⟨false,7728⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293329056011⟩,⟨false,2293625538508⟩⟩, [
        ⟨⟨false,2287948807055⟩,⟨false,2288249435012⟩⟩,
        ⟨⟨true,69619077069⟩,⟨true,69506020791⟩⟩, ⟨⟨false,10726134919⟩,⟨false,10742088109⟩⟩,
        ⟨⟨true,560212180⟩,⟨true,558084898⟩⟩, ⟨⟨false,88677320⟩,⟨false,88964520⟩⟩,
        ⟨⟨true,5394961⟩,⟨true,5356554⟩⟩, ⟨⟨false,866784⟩,⟨false,871982⟩⟩,
        ⟨⟨true,56797⟩,⟨true,55983⟩⟩, ⟨⟨false,9124⟩,⟨false,9376⟩⟩, ⟨⟨true,721⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293329056011⟩,⟨false,2293625538508⟩⟩,
        ⟨⟨true,69899479522⟩,⟨true,69786113095⟩⟩, ⟨⟨false,10770619472⟩,⟨false,10786642187⟩⟩,
        ⟨⟨true,562913321⟩,⟨true,560773643⟩⟩, ⟨⟨false,89112238⟩,⟨false,89401302⟩⟩,
        ⟨⟨true,5423361⟩,⟨true,5384694⟩⟩, ⟨⟨false,871404⟩,⟨false,876624⟩⟩,
        ⟨⟨true,57104⟩,⟨true,56298⟩⟩, ⟨⟨false,9174⟩,⟨false,9431⟩⟩, ⟨⟨true,725⟩,⟨true,529⟩⟩,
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
    ⟨true, ⟨⟨false,1926404386197⟩,⟨false,1927021277753⟩⟩, [
        ⟨⟨false,1918085849079⟩,⟨false,1918699286855⟩⟩,
        ⟨⟨true,175756778747⟩,⟨true,175584362492⟩⟩,
        ⟨⟨false,16584913379⟩,⟨false,16615897516⟩⟩, ⟨⟨true,1614470219⟩,⟨true,1609708425⟩⟩,
        ⟨⟨false,159876497⟩,⟨false,160554988⟩⟩, ⟨⟨true,16279799⟩,⟨true,16187074⟩⟩,
        ⟨⟨false,1665165⟩,⟨false,1677543⟩⟩, ⟨⟨true,175199⟩,⟨true,173546⟩⟩,
        ⟨⟨false,18273⟩,⟨false,18516⟩⟩, ⟨⟨true,1990⟩,⟨true,1922⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1926404386197⟩,⟨false,1927021277753⟩⟩,
        ⟨⟨true,176565450791⟩,⟨true,176391845114⟩⟩,
        ⟨⟨false,16665121982⟩,⟨false,16696323214⟩⟩, ⟨⟨true,1622625498⟩,⟨true,1617830253⟩⟩,
        ⟨⟨false,160712087⟩,⟨false,161395359⟩⟩, ⟨⟨true,16367558⟩,⟨true,16274178⟩⟩,
        ⟨⟨false,1674345⟩,⟨false,1686809⟩⟩, ⟨⟨true,176188⟩,⟨true,174526⟩⟩,
        ⟨⟨false,18377⟩,⟨false,18623⟩⟩, ⟨⟨true,2000⟩,⟨true,1933⟩⟩,
        ⟨⟨false,186⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2803329078320⟩,⟨false,2804181202020⟩⟩, [
        ⟨⟨false,2794381674069⟩,⟨false,2795229343783⟩⟩,
        ⟨⟨true,205675740803⟩,⟨true,205437799378⟩⟩,
        ⟨⟨false,17839777613⟩,⟨false,17877093918⟩⟩, ⟨⟨true,1672725897⟩,⟨true,1667478006⟩⟩,
        ⟨⟨false,162674631⟩,⟨false,163388539⟩⟩, ⟨⟨true,16422346⟩,⟨true,16327087⟩⟩,
        ⟨⟨false,1672315⟩,⟨false,1684905⟩⟩, ⟨⟨true,175608⟩,⟨true,173900⟩⟩,
        ⟨⟨false,18274⟩,⟨false,18565⟩⟩, ⟨⟨true,2022⟩,⟨true,1906⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2803329078320⟩,⟨false,2804181202020⟩⟩,
        ⟨⟨true,206513505866⟩,⟨true,206274236910⟩⟩,
        ⟨⟨false,17921388981⟩,⟨false,17958934502⟩⟩, ⟨⟨true,1680952329⟩,⟨true,1675670055⟩⟩,
        ⟨⟨false,163513819⟩,⟨false,164232572⟩⟩, ⟨⟨true,16510300⟩,⟨true,16414375⟩⟩,
        ⟨⟨false,1681506⟩,⟨false,1694180⟩⟩, ⟨⟨true,176597⟩,⟨true,174881⟩⟩,
        ⟨⟨false,18378⟩,⟨false,18672⟩⟩, ⟨⟨true,2032⟩,⟨true,1917⟩⟩,
        ⟨⟨false,170⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3158095500524⟩,⟨false,3159062414965⟩⟩, [
        ⟨⟨false,3148995686737⟩,⟨false,3149958338580⟩⟩,
        ⟨⟨true,197131073355⟩,⟨true,196869689016⟩⟩,
        ⟨⟨false,18143732808⟩,⟨false,18182109465⟩⟩, ⟨⟨true,1660127792⟩,⟨true,1654810142⟩⟩,
        ⟨⟨false,163241311⟩,⟨false,163960283⟩⟩, ⟨⟨true,16395548⟩,⟨true,16299901⟩⟩,
        ⟨⟨false,1673610⟩,⟨false,1686263⟩⟩, ⟨⟨true,175562⟩,⟨true,173805⟩⟩,
        ⟨⟨false,18259⟩,⟨false,18598⟩⟩, ⟨⟨true,2038⟩,⟨true,1874⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3158095500524⟩,⟨false,3159062414965⟩⟩,
        ⟨⟨true,197962507718⟩,⟨true,197699817520⟩⟩,
        ⟨⟨false,18225629201⟩,⟨false,18264234567⟩⟩, ⟨⟨true,1668340764⟩,⟨true,1662988645⟩⟩,
        ⟨⟨false,164081155⟩,⟨false,164804987⟩⟩, ⟨⟨true,16483471⟩,⟨true,16387156⟩⟩,
        ⟨⟨false,1682804⟩,⟨false,1695541⟩⟩, ⟨⟨true,176551⟩,⟨true,174786⟩⟩,
        ⟨⟨false,18363⟩,⟨false,18705⟩⟩, ⟨⟨true,2048⟩,⟨true,1885⟩⟩,
        ⟨⟨false,154⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3285643882235⟩,⟨false,3286677491868⟩⟩, [
        ⟨⟨false,3276086573003⟩,⟨false,3277116349502⟩⟩,
        ⟨⟨true,186575604162⟩,⟨true,186306166153⟩⟩,
        ⟨⟨false,19055779094⟩,⟨false,19095370987⟩⟩, ⟨⟨true,1578256120⟩,⟨true,1572802005⟩⟩,
        ⟨⟨false,170851242⟩,⟨false,171586997⟩⟩, ⟨⟨true,15666167⟩,⟨true,15568147⟩⟩,
        ⟨⟨false,1745381⟩,⟨false,1758390⟩⟩, ⟨⟨true,168353⟩,⟨true,166519⟩⟩,
        ⟨⟨false,18978⟩,⟨false,19367⟩⟩, ⟨⟨true,1984⟩,⟨true,1772⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3285643882235⟩,⟨false,3286677491868⟩⟩,
        ⟨⟨true,187365973813⟩,⟨true,187095236535⟩⟩,
        ⟨⟨false,19141493950⟩,⟨false,19181313966⟩⟩, ⟨⟨true,1586102884⟩,⟨true,1580614332⟩⟩,
        ⟨⟨false,171727130⟩,⟨false,172467790⟩⟩, ⟨⟨true,15750464⟩,⟨true,15651765⟩⟩,
        ⟨⟨false,1754947⟩,⟨false,1768040⟩⟩, ⟨⟨true,169305⟩,⟨true,167461⟩⟩,
        ⟨⟨false,19085⟩,⟨false,19476⟩⟩, ⟨⟨true,1994⟩,⟨true,1783⟩⟩,
        ⟨⟨false,142⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,987842478080⟩,⟨true,979252543488⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,987842478080⟩,⟨true,979252543488⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z6B1
