import Discharge.CalEarly.P1Z36D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z36B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z36D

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

private def midA : Iv := ⟨⟨false,7279011024649⟩,⟨false,7282271370852⟩⟩
private def halfA : Iv := ⟨⟨false,3666196583949⟩,⟨false,3666235661747⟩⟩
private def midB : Iv := ⟨⟨false,14743077006183⟩,⟨false,14746453929224⟩⟩
private def halfB : Iv := ⟨⟨false,3797869397582⟩,⟨false,3797946896631⟩⟩
private def midDiff : Iv := ⟨⟨true,7464182558375⟩,⟨true,7464065981532⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707551892977⟩,⟨true,3707489054999⟩⟩,
    ⟨⟨false,128643417524⟩,⟨false,128643503995⟩⟩, ⟨⟨false,437317794⟩,⟨false,437501419⟩⟩,
    ⟨⟨true,20230178⟩,⟨true,20228155⟩⟩, ⟨⟨true,485744⟩,⟨true,485568⟩⟩,
    ⟨⟨false,23791⟩,⟨false,23799⟩⟩, ⟨⟨false,531⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707488874703⟩,⟨false,3707552128589⟩⟩,
    ⟨⟨false,129415186640⟩,⟨false,129415875870⟩⟩, ⟨⟨false,821128305⟩,⟨false,821287465⟩⟩,
    ⟨⟨true,15691309⟩,⟨true,15689658⟩⟩, ⟨⟨true,775209⟩,⟨true,775101⟩⟩,
    ⟨⟨false,14945⟩,⟨false,14952⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,939296967282⟩,⟨false,939598351176⟩⟩, [
        ⟨⟨false,935450165331⟩,⟨false,935756893360⟩⟩,
        ⟨⟨true,83321370532⟩,⟨true,83232357074⟩⟩, ⟨⟨false,7662606206⟩,⟨false,7678368354⟩⟩,
        ⟨⟨true,729454948⟩,⟨true,727099680⟩⟩, ⟨⟨false,70813306⟩,⟨false,71139476⟩⟩,
        ⟨⟨true,7093017⟩,⟨true,7049586⟩⟩, ⟨⟨false,714718⟩,⟨false,720396⟩⟩,
        ⟨⟨true,74310⟩,⟨true,73549⟩⟩, ⟨⟨false,7651⟩,⟨false,7775⟩⟩, ⟨⟨true,837⟩,⟨true,785⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,939296967282⟩,⟨false,939598351176⟩⟩,
        ⟨⟨true,83686527532⟩,⟨true,83597247878⟩⟩, ⟨⟨false,7698147223⟩,⟨false,7713983375⟩⟩,
        ⟨⟨true,733006217⟩,⟨true,730638224⟩⟩, ⟨⟨false,71172101⟩,⟨false,71500169⟩⟩,
        ⟨⟨true,7130219⟩,⟨true,7086518⟩⟩, ⟨⟨false,718566⟩,⟨false,724287⟩⟩,
        ⟨⟨true,74720⟩,⟨true,73955⟩⟩, ⟨⟨false,7694⟩,⟨false,7818⟩⟩, ⟨⟨true,843⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1616423481578⟩,⟨false,1616806464668⟩⟩, [
        ⟨⟨false,1612146703301⟩,⟨false,1612535362861⟩⟩,
        ⟨⟨true,104644729621⟩,⟨true,104503848995⟩⟩, ⟨⟨false,8519403194⟩,⟨false,8539897714⟩⟩,
        ⟨⟨true,768128278⟩,⟨true,765428488⟩⟩, ⟨⟨false,72629741⟩,⟨false,72980071⟩⟩,
        ⟨⟨true,7183980⟩,⟨true,7138861⟩⟩, ⟨⟨false,719201⟩,⟨false,725029⟩⟩,
        ⟨⟨true,74573⟩,⟨true,73762⟩⟩, ⟨⟨false,7644⟩,⟨false,7816⟩⟩, ⟨⟨true,869⟩,⟨true,769⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1616423481578⟩,⟨false,1616806464668⟩⟩,
        ⟨⟨true,105029179946⟩,⟨true,104887970004⟩⟩, ⟨⟨false,8555855642⟩,⟨false,8576430951⟩⟩,
        ⟨⟨true,771724910⟩,⟨true,769011847⟩⟩, ⟨⟨false,72990793⟩,⟨false,73343066⟩⟩,
        ⟨⟨true,7221303⟩,⟨true,7175910⟩⟩, ⟨⟨false,723055⟩,⟨false,728927⟩⟩,
        ⟨⟨true,74983⟩,⟨true,74168⟩⟩, ⟨⟨false,7687⟩,⟨false,7859⟩⟩, ⟨⟨true,875⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2053587187831⟩,⟨false,2054030620612⟩⟩, [
        ⟨⟨false,2049095286491⟩,⟨false,2049544781806⟩⟩,
        ⟨⟨true,93086883041⟩,⟨true,92911545015⟩⟩, ⟨⟨false,8948053921⟩,⟨false,8970549646⟩⟩,
        ⟨⟨true,749937809⟩,⟨true,747097756⟩⟩, ⟨⟨false,73459937⟩,⟨false,73819936⟩⟩,
        ⟨⟨true,7144355⟩,⟨true,7098545⟩⟩, ⟨⟨false,721133⟩,⟨false,727046⟩⟩,
        ⟨⟨true,74495⟩,⟨true,73635⟩⟩, ⟨⟨false,7631⟩,⟨false,7851⟩⟩, ⟨⟨true,885⟩,⟨true,737⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2053587187831⟩,⟨false,2054030620612⟩⟩,
        ⟨⟨true,93462177858⟩,⟨true,93286550973⟩⟩, ⟨⟨false,8984923141⟩,⟨false,9007501632⟩⟩,
        ⟨⟨true,753514535⟩,⟨true,750661028⟩⟩, ⟨⟨false,73821968⟩,⟨false,74183924⟩⟩,
        ⟨⟨true,7181630⟩,⟨true,7135543⟩⟩, ⟨⟨false,724991⟩,⟨false,730946⟩⟩,
        ⟨⟨true,74905⟩,⟨true,74041⟩⟩, ⟨⟨false,7674⟩,⟨false,7894⟩⟩, ⟨⟨true,891⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2306355130433⟩,⟨false,2306895035285⟩⟩, [
        ⟨⟨false,2300919023334⟩,⟨false,2301466076042⟩⟩,
        ⟨⟨true,71736428553⟩,⟨true,71535701557⟩⟩, ⟨⟨false,10829615920⟩,⟨false,10855509085⟩⟩,
        ⟨⟨true,578067393⟩,⟨true,574799600⟩⟩, ⟨⟨false,89667757⟩,⟨false,90086700⟩⟩,
        ⟨⟨true,5572957⟩,⟨true,5519262⟩⟩, ⟨⟨false,877093⟩,⟨false,884064⟩⟩,
        ⟨⟨true,58721⟩,⟨true,57700⟩⟩, ⟨⟨false,9237⟩,⟨false,9513⟩⟩, ⟨⟨true,739⟩,⟨true,543⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2306355130433⟩,⟨false,2306895035285⟩⟩,
        ⟨⟨true,72025461855⟩,⟨true,71824490350⟩⟩, ⟨⟨false,10874625095⟩,⟨false,10900597582⟩⟩,
        ⟨⟨true,580855055⟩,⟨true,577572625⟩⟩, ⟨⟨false,90108094⟩,⟨false,90529277⟩⟩,
        ⟨⟨true,5602303⟩,⟨true,5548292⟩⟩, ⟨⟨false,881768⟩,⟨false,888785⟩⟩,
        ⟨⟨true,59044⟩,⟨true,58021⟩⟩, ⟨⟨false,9288⟩,⟨false,9564⟩⟩, ⟨⟨true,745⟩,⟨true,547⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1963899559647⟩,⟨false,1964894903442⟩⟩, [
        ⟨⟨false,1955405161518⟩,⟨false,1956399870880⟩⟩,
        ⟨⟨true,179366559354⟩,⟨true,179104277025⟩⟩,
        ⟨⟨false,16926193429⟩,⟨false,16970655964⟩⟩, ⟨⟨true,1650119017⟩,⟨true,1643577540⟩⟩,
        ⟨⟨false,163303440⟩,⟨false,164204877⟩⟩, ⟨⟨true,16659363⟩,⟨true,16539406⟩⟩,
        ⟨⟨false,1701870⟩,⟨false,1717532⟩⟩, ⟨⟨true,179457⟩,⟨true,177414⟩⟩,
        ⟨⟨false,18681⟩,⟨false,18975⟩⟩, ⟨⟨true,2043⟩,⟨true,1968⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1963899559647⟩,⟨false,1964894903442⟩⟩,
        ⟨⟨true,180192648013⟩,⟨true,179929192954⟩⟩,
        ⟨⟨false,17008164439⟩,⟨false,17052867173⟩⟩, ⟨⟨true,1658460170⟩,⟨true,1651880443⟩⟩,
        ⟨⟨false,164157887⟩,⟨false,165064845⟩⟩, ⟨⟨true,16749212⟩,⟨true,16628494⟩⟩,
        ⟨⟨false,1711258⟩,⟨false,1727026⟩⟩, ⟨⟨true,180469⟩,⟨true,178414⟩⟩,
        ⟨⟨false,18790⟩,⟨false,19083⟩⟩, ⟨⟨true,2055⟩,⟨true,1979⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2847080740631⟩,⟨false,2848377660125⟩⟩, [
        ⟨⟨false,2837950895695⟩,⟨false,2839246876533⟩⟩,
        ⟨⟨true,209565550082⟩,⟨true,209211367545⟩⟩,
        ⟨⟨false,18192630388⟩,⟨false,18245191323⟩⟩, ⟨⟨true,1709041308⟩,⟨true,1701902441⟩⟩,
        ⟨⟨false,166129087⟩,⟨false,167072816⟩⟩, ⟨⟨true,16803722⟩,⟨true,16680813⟩⟩,
        ⟨⟨false,1709092⟩,⟨false,1724990⟩⟩, ⟨⟨true,179871⟩,⟨true,177772⟩⟩,
        ⟨⟨false,18682⟩,⟨false,19024⟩⟩, ⟨⟨true,2075⟩,⟨true,1952⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2847080740631⟩,⟨false,2848377660125⟩⟩,
        ⟨⟨true,210421031759⟩,⟨true,210065549674⟩⟩,
        ⟨⟨false,18276019480⟩,⟨false,18328833068⟩⟩, ⟨⟨true,1717454447⟩,⟨true,1710276335⟩⟩,
        ⟨⟨false,166987170⟩,⟨false,167936492⟩⟩, ⟨⟨true,16893767⟩,⟨true,16770090⟩⟩,
        ⟨⟨false,1718490⟩,⟨false,1734496⟩⟩, ⟨⟨true,180884⟩,⟨true,178772⟩⟩,
        ⟨⟨false,18791⟩,⟨false,19132⟩⟩, ⟨⟨true,2087⟩,⟨true,1963⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3199947986066⟩,⟨false,3201379206686⟩⟩, [
        ⟨⟨false,3190666846649⟩,⟨false,3192097528041⟩⟩,
        ⟨⟨true,201087120367⟩,⟨true,200699800253⟩⟩,
        ⟨⟨false,18493919181⟩,⟨false,18547999466⟩⟩, ⟨⟨true,1696560211⟩,⟨true,1689327723⟩⟩,
        ⟨⟨false,166690349⟩,⟨false,167640453⟩⟩, ⟨⟨true,16777184⟩,⟨true,16653813⟩⟩,
        ⟨⟨false,1710375⟩,⟨false,1726339⟩⟩, ⟨⟨true,179825⟩,⟨true,177678⟩⟩,
        ⟨⟨false,18667⟩,⟨false,19057⟩⟩, ⟨⟨true,2091⟩,⟨true,1920⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3199947986066⟩,⟨false,3201379206686⟩⟩,
        ⟨⟨true,201936322381⟩,⟨true,201547727475⟩⟩,
        ⟨⟨false,18577590999⟩,⟨false,18631923265⟩⟩, ⟨⟨true,1704960005⟩,⟨true,1697688180⟩⟩,
        ⟨⟨false,167549089⟩,⟨false,168504790⟩⟩, ⟨⟨true,16867196⟩,⟨true,16743059⟩⟩,
        ⟨⟨false,1719773⟩,⟨false,1735848⟩⟩, ⟨⟨true,180838⟩,⟨true,178678⟩⟩,
        ⟨⟨false,18776⟩,⟨false,19165⟩⟩, ⟨⟨true,2103⟩,⟨true,1931⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3325199397472⟩,⟨false,3326718038917⟩⟩, [
        ⟨⟨false,3315469105488⟩,⟨false,3316987818976⟩⟩,
        ⟨⟨true,190726096771⟩,⟨true,190325845964⟩⟩,
        ⟨⟨false,19388793694⟩,⟨false,19444769789⟩⟩, ⟨⟨true,1616259419⟩,⟨true,1608807726⟩⟩,
        ⟨⟨false,174152080⟩,⟨false,175128439⟩⟩, ⟨⟨true,16062159⟩,⟨true,15935354⟩⟩,
        ⟨⟨false,1780726⟩,⟨false,1797165⟩⟩, ⟨⟨true,172760⟩,⟨true,170524⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19814⟩⟩, ⟨⟨true,2039⟩,⟨true,1819⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3325199397472⟩,⟨false,3326718038917⟩⟩,
        ⟨⟨true,191534998688⟩,⟨true,191133483457⟩⟩,
        ⟨⟨false,19476211683⟩,⟨false,19532439943⟩⟩, ⟨⟨true,1624300021⟩,⟨true,1616808853⟩⟩,
        ⟨⟨false,175046169⟩,⟨false,176028193⟩⟩, ⟨⟨true,16148615⟩,⟨true,16021027⟩⟩,
        ⟨⟨false,1790486⟩,⟨false,1807039⟩⟩, ⟨⟨true,173735⟩,⟨true,171484⟩⟩,
        ⟨⟨false,19484⟩,⟨false,19925⟩⟩, ⟨⟨true,2050⟩,⟨true,1829⟩⟩,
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
        (hz : (⟨⟨true,51539607552⟩,⟨true,34359738368⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,51539607552⟩,⟨true,34359738368⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z36B1
