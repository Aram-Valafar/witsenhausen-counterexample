import Discharge.CalEarly.P1Z91D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z91B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z91D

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

private def midA : Iv := ⟨⟨false,7485285217009⟩,⟨false,7486100804616⟩⟩
private def halfA : Iv := ⟨⟨false,3668697129857⟩,⟨false,3668707151888⟩⟩
private def midB : Iv := ⟨⟨false,14956780351114⟩,⟨false,14957625570656⟩⟩
private def halfB : Iv := ⟨⟨false,3802798004245⟩,⟨false,3802817614158⟩⟩
private def midDiff : Iv := ⟨⟨true,7471524766044⟩,⟨true,7471495134103⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711514883718⟩,⟨true,3711497742483⟩⟩,
    ⟨⟨false,128649119533⟩,⟨false,128649143257⟩⟩, ⟨⟨false,448907233⟩,⟨false,448953324⟩⟩,
    ⟨⟨true,20101922⟩,⟨true,20101407⟩⟩, ⟨⟨true,496336⟩,⟨true,496287⟩⟩,
    ⟨⟨false,23506⟩,⟨false,23512⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711498323151⟩,⟨false,3711514306502⟩⟩,
    ⟨⟨false,129459394023⟩,⟨false,129459571740⟩⟩, ⟨⟨false,831181275⟩,⟨false,831221170⟩⟩,
    ⟨⟨true,15588413⟩,⟨true,15587987⟩⟩, ⟨⟨true,781642⟩,⟨true,781611⟩⟩,
    ⟨⟨false,14774⟩,⟨false,14780⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957647770303⟩,⟨false,957731833805⟩⟩, [
        ⟨⟨false,953724297223⟩,⟨false,953811152315⟩⟩,
        ⟨⟨true,84947429871⟩,⟨true,84916410960⟩⟩, ⟨⟨false,7822442529⟩,⟨false,7829577287⟩⟩,
        ⟨⟨true,743906025⟩,⟨true,742660034⟩⟩, ⟨⟨false,72361038⟩,⟨false,72552471⟩⟩,
        ⟨⟨true,7233803⟩,⟨true,7206319⟩⟩, ⟨⟨false,730829⟩,⟨false,734642⟩⟩,
        ⟨⟨true,75770⟩,⟨true,75229⟩⟩, ⟨⟨false,7829⟩,⟨false,7927⟩⟩, ⟨⟨true,857⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957647770303⟩,⟨false,957731833805⟩⟩,
        ⟨⟨true,85320148569⟩,⟨true,85288783430⟩⟩, ⟨⟨false,7858729254⟩,⟨false,7865930822⟩⟩,
        ⟨⟨true,747530816⟩,⟨true,746274218⟩⟩, ⟨⟨false,72727621⟩,⟨false,72920596⟩⟩,
        ⟨⟨true,7271762⟩,⟨true,7244067⟩⟩, ⟨⟨false,734765⟩,⟨false,738608⟩⟩,
        ⟨⟨true,76186⟩,⟨true,75642⟩⟩, ⟨⟨false,7873⟩,⟨false,7973⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639391728255⟩,⟨false,1639505143871⟩⟩, [
        ⟨⟨false,1635034885404⟩,⟨false,1635150387738⟩⟩,
        ⟨⟨true,106433712226⟩,⟨true,106380733070⟩⟩, ⟨⟨false,8687973951⟩,⟨false,8698011324⟩⟩,
        ⟨⟨true,782889098⟩,⟨true,781407409⟩⟩, ⟨⟨false,74198269⟩,⟨false,74407448⟩⟩,
        ⟨⟨true,7325452⟩,⟨true,7296650⟩⟩, ⟨⟨false,735369⟩,⟨false,739309⟩⟩,
        ⟨⟨true,76034⟩,⟨true,75444⟩⟩, ⟨⟨false,7822⟩,⟨false,7968⟩⟩, ⟨⟨true,889⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639391728255⟩,⟨false,1639505143871⟩⟩,
        ⟨⟨true,106825914968⟩,⟨true,106772509472⟩⟩, ⟨⟨false,8725180915⟩,⟨false,8735291874⟩⟩,
        ⟨⟨true,786559671⟩,⟨true,785066858⟩⟩, ⟨⟨false,74567134⟩,⟨false,74777895⟩⟩,
        ⟨⟨true,7363529⟩,⟨true,7334519⟩⟩, ⟨⟨false,739311⟩,⟨false,743281⟩⟩,
        ⟨⟨true,76451⟩,⟨true,75857⟩⟩, ⟨⟨false,7866⟩,⟨false,8014⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074012918951⟩,⟨false,2074157835358⟩⟩, [
        ⟨⟨false,2069443012913⟩,⟨false,2069589948570⟩⟩,
        ⟨⟨true,94954757688⟩,⟨true,94886599784⟩⟩, ⟨⟨false,9113473786⟩,⟨false,9124485326⟩⟩,
        ⟨⟨true,764833144⟩,⟨true,763268251⟩⟩, ⟨⟨false,75022492⟩,⟨false,75238106⟩⟩,
        ⟨⟨true,7286096⟩,⟨true,7256790⟩⟩, ⟨⟨false,737292⟩,⟨false,741300⟩⟩,
        ⟨⟨true,75956⟩,⟨true,75318⟩⟩, ⟨⟨false,7809⟩,⟨false,8003⟩⟩, ⟨⟨true,905⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074012918951⟩,⟨false,2074157835358⟩⟩,
        ⟨⟨true,95337890640⟩,⟨true,95269338519⟩⟩, ⟨⟨false,9151093767⟩,⟨false,9162180789⟩⟩,
        ⟨⟨true,768483975⟩,⟨true,766907811⟩⟩, ⟨⟨false,75392330⟩,⟨false,75609535⟩⟩,
        ⟨⟨true,7324122⟩,⟨true,7294612⟩⟩, ⟨⟨false,741236⟩,⟨false,745276⟩⟩,
        ⟨⟨true,76373⟩,⟨true,75731⟩⟩, ⟨⟨false,7853⟩,⟨false,8049⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322140381590⟩,⟨false,2322326192661⟩⟩, [
        ⟨⟨false,2316644793355⟩,⟨false,2316833042791⟩⟩,
        ⟨⟨true,73999836841⟩,⟨true,73921944658⟩⟩, ⟨⟨false,10959858712⟩,⟨false,10972021046⟩⟩,
        ⟨⟨true,596197471⟩,⟨true,594487001⟩⟩, ⟨⟨false,90924140⟩,⟨false,91165118⟩⟩,
        ⟨⟨true,5744387⟩,⟨true,5711106⟩⟩, ⟨⟨false,890313⟩,⟨false,894931⟩⟩,
        ⟨⟨true,60481⟩,⟨true,59729⟩⟩, ⟨⟨false,9382⟩,⟨false,9630⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322140381590⟩,⟨false,2322326192661⟩⟩,
        ⟨⟨true,74298409696⟩,⟨true,74220148467⟩⟩, ⟨⟨false,11005457708⟩,⟨false,11017690219⟩⟩,
        ⟨⟨true,599074819⟩,⟨true,597352456⟩⟩, ⟨⟨false,91370748⟩,⟨false,91613504⟩⟩,
        ⟨⟨true,5774642⟩,⟨true,5741125⟩⟩, ⟨⟨false,895058⟩,⟨false,899710⟩⟩,
        ⟨⟨true,60813⟩,⟨true,60060⟩⟩, ⟨⟨false,9437⟩,⟨false,9684⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2008555026405⟩,⟨false,2009044181900⟩⟩, [
        ⟨⟨false,1999850475264⟩,⟨false,2000333358541⟩⟩,
        ⟨⟨true,183581845705⟩,⟨true,183449883043⟩⟩,
        ⟨⟨false,17360819798⟩,⟨false,17385684954⟩⟩, ⟨⟨true,1691893349⟩,⟨true,1687914341⟩⟩,
        ⟨⟨false,167903347⟩,⟨false,168488377⟩⟩, ⟨⟨true,17105449⟩,⟨true,17023489⟩⟩,
        ⟨⟨false,1753429⟩,⟨false,1764591⟩⟩, ⟨⟨true,184476⟩,⟨true,182959⟩⟩,
        ⟨⟨false,19285⟩,⟨false,19514⟩⟩, ⟨⟨true,2101⟩,⟨true,2034⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2008555026405⟩,⟨false,2009044181900⟩⟩,
        ⟨⟨true,184429608824⟩,⟨true,184296297488⟩⟩,
        ⟨⟨false,17445026348⟩,⟨false,17470114820⟩⟩, ⟨⟨true,1700465225⟩,⟨true,1696452947⟩⟩,
        ⟨⟨false,168782938⟩,⟨false,169372653⟩⟩, ⟨⟨true,17197883⟩,⟨true,17115291⟩⟩,
        ⟨⟨false,1763110⟩,⟨false,1774361⟩⟩, ⟨⟨true,185519⟩,⟨true,183989⟩⟩,
        ⟨⟨false,19395⟩,⟨false,19625⟩⟩, ⟨⟨true,2114⟩,⟨true,2045⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2899098698285⟩,⟨false,2899811353092⟩⟩, [
        ⟨⟨false,2889750889038⟩,⟨false,2890455713662⟩⟩,
        ⟨⟨true,214105572166⟩,⟨true,213922391448⟩⟩,
        ⟨⟨false,18645460205⟩,⟨false,18675746326⟩⟩, ⟨⟨true,1751594029⟩,⟨true,1747182837⟩⟩,
        ⟨⟨false,170779232⟩,⟨false,171396589⟩⟩, ⟨⟨true,17251941⟩,⟨true,17167618⟩⟩,
        ⟨⟨false,1760802⟩,⟨false,1772165⟩⟩, ⟨⟨true,184896⟩,⟨true,183326⟩⟩,
        ⟨⟨false,19286⟩,⟨false,19563⟩⟩, ⟨⟨true,2133⟩,⟨true,2018⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2899098698285⟩,⟨false,2899811353092⟩⟩,
        ⟨⟨true,214983172370⟩,⟨true,214798489735⟩⟩,
        ⟨⟨false,18731107466⟩,⟨false,18761629396⟩⟩, ⟨⟨true,1760239079⟩,⟨true,1755793678⟩⟩,
        ⟨⟨false,171662529⟩,⟨false,172284635⟩⟩, ⟨⟨true,17344573⟩,⟨true,17259611⟩⟩,
        ⟨⟨false,1770494⟩,⟨false,1781946⟩⟩, ⟨⟨true,185939⟩,⟨true,184357⟩⟩,
        ⟨⟨false,19396⟩,⟨false,19674⟩⟩, ⟨⟨true,2146⟩,⟨true,2029⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3249816273747⟩,⟨false,3250640113155⟩⟩, [
        ⟨⟨false,3240319053404⟩,⟨false,3241135115649⟩⟩,
        ⟨⟨true,205702476073⟩,⟨true,205502272351⟩⟩,
        ⟨⟨false,18943718023⟩,⟨false,18974748225⟩⟩, ⟨⟨true,1739245907⟩,⟨true,1734782777⟩⟩,
        ⟨⟨false,171334345⟩,⟨false,171955759⟩⟩, ⟨⟨true,17225700⟩,⟨true,17141043⟩⟩,
        ⟨⟨false,1762068⟩,⟨false,1773493⟩⟩, ⟨⟨true,184850⟩,⟨true,183232⟩⟩,
        ⟨⟨false,19271⟩,⟨false,19596⟩⟩, ⟨⟨true,2149⟩,⟨true,1986⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3249816273747⟩,⟨false,3250640113155⟩⟩,
        ⟨⟨true,206573876552⟩,⟨true,206372189671⟩⟩,
        ⟨⟨false,19029644365⟩,⟨false,19060909681⟩⟩, ⟨⟨true,1747877784⟩,⟨true,1743380368⟩⟩,
        ⟨⟨false,172218286⟩,⟨false,172844457⟩⟩, ⟨⟨true,17318296⟩,⟨true,17233004⟩⟩,
        ⟨⟨false,1771763⟩,⟨false,1783274⟩⟩, ⟨⟨true,185893⟩,⟨true,184263⟩⟩,
        ⟨⟨false,19381⟩,⟨false,19707⟩⟩, ⟨⟨true,2162⟩,⟨true,1997⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3372498345493⟩,⟨false,3373378736280⟩⟩, [
        ⟨⟨false,3362562046373⟩,⟨false,3363434937453⟩⟩,
        ⟨⟨true,195558847176⟩,⟨true,195353950300⟩⟩,
        ⟨⟨false,19819399531⟩,⟨false,19851170627⟩⟩, ⟨⟨true,1660700392⟩,⟨true,1656158527⟩⟩,
        ⟨⟨false,178630522⟩,⟨false,179261824⟩⟩, ⟨⟨true,16526706⟩,⟨true,16440503⟩⟩,
        ⟨⟨false,1830832⟩,⟨false,1842514⟩⟩, ⟨⟨true,177947⟩,⟨true,176265⟩⟩,
        ⟨⟨false,19960⟩,⟨false,20334⟩⟩, ⟨⟨true,2099⟩,⟨true,1887⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3372498345493⟩,⟨false,3373378736280⟩⟩,
        ⟨⟨true,196390865846⟩,⟨true,196184489318⟩⟩,
        ⟨⟨false,19908985479⟩,⟨false,19940990849⟩⟩, ⟨⟨true,1668981458⟩,⟨true,1664405427⟩⟩,
        ⟨⟨false,179548988⟩,⟨false,180185066⟩⟩, ⟨⟨true,16615831⟩,⟨true,16528978⟩⟩,
        ⟨⟨false,1840879⟩,⟨false,1852651⟩⟩, ⟨⟨true,178951⟩,⟨true,177256⟩⟩,
        ⟨⟨false,20072⟩,⟨false,20447⟩⟩, ⟨⟨true,2110⟩,⟨true,1897⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,1035087118336⟩,⟨false,1039382085632⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1035087118336⟩,⟨false,1039382085632⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z91B1
