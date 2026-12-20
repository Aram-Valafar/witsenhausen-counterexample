import Discharge.CalEarly.P0Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z34B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z34D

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

private def midA : Iv := ⟨⟨false,204547817472⟩,⟨false,206158430208⟩⟩
private def halfA : Iv := ⟨⟨false,3622512705854⟩,⟨false,3622513253252⟩⟩
private def midB : Iv := ⟨⟨false,7495888022500⟩,⟨false,7497519256163⟩⟩
private def halfB : Iv := ⟨⟨false,3668827499172⟩,⟨false,3668847572705⟩⟩
private def midDiff : Iv := ⟨⟨true,7291360825955⟩,⟨true,7291340205028⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612355796802⟩,⟨true,3612344159916⟩⟩,
    ⟨⟨false,128620060456⟩,⟨false,128620061187⟩⟩, ⟨⟨false,12715335⟩,⟨false,12815468⟩⟩,
    ⟨⟨true,22854814⟩,⟨true,22854771⟩⟩, ⟨⟨true,15487⟩,⟨true,15363⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612344161937⟩,⟨false,3612355799617⟩⟩,
    ⟨⟨false,128649428439⟩,⟨false,128649476135⟩⟩, ⟨⟨false,449501201⟩,⟨false,449593397⟩⟩,
    ⟨⟨true,20095295⟩,⟨true,20094267⟩⟩, ⟨⟨true,496925⟩,⟨true,496832⟩⟩,
    ⟨⟨false,23491⟩,⟨false,23499⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493820392978⟩,⟨false,493905265006⟩⟩, [
        ⟨⟨false,491885052943⟩,⟨false,491970334969⟩⟩,
        ⟨⟨true,42802575683⟩,⟨true,42786718410⟩⟩, ⟨⟨false,3860605183⟩,⟨false,3862612590⟩⟩,
        ⟨⟨true,360397270⟩,⟨true,360001587⟩⟩, ⟨⟨false,34555166⟩,⟨false,34620543⟩⟩,
        ⟨⟨true,3409496⟩,⟨true,3399654⟩⟩, ⟨⟨false,341449⟩,⟨false,342871⟩⟩,
        ⟨⟨true,35097⟩,⟨true,34874⟩⟩, ⟨⟨false,3600⟩,⟨false,3660⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493820392978⟩,⟨false,493905265006⟩⟩,
        ⟨⟨true,42983052514⟩,⟨true,42967293603⟩⟩, ⟨⟨false,3877930754⟩,⟨false,3879960562⟩⟩,
        ⟨⟨true,362105777⟩,⟨true,361706417⟩⟩, ⟨⟨false,34726423⟩,⟨false,34792350⟩⟩,
        ⟨⟨true,3427075⟩,⟨true,3417154⟩⟩, ⟨⟨false,343261⟩,⟨false,344696⟩⟩,
        ⟨⟨true,35288⟩,⟨true,35064⟩⟩, ⟨⟨false,3617⟩,⟨false,3681⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1037083390686⟩,⟨false,1037213097899⟩⟩, [
        ⟨⟨false,1034841400107⟩,⟨false,1034972227334⟩⟩,
        ⟨⟨true,58586542507⟩,⟨true,58562293826⟩⟩, ⟨⟨false,4472130979⟩,⟨false,4475644395⟩⟩,
        ⟨⟨true,387227145⟩,⟨true,386702640⟩⟩, ⟨⟨false,35798880⟩,⟨false,35874228⟩⟩,
        ⟨⟨true,3470577⟩,⟨true,3459968⟩⟩, ⟨⟨false,344440⟩,⟨false,345952⟩⟩,
        ⟨⟨true,35280⟩,⟨true,35008⟩⟩, ⟨⟨false,3590⟩,⟨false,3698⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1037083390686⟩,⟨false,1037213097899⟩⟩,
        ⟨⟨true,58780382050⟩,⟨true,58756286947⟩⟩, ⟨⟨false,4490079483⟩,⟨false,4493618890⟩⟩,
        ⟨⟨true,388966153⟩,⟨true,388437701⟩⟩, ⟨⟨false,35971644⟩,⟨false,36047565⟩⟩,
        ⟨⟨true,3488236⟩,⟨true,3477546⟩⟩, ⟨⟨false,346256⟩,⟨false,347781⟩⟩,
        ⟨⟨true,35471⟩,⟨true,35199⟩⟩, ⟨⟨false,3607⟩,⟨false,3719⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573761140224⟩,⟨false,1573934614679⟩⟩, [
        ⟨⟨false,1571218521415⟩,⟨false,1571393804371⟩⟩,
        ⟨⟨true,43082328168⟩,⟨true,43049338967⟩⟩, ⟨⟨false,5071663044⟩,⟨false,5076637733⟩⟩,
        ⟨⟨true,361092543⟩,⟨true,360442774⟩⟩, ⟨⟨false,37014729⟩,⟨false,37099782⟩⟩,
        ⟨⟨true,3411671⟩,⟨true,3400315⟩⟩, ⟨⟨false,347360⟩,⟨false,348958⟩⟩,
        ⟨⟨true,35149⟩,⟨true,34829⟩⟩, ⟨⟨false,3580⟩,⟨false,3736⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573761140224⟩,⟨false,1573934614679⟩⟩,
        ⟨⟨true,43263034689⟩,⟨true,43230253057⟩⟩, ⟨⟨false,5090220532⟩,⟨false,5095224683⟩⟩,
        ⟨⟨true,362802024⟩,⟨true,362148052⟩⟩, ⟨⟨false,37188966⟩,⟨false,37274610⟩⟩,
        ⟨⟨true,3429254⟩,⟨true,3417818⟩⟩, ⟨⟨false,349179⟩,⟨false,350793⟩⟩,
        ⟨⟨true,35340⟩,⟨true,35020⟩⟩, ⟨⟨false,3597⟩,⟨false,3757⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049840447049⟩,⟨false,2050094462958⟩⟩, [
        ⟨⟨false,2045437178457⟩,⟨false,2045693368055⟩⟩,
        ⟨⟨true,1892299050⟩,⟨true,1843709732⟩⟩, ⟨⟨false,8783350448⟩,⟨false,8790200608⟩⟩,
        ⟨⟨true,15375315⟩,⟨true,14353098⟩⟩, ⟨⟨false,70166371⟩,⟨false,70313272⟩⟩,
        ⟨⟨true,152743⟩,⟨true,132056⟩⟩, ⟨⟨false,674455⟩,⟨false,677408⟩⟩,
        ⟨⟨true,1758⟩,⟨true,1225⟩⟩, ⟨⟨false,7022⟩,⟨false,7236⟩⟩, ⟨⟨true,115⟩,⟨false,79⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049840447049⟩,⟨false,2050094462958⟩⟩,
        ⟨⟨true,1899599950⟩,⟨true,1851308705⟩⟩, ⟨⟨false,8818531410⟩,⟨false,8825428737⟩⟩,
        ⟨⟨true,15450538⟩,⟨true,14420653⟩⟩, ⟨⟨false,70504671⟩,⟨false,70652679⟩⟩,
        ⟨⟨true,153571⟩,⟨true,132725⟩⟩, ⟨⟨false,678007⟩,⟨false,680993⟩⟩,
        ⟨⟨true,1767⟩,⟨true,1234⟩⟩, ⟨⟨false,7057⟩,⟨false,7278⟩⟩, ⟨⟨true,112⟩,⟨false,81⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,958601463624⟩,⟨false,958759667812⟩⟩, [
        ⟨⟨false,954675102871⟩,⟨false,954835342464⟩⟩,
        ⟨⟨true,85027584373⟩,⟨true,84994479695⟩⟩, ⟨⟨false,7829057387⟩,⟨false,7836002224⟩⟩,
        ⟨⟨true,744428220⟩,⟨true,743234483⟩⟩, ⟨⟨false,72411792⟩,⟨false,72594932⟩⟩,
        ⟨⟨true,7237192⟩,⟨true,7210850⟩⟩, ⟨⟨false,731235⟩,⟨false,734899⟩⟩,
        ⟨⟨true,75787⟩,⟨true,75264⟩⟩, ⟨⟨false,7831⟩,⟨false,7929⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958601463624⟩,⟨false,958759667812⟩⟩,
        ⟨⟨true,85400603556⟩,⟨true,85367101000⟩⟩, ⟨⟨false,7865365844⟩,⟨false,7872380724⟩⟩,
        ⟨⟨true,748055066⟩,⟨true,746850572⟩⟩, ⟨⟨false,72778540⟩,⟨false,72963227⟩⟩,
        ⟨⟨true,7275168⟩,⟨true,7248609⟩⟩, ⟨⟨false,735172⟩,⟨false,738867⟩⟩,
        ⟨⟨true,76203⟩,⟨true,75677⟩⟩, ⟨⟨false,7876⟩,⟨false,7974⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1640584045790⟩,⟨false,1640790187512⟩⟩, [
        ⟨⟨false,1636224411101⟩,⟨false,1636431759143⟩⟩,
        ⟨⟨true,106514402352⟩,⟨true,106461949137⟩⟩, ⟨⟨false,8694610550⟩,⟨false,8704280029⟩⟩,
        ⟨⟨true,783395686⟩,⟨true,781977501⟩⟩, ⟨⟨false,74248549⟩,⟨false,74448737⟩⟩,
        ⟨⟨true,7328760⟩,⟨true,7301146⟩⟩, ⟨⟨false,735772⟩,⟨false,739559⟩⟩,
        ⟨⟨true,76050⟩,⟨true,75479⟩⟩, ⟨⟨false,7824⟩,⟨false,7970⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640584045790⟩,⟨false,1640790187512⟩⟩,
        ⟨⟨true,106906902079⟩,⟨true,106853967881⟩⟩, ⟨⟨false,8731838813⟩,⟨false,8741585153⟩⟩,
        ⟨⟨true,787068282⟩,⟨true,785638829⟩⟩, ⟨⟨false,74617575⟩,⟨false,74819355⟩⟩,
        ⟨⟨true,7366854⟩,⟨true,7339022⟩⟩, ⟨⟨false,739715⟩,⟨false,743533⟩⟩,
        ⟨⟨true,76467⟩,⟨true,75892⟩⟩, ⟨⟨false,7869⟩,⟨false,8015⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2075063258698⟩,⟨false,2075311131324⟩⟩, [
        ⟨⟨false,2070490560019⟩,⟨false,2070739506944⟩⟩,
        ⟨⟨true,95034340890⟩,⟨true,94968487827⟩⟩, ⟨⟨false,9120225949⟩,⟨false,9130770600⟩⟩,
        ⟨⟨true,765331041⟩,⟨true,763835310⟩⟩, ⟨⟨false,75073357⟩,⟨false,75279652⟩⟩,
        ⟨⟨true,7289367⟩,⟨true,7261267⟩⟩, ⟨⟨false,737695⟩,⟨false,741551⟩⟩,
        ⟨⟨true,75972⟩,⟨true,75353⟩⟩, ⟨⟨false,7811⟩,⟨false,8005⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2075063258698⟩,⟨false,2075311131324⟩⟩,
        ⟨⟨true,95417768610⟩,⟨true,95351465251⟩⟩, ⟨⟨false,9157867436⟩,⟨false,9168490854⟩⟩,
        ⟨⟨true,768983882⟩,⟨true,767476736⟩⟩, ⟨⟨false,75443358⟩,⟨false,75651255⟩⟩,
        ⟨⟨true,7327413⟩,⟨true,7299095⟩⟩, ⟨⟨false,741640⟩,⟨false,745529⟩⟩,
        ⟨⟨true,76389⟩,⟨true,75766⟩⟩, ⟨⟨false,7856⟩,⟨false,8050⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322933097484⟩,⟨false,2323240292338⟩⟩, [
        ⟨⟨false,2317435534023⟩,⟨false,2317744044247⟩⟩,
        ⟨⟨true,74098263767⟩,⟨true,74022307298⟩⟩, ⟨⟨false,10965187376⟩,⟨false,10976821037⟩⟩,
        ⟨⟨true,596804930⟩,⟨true,595177461⟩⟩, ⟨⟨false,90966534⟩,⟨false,91196154⟩⟩,
        ⟨⟨true,5748303⟩,⟨true,5716490⟩⟩, ⟨⟨false,890672⟩,⟨false,895102⟩⟩,
        ⟨⟨true,60497⟩,⟨true,59770⟩⟩, ⟨⟨false,9384⟩,⟨false,9631⟩⟩, ⟨⟨true,764⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322933097484⟩,⟨false,2323240292338⟩⟩,
        ⟨⟨true,74397195540⟩,⟨true,74320802318⟩⟩, ⟨⟨false,11010802783⟩,⟨false,11022510593⟩⟩,
        ⟨⟨true,599684692⟩,⟨true,598045158⟩⟩, ⟨⟨false,91413275⟩,⟨false,91644682⟩⟩,
        ⟨⟨true,5778581⟩,⟨true,5746516⟩⟩, ⟨⟨false,895417⟩,⟨false,899884⟩⟩,
        ⟨⟨true,60832⟩,⟨true,60102⟩⟩, ⟨⟨false,9441⟩,⟨false,9684⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1090921693184⟩,⟨false,1099511627776⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1090921693184⟩,⟨false,1099511627776⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z34B1
