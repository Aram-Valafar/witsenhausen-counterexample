import Discharge.CalEarly.P1Z49D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z49B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z49D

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

private def midA : Iv := ⟨⟨false,7362156340360⟩,⟨false,7363786864061⟩⟩
private def halfA : Iv := ⟨⟨false,3667196337524⟩,⟨false,3667216053145⟩⟩
private def midB : Iv := ⟨⟨false,14829201337873⟩,⟨false,14830890491031⟩⟩
private def halfB : Iv := ⟨⟨false,3799848659984⟩,⟨false,3799887573830⟩⟩
private def midDiff : Iv := ⟨⟨true,7467103626972⟩,⟨true,7467044997510⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709129449959⟩,⟨true,3709096935826⟩⟩,
    ⟨⟨false,128645646319⟩,⟨false,128645691012⟩⟩, ⟨⟨false,441996099⟩,⟨false,442088041⟩⟩,
    ⟨⟨true,20178646⟩,⟨true,20177627⟩⟩, ⟨⟨true,490002⟩,⟨true,489911⟩⟩,
    ⟨⟨false,23676⟩,⟨false,23683⟩⟩, ⟨⟨false,535⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709097373767⟩,⟨false,3709129025842⟩⟩,
    ⟨⟨false,129432830014⟩,⟨false,129433178405⟩⟩, ⟨⟨false,825184432⟩,⟨false,825264083⟩⟩,
    ⟨⟨true,15649549⟩,⟨true,15648714⟩⟩, ⟨⟨true,777784⟩,⟨true,777727⟩⟩,
    ⟨⟨false,14876⟩,⟨false,14882⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,946646129189⟩,⟨false,946803265752⟩⟩, [
        ⟨⟨false,942769528477⟩,⟨false,942930386097⟩⟩,
        ⟨⟨true,83956844311⟩,⟨true,83906542952⟩⟩, ⟨⟨false,7726566890⟩,⟨false,7736559241⟩⟩,
        ⟨⟨true,734935738⟩,⟨true,733324075⟩⟩, ⟨⟨false,71432225⟩,⟨false,71667846⟩⟩,
        ⟨⟨true,7144931⟩,⟨true,7112241⟩⟩, ⟨⟨false,721159⟩,⟨false,725575⟩⟩,
        ⟨⟨true,74831⟩,⟨true,74220⟩⟩, ⟨⟨false,7721⟩,⟨false,7830⟩⟩, ⟨⟨true,844⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,946646129189⟩,⟨false,946803265752⟩⟩,
        ⟨⟨true,84324959489⟩,⟨true,84274342824⟩⟩, ⟨⟨false,7762398155⟩,⟨false,7772459162⟩⟩,
        ⟨⟨true,738514986⟩,⟨true,736892077⟩⟩, ⟨⟨false,71794059⟩,⟨false,72031327⟩⟩,
        ⟨⟨true,7182411⟩,⟨true,7149495⟩⟩, ⟨⟨false,725039⟩,⟨false,729489⟩⟩,
        ⟨⟨true,75249⟩,⟨true,74627⟩⟩, ⟨⟨false,7767⟩,⟨false,7875⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1625627984895⟩,⟨false,1625831306146⟩⟩, [
        ⟨⟨false,1621320305013⟩,⟨false,1621526996486⟩⟩,
        ⟨⟨true,105337569339⟩,⟨true,105255370100⟩⟩, ⟨⟨false,8586863636⟩,⟨false,8600363245⟩⟩,
        ⟨⟨true,773703588⟩,⟨true,771820487⟩⟩, ⟨⟨false,73256982⟩,⟨false,73512439⟩⟩,
        ⟨⟨true,7236065⟩,⟨true,7201941⟩⟩, ⟨⟨false,725664⟩,⟨false,730216⟩⟩,
        ⟨⟨true,75094⟩,⟨true,74433⟩⟩, ⟨⟨false,7714⟩,⟨false,7871⟩⟩, ⟨⟨true,876⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1625627984895⟩,⟨false,1625831306146⟩⟩,
        ⟨⟨true,105725048919⟩,⟨true,105642460296⟩⟩, ⟨⟨false,8623609434⟩,⟨false,8637184453⟩⟩,
        ⟨⟨true,777328335⟩,⟨true,775433465⟩⟩, ⟨⟨false,73621083⟩,⟨false,73878228⟩⟩,
        ⟨⟨true,7273666⟩,⟨true,7239308⟩⟩, ⟨⟨false,729550⟩,⟨false,734137⟩⟩,
        ⟨⟨true,75512⟩,⟨true,74841⟩⟩, ⟨⟨false,7760⟩,⟨false,7916⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2061773044419⟩,⟨false,2062017050813⟩⟩, [
        ⟨⟨false,2057251065703⟩,⟨false,2057498525800⟩⟩,
        ⟨⟨true,93806481081⟩,⟨true,93702658705⟩⟩, ⟨⟨false,9014508730⟩,⟨false,9029330272⟩⟩,
        ⟨⟨true,755552717⟩,⟨true,753566999⟩⟩, ⟨⟨false,74085596⟩,⟨false,74348595⟩⟩,
        ⟨⟨true,7196498⟩,⟨true,7161810⟩⟩, ⟨⟨false,727596⟩,⟨false,732222⟩⟩,
        ⟨⟨true,75016⟩,⟨true,74306⟩⟩, ⟨⟨false,7701⟩,⟨false,7906⟩⟩, ⟨⟨true,892⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2061773044419⟩,⟨false,2062017050813⟩⟩,
        ⟨⟨true,94184837072⟩,⟨true,94080660359⟩⟩, ⟨⟨false,9051670000⟩,⟨false,9066568883⟩⟩,
        ⟨⟨true,759157606⟩,⟨true,757159963⟩⟩, ⟨⟨false,74450674⟩,⟨false,74715374⟩⟩,
        ⟨⟨true,7234053⟩,⟨true,7199125⟩⟩, ⟨⟨false,731484⟩,⟨false,736146⟩⟩,
        ⟨⟨true,75434⟩,⟨true,74714⟩⟩, ⟨⟨false,7747⟩,⟨false,7951⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2312675656827⟩,⟨false,2312978801649⟩⟩, [
        ⟨⟨false,2307216917926⟩,⟨false,2307524159161⟩⟩,
        ⟨⟨true,72612244000⟩,⟨true,72493433864⟩⟩, ⟨⟨false,10882401341⟩,⟨false,10899124879⟩⟩,
        ⟨⟨true,584920294⟩,⟨true,582694005⟩⟩, ⟨⟨false,90177934⟩,⟨false,90477678⟩⟩,
        ⟨⟨true,5636137⟩,⟨true,5596141⟩⟩, ⟨⟨false,882478⟩,⟨false,887868⟩⟩,
        ⟨⟨true,59350⟩,⟨true,58510⟩⟩, ⟨⟨false,9295⟩,⟨false,9554⟩⟩, ⟨⟨true,747⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2312675656827⟩,⟨false,2312978801649⟩⟩,
        ⟨⟨true,72905011961⟩,⟨true,72785879458⟩⟩, ⟨⟨false,10927639782⟩,⟨false,10944435914⟩⟩,
        ⟨⟨true,587742110⟩,⟨true,585503089⟩⟩, ⟨⟨false,90620740⟩,⟨false,90922398⟩⟩,
        ⟨⟨true,5665826⟩,⟨true,5625552⟩⟩, ⟨⟨false,887179⟩,⟨false,892604⟩⟩,
        ⟨⟨true,59683⟩,⟨true,58834⟩⟩, ⟨⟨false,9352⟩,⟨false,9606⟩⟩, ⟨⟨true,755⟩,⟨true,555⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1981755735068⟩,⟨false,1982408643428⟩⟩, [
        ⟨⟨false,1973177405454⟩,⟨false,1973826000309⟩⟩,
        ⟨⟨true,181037650893⟩,⟨true,180863415956⟩⟩,
        ⟨⟨false,17103915711⟩,⟨false,17135108580⟩⟩, ⟨⟨true,1666664492⟩,⟨true,1661863056⟩⟩,
        ⟨⟨false,165214849⟩,⟨false,165900740⟩⟩, ⟨⟨true,16835903⟩,⟨true,16741925⟩⟩,
        ⟨⟨false,1723573⟩,⟨false,1736153⟩⟩, ⟨⟨true,181443⟩,⟨true,179762⟩⟩,
        ⟨⟨false,18938⟩,⟨false,19191⟩⟩, ⟨⟨true,2065⟩,⟨true,1995⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1981755735068⟩,⟨false,1982408643428⟩⟩,
        ⟨⟨true,181872523426⟩,⟨true,181697011707⟩⟩,
        ⟨⟨false,17186797749⟩,⟨false,17218217558⟩⟩, ⟨⟨true,1675098885⟩,⟨true,1670262807⟩⟩,
        ⟨⟨false,166079704⟩,⟨false,166770523⟩⟩, ⟨⟨true,16926800⟩,⟨true,16832140⟩⟩,
        ⟨⟨false,1733089⟩,⟨false,1745753⟩⟩, ⟨⟨true,182469⟩,⟨true,180773⟩⟩,
        ⟨⟨false,19048⟩,⟨false,19300⟩⟩, ⟨⟨true,2076⟩,⟨true,2008⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2867892137807⟩,⟨false,2868792218290⟩⟩, [
        ⟨⟨false,2858675234687⟩,⟨false,2859569870182⟩⟩,
        ⟨⟨true,211365775860⟩,⟨true,211127109033⟩⟩,
        ⟨⟨false,18378334761⟩,⟨false,18415813068⟩⟩, ⟨⟨true,1725895858⟩,⟨true,1720609305⟩⟩,
        ⟨⟨false,168063279⟩,⟨false,168784661⟩⟩, ⟨⟨true,16981110⟩,⟨true,16884582⟩⟩,
        ⟨⟨false,1730866⟩,⟨false,1743657⟩⟩, ⟨⟨true,181860⟩,⟨true,180125⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19240⟩⟩, ⟨⟨true,2097⟩,⟨true,1979⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2867892137807⟩,⟨false,2868792218290⟩⟩,
        ⟨⟨true,212230232610⟩,⟨true,211990145340⟩⟩,
        ⟨⟨false,18462644605⟩,⟨false,18500362264⟩⟩, ⟨⟨true,1734402743⟩,⟨true,1729080592⟩⟩,
        ⟨⟨false,168931801⟩,⟨false,169658178⟩⟩, ⟨⟨true,17072203⟩,⟨true,16974985⟩⟩,
        ⟨⟨false,1740391⟩,⟨false,1753267⟩⟩, ⟨⟨true,182886⟩,⟨true,181136⟩⟩,
        ⟨⟨false,19049⟩,⟨false,19349⟩⟩, ⟨⟨true,2108⟩,⟨true,1992⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3219898432442⟩,⟨false,3220916654138⟩⟩, [
        ⟨⟨false,3210531087767⟩,⟨false,3211544031095⟩⟩,
        ⟨⟨true,202917493932⟩,⟨true,202656486316⟩⟩,
        ⟨⟨false,18678410636⟩,⟨false,18716889523⟩⟩, ⟨⟨true,1713467952⟩,⟨true,1708115536⟩⟩,
        ⟨⟨false,168622083⟩,⟨false,169348301⟩⟩, ⟨⟨true,16954690⟩,⟨true,16857786⟩⟩,
        ⟨⟨false,1732143⟩,⟨false,1744997⟩⟩, ⟨⟨true,181814⟩,⟨true,180031⟩⟩,
        ⟨⟨false,18924⟩,⟨false,19273⟩⟩, ⟨⟨true,2113⟩,⟨true,1947⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3219898432442⟩,⟨false,3220916654138⟩⟩,
        ⟨⟨true,203775706536⟩,⟨true,203513299289⟩⟩,
        ⟨⟨false,18763001597⟩,⟨false,18801719149⟩⟩, ⟨⟨true,1721961569⟩,⟨true,1716573468⟩⟩,
        ⟨⟨false,169491256⟩,⟨false,170222472⟩⟩, ⟨⟨true,17045750⟩,⟨true,16948156⟩⟩,
        ⟨⟨false,1741670⟩,⟨false,1754607⟩⟩, ⟨⟨true,182840⟩,⟨true,181042⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19382⟩⟩, ⟨⟨true,2124⟩,⟨true,1960⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3344116920920⟩,⟨false,3345201847245⟩⟩, [
        ⟨⟨false,3334304594716⟩,⟨false,3335384630709⟩⟩,
        ⟨⟨true,192643856356⟩,⟨true,192375414859⟩⟩,
        ⟨⟨false,19565570156⟩,⟨false,19605172905⟩⟩, ⟨⟨true,1633872702⟩,⟨true,1628395087⟩⟩,
        ⟨⟨false,176017273⟩,⟨false,176758812⟩⟩, ⟨⟨true,16246110⟩,⟨true,16147021⟩⟩,
        ⟨⟨false,1801857⟩,⟨false,1815037⟩⟩, ⟨⟨true,174811⟩,⟨true,172958⟩⟩,
        ⟨⟨false,19622⟩,⟨false,20021⟩⟩, ⟨⟨true,2061⟩,⟨true,1847⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3344116920920⟩,⟨false,3345201847245⟩⟩,
        ⟨⟨true,193462148841⟩,⟨true,193192312405⟩⟩,
        ⟨⟨false,19653871547⟩,⟨false,19693712445⟩⟩, ⟨⟨true,1642010587⟩,⟨true,1636497320⟩⟩,
        ⟨⟨false,176921456⟩,⟨false,177668033⟩⟩, ⟨⟨true,16333645⟩,⟨true,16233860⟩⟩,
        ⟨⟨false,1811741⟩,⟨false,1825013⟩⟩, ⟨⟨true,175803⟩,⟨true,173929⟩⟩,
        ⟨⟨false,19735⟩,⟨false,20132⟩⟩, ⟨⟨true,2072⟩,⟨true,1860⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,386547056640⟩,⟨false,395136991232⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,386547056640⟩,⟨false,395136991232⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z49B1
