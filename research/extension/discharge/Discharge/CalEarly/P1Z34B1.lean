import Discharge.CalEarly.P1Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z34B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z34D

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

private def midA : Iv := ⟨⟨false,7265970540142⟩,⟨false,7269231024850⟩⟩
private def halfA : Iv := ⟨⟨false,3666040726559⟩,⟨false,3666079874170⟩⟩
private def midB : Iv := ⟨⟨false,14729571089964⟩,⟨false,14732948286223⟩⟩
private def halfB : Iv := ⟨⟨false,3797559823258⟩,⟨false,3797637387208⟩⟩
private def midDiff : Iv := ⟨⟨true,7463717261377⟩,⟨true,7463600549821⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707300531328⟩,⟨true,3707237760567⟩⟩,
    ⟨⟨false,128643075860⟩,⟨false,128643162901⟩⟩, ⟨⟨false,436583193⟩,⟨false,436766868⟩⟩,
    ⟨⟨true,20238242⟩,⟨true,20236216⟩⟩, ⟨⟨true,485061⟩,⟨true,484884⟩⟩,
    ⟨⟨false,23809⟩,⟨false,23817⟩⟩, ⟨⟨false,530⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707237291785⟩,⟨false,3707301055430⟩⟩,
    ⟨⟨false,129412439685⟩,⟨false,129413130404⟩⟩, ⟨⟨false,820491642⟩,⟨false,820650828⟩⟩,
    ⟨⟨true,15697894⟩,⟨true,15696241⟩⟩, ⟨⟨true,774797⟩,⟨true,774689⟩⟩,
    ⟨⟨false,14956⟩,⟨false,14963⟩⟩, ⟨⟨false,815⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,938150249494⟩,⟨false,938451380687⟩⟩, [
        ⟨⟨false,934308467404⟩,⟨false,934614928029⟩⟩,
        ⟨⟨true,83215967907⟩,⟨true,83127161240⟩⟩, ⟨⟨false,7652623570⟩,⟨false,7668349521⟩⟩,
        ⟨⟨true,728478012⟩,⟨true,726128016⟩⟩, ⟨⟨false,70716672⟩,⟨false,71042131⟩⟩,
        ⟨⟨true,7083144⟩,⟨true,7039800⟩⟩, ⟨⟨false,713714⟩,⟨false,719378⟩⟩,
        ⟨⟨true,74204⟩,⟨true,73444⟩⟩, ⟨⟨false,7639⟩,⟨false,7765⟩⟩, ⟨⟨true,836⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,938150249494⟩,⟨false,938451380687⟩⟩,
        ⟨⟨true,83580636296⟩,⟨true,83491563896⟩⟩, ⟨⟨false,7688116036⟩,⟨false,7703915849⟩⟩,
        ⟨⟨true,732024344⟩,⟨true,729661637⟩⟩, ⟨⟨false,71074962⟩,⟨false,71402314⟩⟩,
        ⟨⟨true,7120291⟩,⟨true,7076680⟩⟩, ⟨⟨false,717555⟩,⟨false,723262⟩⟩,
        ⟨⟨true,74615⟩,⟨true,73849⟩⟩, ⟨⟨false,7683⟩,⟨false,7808⟩⟩, ⟨⟨true,842⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1614986497514⟩,⟨false,1615369055473⟩⟩, [
        ⟨⟨false,1610715002857⟩,⟨false,1611103248398⟩⟩,
        ⟨⟨true,104527104409⟩,⟨true,104386519835⟩⟩, ⟨⟨false,8508870916⟩,⟨false,8529322562⟩⟩,
        ⟨⟨true,767124538⟩,⟨true,764430490⟩⟩, ⟨⟨false,72531798⟩,⟨false,72881387⟩⟩,
        ⟨⟨true,7174039⟩,⟨true,7129006⟩⟩, ⟨⟨false,718195⟩,⟨false,724008⟩⟩,
        ⟨⟨true,74466⟩,⟨true,73657⟩⟩, ⟨⟨false,7632⟩,⟨false,7806⟩⟩, ⟨⟨true,868⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1614986497514⟩,⟨false,1615369055473⟩⟩,
        ⟨⟨true,104911052792⟩,⟨true,104770139442⟩⟩, ⟨⟨false,8545274158⟩,⟨false,8565806436⟩⟩,
        ⟨⟨true,770716200⟩,⟨true,768008891⟩⟩, ⟨⟨false,72892348⟩,⟨false,73243867⟩⟩,
        ⟨⟨true,7211305⟩,⟨true,7166003⟩⟩, ⟨⟨false,722042⟩,⟨false,727898⟩⟩,
        ⟨⟨true,74878⟩,⟨true,74062⟩⟩, ⟨⟨false,7676⟩,⟨false,7849⟩⟩, ⟨⟨true,874⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2052313388104⟩,⟨false,2052756309650⟩⟩, [
        ⟨⟨false,2047826637630⟩,⟨false,2048275632049⟩⟩,
        ⟨⟨true,92962987067⟩,⟨true,92787969699⟩⟩, ⟨⟨false,8937787793⟩,⟨false,8960240618⟩⟩,
        ⟨⟨true,748921878⟩,⟨true,746087542⟩⟩, ⟨⟨false,73362578⟩,⟨false,73721839⟩⟩,
        ⟨⟨true,7134386⟩,⟨true,7088660⟩⟩, ⟨⟨false,720131⟩,⟨false,726026⟩⟩,
        ⟨⟨true,74388⟩,⟨true,73530⟩⟩, ⟨⟨false,7619⟩,⟨false,7841⟩⟩, ⟨⟨true,884⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2052313388104⟩,⟨false,2052756309650⟩⟩,
        ⟨⟨true,93337773830⟩,⟨true,93162468163⟩⟩, ⟨⟨false,8974608097⟩,⟨false,8997143534⟩⟩,
        ⟨⟨true,752493618⟩,⟨true,749645843⟩⟩, ⟨⟨false,73724109⟩,⟨false,74085315⟩⟩,
        ⟨⟨true,7171604⟩,⟨true,7125606⟩⟩, ⟨⟨false,723980⟩,⟨false,729918⟩⟩,
        ⟨⟨true,74800⟩,⟨true,73934⟩⟩, ⟨⟨false,7663⟩,⟨false,7884⟩⟩, ⟨⟨true,890⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2305380915059⟩,⟨false,2305920344767⟩⟩, [
        ⟨⟨false,2299948761263⟩,⟨false,2300495348760⟩⟩,
        ⟨⟨true,71586297376⟩,⟨true,71385877518⟩⟩, ⟨⟨false,10821739504⟩,⟨false,10847590549⟩⟩,
        ⟨⟨true,576826934⟩,⟨true,573564618⟩⟩, ⟨⟨false,89592075⟩,⟨false,90010326⟩⟩,
        ⟨⟨true,5560848⟩,⟨true,5507223⟩⟩, ⟨⟨false,876309⟩,⟨false,883259⟩⟩,
        ⟨⟨true,58595⟩,⟨true,57571⟩⟩, ⟨⟨false,9228⟩,⟨false,9503⟩⟩, ⟨⟨true,738⟩,⟨true,542⟩⟩,
        ⟨⟨false,27⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2305380915059⟩,⟨false,2305920344767⟩⟩,
        ⟨⟨true,71874710011⟩,⟨true,71674046244⟩⟩, ⟨⟨false,10866710644⟩,⟨false,10892640846⟩⟩,
        ⟨⟨true,579608539⟩,⟨true,576331594⟩⟩, ⟨⟨false,90032024⟩,⟨false,90452501⟩⟩,
        ⟨⟨true,5590122⟩,⟨true,5536195⟩⟩, ⟨⟨false,880973⟩,⟨false,887975⟩⟩,
        ⟨⟨true,58920⟩,⟨true,57890⟩⟩, ⟨⟨false,9280⟩,⟨false,9556⟩⟩, ⟨⟨true,744⟩,⟨true,546⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1961116978406⟩,⟨false,1962110012543⟩⟩, [
        ⟨⟨false,1952635616590⟩,⟨false,1953628109693⟩⟩,
        ⟨⟨true,179101297579⟩,⟨true,178838628069⟩⟩,
        ⟨⟨false,16900054606⟩,⟨false,16944597395⟩⟩, ⟨⟨true,1647501375⟩,⟨true,1640948928⟩⟩,
        ⟨⟨false,163034210⟩,⟨false,163936958⟩⟩, ⟨⟨true,16631514⟩,⟨true,16511402⟩⟩,
        ⟨⟨false,1698922⟩,⟨false,1714600⟩⟩, ⟨⟨true,179145⟩,⟨true,177101⟩⟩,
        ⟨⟨false,18648⟩,⟨false,18939⟩⟩, ⟨⟨true,2039⟩,⟨true,1966⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1961116978406⟩,⟨false,1962110012543⟩⟩,
        ⟨⟨true,179926067722⟩,⟨true,179662232372⟩⟩,
        ⟨⟨false,16981891223⟩,⟨false,17026673680⟩⟩, ⟨⟨true,1655828509⟩,⟨true,1649237845⟩⟩,
        ⟨⟨false,163887181⟩,⟨false,164795448⟩⟩, ⟨⟨true,16721203⟩,⟨true,16600334⟩⟩,
        ⟨⟨false,1708293⟩,⟨false,1724076⟩⟩, ⟨⟨true,180153⟩,⟨true,178097⟩⟩,
        ⟨⟨false,18752⟩,⟨false,19049⟩⟩, ⟨⟨true,2050⟩,⟨true,1975⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2843836222037⟩,⟨false,2845130197346⟩⟩, [
        ⟨⟨false,2834719895424⟩,⟨false,2836013040782⟩⟩,
        ⟨⟨true,209279909025⟩,⟨true,208925028155⟩⟩,
        ⟨⟨false,18165503056⟩,⟨false,18218163870⟩⟩, ⟨⟨true,1706375330⟩,⟨true,1699224356⟩⟩,
        ⟨⟨false,165857307⟩,⟨false,166802408⟩⟩, ⟨⟨true,16775745⟩,⟨true,16652674⟩⟩,
        ⟨⟨false,1706138⟩,⟨false,1722051⟩⟩, ⟨⟨true,179559⟩,⟨true,177459⟩⟩,
        ⟨⟨false,18649⟩,⟨false,18988⟩⟩, ⟨⟨true,2071⟩,⟨true,1950⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2843836222037⟩,⟨false,2845130197346⟩⟩,
        ⟨⟨true,210134047485⟩,⟨true,209777874422⟩⟩,
        ⟨⟨false,18248756507⟩,⟨false,18301669422⟩⟩, ⟨⟨true,1714774384⟩,⟨true,1707584198⟩⟩,
        ⟨⟨false,166713910⟩,⟨false,167664603⟩⟩, ⟨⟨true,16865626⟩,⟨true,16741795⟩⟩,
        ⟨⟨false,1715518⟩,⟨false,1731539⟩⟩, ⟨⟨true,180568⟩,⟨true,178455⟩⟩,
        ⟨⟨false,18753⟩,⟨false,19098⟩⟩, ⟨⟨true,2082⟩,⟨true,1959⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3196841349899⟩,⟨false,3198269469562⟩⟩, [
        ⟨⟨false,3187573629267⟩,⟨false,3189001322363⟩⟩,
        ⟨⟨true,200796726454⟩,⟨true,200408540425⟩⟩,
        ⟨⟨false,18466982625⟩,⟨false,18521171256⟩⟩, ⟨⟨true,1693885892⟩,⟨true,1686640809⟩⟩,
        ⟨⟨false,166418955⟩,⟨false,167370458⟩⟩, ⟨⟨true,16749189⟩,⟨true,16625653⟩⟩,
        ⟨⟨false,1707421⟩,⟨false,1723402⟩⟩, ⟨⟨true,179513⟩,⟨true,177365⟩⟩,
        ⟨⟨false,18634⟩,⟨false,19021⟩⟩, ⟨⟨true,2087⟩,⟨true,1918⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3196841349899⟩,⟨false,3198269469562⟩⟩,
        ⟨⟨true,201644580907⟩,⟨true,201255127540⟩⟩,
        ⟨⟨false,18550518998⟩,⟨false,18604959060⟩⟩, ⟨⟨true,1702271593⟩,⟨true,1694987201⟩⟩,
        ⟨⟨false,167276214⟩,⟨false,168233313⟩⟩, ⟨⟨true,16839036⟩,⟨true,16714742⟩⟩,
        ⟨⟨false,1716804⟩,⟨false,1732892⟩⟩, ⟨⟨true,180522⟩,⟨true,178361⟩⟩,
        ⟨⟨false,18738⟩,⟨false,19131⟩⟩, ⟨⟨true,2098⟩,⟨true,1927⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3322258669096⟩,⟨false,3323774239663⟩⟩, [
        ⟨⟨false,3312541170801⟩,⟨false,3314056931605⟩⟩,
        ⟨⟨true,190421684866⟩,⟨true,190020491333⟩⟩,
        ⟨⟨false,19363093115⟩,⟨false,19419189543⟩⟩, ⟨⟨true,1613472193⟩,⟨true,1606006393⟩⟩,
        ⟨⟨false,173891327⟩,⟨false,174869267⟩⟩, ⟨⟨true,16033134⟩,⟨true,15906143⟩⟩,
        ⟨⟨false,1777873⟩,⟨false,1794329⟩⟩, ⟨⟨true,172436⟩,⟨true,170200⟩⟩,
        ⟨⟨false,19338⟩,⟨false,19778⟩⟩, ⟨⟨true,2034⟩,⟨true,1817⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3322258669096⟩,⟨false,3323774239663⟩⟩,
        ⟨⟨true,191229182143⟩,⟨true,190826731878⟩⟩,
        ⟨⟨false,19450381047⟩,⟨false,19506729077⟩⟩, ⟨⟨true,1621498185⟩,⟨true,1613992933⟩⟩,
        ⟨⟨false,174783988⟩,⟨false,175767590⟩⟩, ⟨⟨true,16119421⟩,⟨true,15991654⟩⟩,
        ⟨⟨false,1787620⟩,⟨false,1804188⟩⟩, ⟨⟨true,173409⟩,⟨true,171156⟩⟩,
        ⟨⟨false,19448⟩,⟨false,19892⟩⟩, ⟨⟨true,2045⟩,⟨true,1825⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,120259084288⟩,⟨true,103079215104⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,120259084288⟩,⟨true,103079215104⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z34B1
