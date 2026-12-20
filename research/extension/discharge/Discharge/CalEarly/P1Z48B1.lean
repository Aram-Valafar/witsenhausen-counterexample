import Discharge.CalEarly.P1Z48D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z48B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z48D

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

private def midA : Iv := ⟨⟨false,7357264821294⟩,⟨false,7360525825406⟩⟩
private def halfA : Iv := ⟨⟨false,3667137216939⟩,⟨false,3667176626357⟩⟩
private def midB : Iv := ⟨⟨false,14824133981654⟩,⟨false,14827512202572⟩⟩
private def halfB : Iv := ⟨⟨false,3799731943417⟩,⟨false,3799809750813⟩⟩
private def midDiff : Iv := ⟨⟨true,7466986377167⟩,⟨true,7466869160358⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709066533957⟩,⟨true,3709001636793⟩⟩,
    ⟨⟨false,128645512610⟩,⟨false,128645601806⟩⟩, ⟨⟨false,441720994⟩,⟨false,441904854⟩⟩,
    ⟨⟨true,20181684⟩,⟨true,20179652⟩⟩, ⟨⟨true,489833⟩,⟨true,489656⟩⟩,
    ⟨⟨false,23681⟩,⟨false,23690⟩⟩, ⟨⟨false,535⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709002464569⟩,⟨false,3709065761485⟩⟩,
    ⟨⟨false,129431785495⟩,⟨false,129432481803⟩⟩, ⟨⟨false,824945883⟩,⟨false,825105171⟩⟩,
    ⟨⟨true,15652001⟩,⟨true,15650338⟩⟩, ⟨⟨true,777681⟩,⟨true,777573⟩⟩,
    ⟨⟨false,14879⟩,⟨false,14886⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,946211345177⟩,⟨false,946514503091⟩⟩, [
        ⟨⟨false,942334200850⟩,⟨false,942642917345⟩⟩,
        ⟨⟨true,83957777710⟩,⟨true,83866055068⟩⟩, ⟨⟨false,7722692191⟩,⟨false,7738930038⟩⟩,
        ⟨⟨true,735366337⟩,⟨true,732943877⟩⟩, ⟨⟨false,71394113⟩,⟨false,71729056⟩⟩,
        ⟨⟨true,7152894⟩,⟨true,7108354⟩⟩, ⟨⟨false,720753⟩,⟨false,726569⟩⟩,
        ⟨⟨true,74955⟩,⟨true,74177⟩⟩, ⟨⟨false,7714⟩,⟨false,7847⟩⟩, ⟨⟨true,847⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩], [
        ⟨⟨false,946211345177⟩,⟨false,946514503091⟩⟩,
        ⟨⟨true,84325879609⟩,⟨true,84233893594⟩⟩, ⟨⟨false,7758526131⟩,⟨false,7774838854⟩⟩,
        ⟨⟨true,738947445⟩,⟨true,736512057⟩⟩, ⟨⟨false,71755953⟩,⟨false,72092825⟩⟩,
        ⟨⟨true,7190417⟩,⟨true,7145602⟩⟩, ⟨⟨false,724639⟩,⟨false,730486⟩⟩,
        ⟨⟨true,75368⟩,⟨true,74584⟩⟩, ⟨⟨false,7762⟩,⟨false,7888⟩⟩, ⟨⟨true,854⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1625083751387⟩,⟨false,1625469661523⟩⟩, [
        ⟨⟨false,1620775005469⟩,⟨false,1621166727095⟩⟩,
        ⟨⟨true,105355190800⟩,⟨true,105210036451⟩⟩, ⟨⟨false,8582764701⟩,⟨false,8603839846⟩⟩,
        ⟨⟨true,774202957⟩,⟨true,771429266⟩⟩, ⟨⟨false,73218308⟩,⟨false,73577832⟩⟩,
        ⟨⟨true,7244280⟩,⟨true,7198024⟩⟩, ⟨⟨false,725257⟩,⟨false,731225⟩⟩,
        ⟨⟨true,75219⟩,⟨true,74390⟩⟩, ⟨⟨false,7707⟩,⟨false,7888⟩⟩, ⟨⟨true,879⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1625083751387⟩,⟨false,1625469661523⟩⟩,
        ⟨⟨true,105742665942⟩,⟨true,105597185298⟩⟩, ⟨⟨false,8619514034⟩,⟨false,8640670893⟩⟩,
        ⟨⟨true,777829633⟩,⟨true,775042459⟩⟩, ⟨⟨false,73582416⟩,⟨false,73943913⟩⟩,
        ⟨⟨true,7281922⟩,⟨true,7235386⟩⟩, ⟨⟨false,729149⟩,⟨false,735149⟩⟩,
        ⟨⟨true,75632⟩,⟨true,74798⟩⟩, ⟨⟨false,7755⟩,⟨false,7929⟩⟩, ⟨⟨true,886⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2061269514160⟩,⟨false,2061716432643⟩⟩, [
        ⟨⟨false,2056746431472⟩,⟨false,2057199569504⟩⟩,
        ⟨⟨true,93835236130⟩,⟨true,93654817747⟩⟩, ⟨⟨false,9009804211⟩,⟨false,9032915594⟩⟩,
        ⟨⟨true,756086442⟩,⟨true,753170696⟩⟩, ⟨⟨false,74044946⟩,⟨false,74414237⟩⟩,
        ⟨⟨true,7204829⟩,⟨true,7157881⟩⟩, ⟨⟨false,727182⟩,⟨false,733231⟩⟩,
        ⟨⟨true,75141⟩,⟨true,74263⟩⟩, ⟨⟨false,7694⟩,⟨false,7923⟩⟩, ⟨⟨true,895⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2061269514160⟩,⟨false,2061716432643⟩⟩,
        ⟨⟨true,94213592220⟩,⟨true,94032888192⟩⟩, ⟨⟨false,9046968567⟩,⟨false,9070163623⟩⟩,
        ⟨⟨true,759693293⟩,⟨true,756763891⟩⟩, ⟨⟨false,74410032⟩,⟨false,74781306⟩⟩,
        ⟨⟨true,7242423⟩,⟨true,7195192⟩⟩, ⟨⟨false,731076⟩,⟨false,737158⟩⟩,
        ⟨⟨true,75554⟩,⟨true,74671⟩⟩, ⟨⟨false,7742⟩,⟨false,7964⟩⟩, ⟨⟨true,902⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2312246503510⟩,⟨false,2312789757270⟩⟩, [
        ⟨⟨false,2306786355726⟩,⟨false,2307336948398⟩⟩,
        ⟨⟨true,72641779396⟩,⟨true,72435666027⟩⟩, ⟨⟨false,10877053229⟩,⟨false,10903622256⟩⟩,
        ⟨⟨true,585561830⟩,⟨true,582211237⟩⟩, ⟨⟨false,90122739⟩,⟨false,90551740⟩⟩,
        ⟨⟨true,5646289⟩,⟨true,5591371⟩⟩, ⟨⟨false,881848⟩,⟨false,888962⟩⟩,
        ⟨⟨true,59500⟩,⟨true,58457⟩⟩, ⟨⟨false,9287⟩,⟨false,9572⟩⟩, ⟨⟨true,751⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2312246503510⟩,⟨false,2312789757270⟩⟩,
        ⟨⟨true,72934546153⟩,⟨true,72728192591⟩⟩, ⟨⟨false,10922292524⟩,⟨false,10948941848⟩⟩,
        ⟨⟨true,588386046⟩,⟨true,585020606⟩⟩, ⟨⟨false,90565489⟩,⟨false,90996751⟩⟩,
        ⟨⟨true,5676019⟩,⟨true,5620781⟩⟩, ⟨⟨false,886550⟩,⟨false,893703⟩⟩,
        ⟨⟨true,59828⟩,⟨true,58782⟩⟩, ⟨⟨false,9344⟩,⟨false,9621⟩⟩, ⟨⟨true,757⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1980696908634⟩,⟨false,1981707344296⟩⟩, [
        ⟨⟨false,1972123515080⟩,⟨false,1973133257457⟩⟩,
        ⟨⟨true,180971235467⟩,⟨true,180705564756⟩⟩,
        ⟨⟨false,17083560822⟩,⟨false,17128575236⟩⟩, ⟨⟨true,1666007519⟩,⟨true,1659385870⟩⟩,
        ⟨⟨false,164920982⟩,⟨false,165833445⟩⟩, ⟨⟨true,16828903⟩,⟨true,16707472⟩⟩,
        ⟨⟨false,1719554⟩,⟨false,1735412⟩⟩, ⟨⟨true,181363⟩,⟨true,179294⟩⟩,
        ⟨⟨false,18884⟩,⟨false,19182⟩⟩, ⟨⟨true,2064⟩,⟨true,1989⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1980696908634⟩,⟨false,1981707344296⟩⟩,
        ⟨⟨true,181805278481⟩,⟨true,181538416998⟩⟩,
        ⟨⟨false,17166343978⟩,⟨false,17211601801⟩⟩, ⟨⟨true,1674433560⟩,⟨true,1667773159⟩⟩,
        ⟨⟨false,165784309⟩,⟨false,166702365⟩⟩, ⟨⟨true,16919708⟩,⟨true,16797503⟩⟩,
        ⟨⟨false,1729046⟩,⟨false,1745009⟩⟩, ⟨⟨true,182386⟩,⟨true,180303⟩⟩,
        ⟨⟨false,18991⟩,⟨false,19290⟩⟩, ⟨⟨true,2075⟩,⟨true,2001⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2866658744277⟩,⟨false,2867974770124⟩⟩, [
        ⟨⟨false,2857446957179⟩,⟨false,2858761978637⟩⟩,
        ⟨⟨true,211294218641⟩,⟨true,210936007510⟩⟩,
        ⟨⟨false,18355867602⟩,⟨false,18409033869⟩⟩, ⟨⟨true,1725226560⟩,⟨true,1718003488⟩⟩,
        ⟨⟨false,167761682⟩,⟨false,168716727⟩⟩, ⟨⟨true,16974077⟩,⟨true,16849667⟩⟩,
        ⟨⟨false,1726819⟩,⟨false,1742915⟩⟩, ⟨⟨true,181779⟩,⟨true,179655⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19231⟩⟩, ⟨⟨true,2096⟩,⟨true,1973⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2866658744277⟩,⟨false,2867974770124⟩⟩,
        ⟨⟨true,212157802635⟩,⟨true,211798272924⟩⟩,
        ⟨⟨false,18440076403⟩,⟨false,18493498615⟩⟩, ⟨⟨true,1733724991⟩,⟨true,1726462168⟩⟩,
        ⟨⟨false,168628665⟩,⟨false,169589379⟩⟩, ⟨⟨true,17065079⟩,⟨true,16939888⟩⟩,
        ⟨⟨false,1736323⟩,⟨false,1752521⟩⟩, ⟨⟨true,182803⟩,⟨true,180665⟩⟩,
        ⟨⟨false,18992⟩,⟨false,19339⟩⟩, ⟨⟨true,2107⟩,⟨true,1985⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3218699446792⟩,⟨false,3220150771498⟩⟩, [
        ⟨⟨false,3209336949328⟩,⟨false,3210787669239⟩⟩,
        ⟨⟨true,202844761513⟩,⟨true,202453418744⟩⟩,
        ⟨⟨false,18655989891⟩,⟨false,18710672890⟩⟩, ⟨⟨true,1712796683⟩,⟨true,1705480350⟩⟩,
        ⟨⟨false,168320575⟩,⟨false,169281964⟩⟩, ⟨⟨true,16947652⟩,⟨true,16822783⟩⟩,
        ⟨⟨false,1728096⟩,⟨false,1744260⟩⟩, ⟨⟨true,181733⟩,⟨true,179561⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19264⟩⟩, ⟨⟨true,2112⟩,⟨true,1941⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3218699446792⟩,⟨false,3220150771498⟩⟩,
        ⟨⟨true,203702091617⟩,⟨true,203309454908⟩⟩,
        ⟨⟨false,18740480221⟩,⟨false,18795418498⟩⟩, ⟨⟨true,1721281827⟩,⟨true,1713925648⟩⟩,
        ⟨⟨false,169188208⟩,⟨false,170155274⟩⟩, ⟨⟨true,17038623⟩,⟨true,16912972⟩⟩,
        ⟨⟨false,1737602⟩,⟨false,1753868⟩⟩, ⟨⟨true,182757⟩,⟨true,180571⟩⟩,
        ⟨⟨false,18977⟩,⟨false,19372⟩⟩, ⟨⟨true,2123⟩,⟨true,1953⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3342959115406⟩,⟨false,3344497748519⟩⟩, [
        ⟨⟨false,3333151185820⟩,⟨false,3334689821448⟩⟩,
        ⟨⟨true,192567693151⟩,⟨true,192163517812⟩⟩,
        ⟨⟨false,19543449649⟩,⟨false,19600016196⟩⟩, ⟨⟨true,1633174228⟩,⟨true,1625640092⟩⟩,
        ⟨⟨false,175718307⟩,⟨false,176705751⟩⟩, ⟨⟨true,16238827⟩,⟨true,16110553⟩⟩,
        ⟨⟨false,1797834⟩,⟨false,1814464⟩⟩, ⟨⟨true,174730⟩,⟨true,172468⟩⟩,
        ⟨⟨false,19568⟩,⟨false,20013⟩⟩, ⟨⟨true,2060⟩,⟨true,1841⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3342959115406⟩,⟨false,3344497748519⟩⟩,
        ⟨⟨true,193385063540⟩,⟨true,192979604463⟩⟩,
        ⟨⟨false,19631654016⟩,⟨false,19688476041⟩⟩, ⟨⟨true,1641303299⟩,⟨true,1633729177⟩⟩,
        ⟨⟨false,176620983⟩,⟨false,177614169⟩⟩, ⟨⟨true,16326274⟩,⟨true,16197200⟩⟩,
        ⟨⟨false,1807701⟩,⟨false,1824438⟩⟩, ⟨⟨true,175717⟩,⟨true,173441⟩⟩,
        ⟨⟨false,19678⟩,⟨false,20125⟩⟩, ⟨⟨true,2071⟩,⟨true,1852⟩⟩,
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
        (hz : (⟨⟨false,360777252864⟩,⟨false,377957122048⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,360777252864⟩,⟨false,377957122048⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z48B1
