import Discharge.CalEarly.P2Z97D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z97B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z97D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14940331953838⟩,⟨false,14942412297100⟩⟩
private def halfA : Iv := ⟨⟨false,3802416587019⟩,⟨false,3802464810570⟩⟩
private def midB : Iv := ⟨⟨false,22760182147298⟩,⟨false,22762379056047⟩⟩
private def halfB : Iv := ⟨⟨false,4017433606436⟩,⟨false,4017501948383⟩⟩
private def midDiff : Iv := ⟨⟨true,7819966758949⟩,⟨true,7819850193458⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894971220704⟩,⟨true,3894905947733⟩⟩,
    ⟨⟨false,129455940333⟩,⟨false,129456376695⟩⟩, ⟨⟨false,830408765⟩,⟨false,830506935⟩⟩,
    ⟨⟨true,15596258⟩,⟨true,15595220⟩⟩, ⟨⟨true,781180⟩,⟨true,781110⟩⟩,
    ⟨⟨false,14787⟩,⟨false,14793⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894908447224⟩,⟨false,3894968753588⟩⟩,
    ⟨⟨false,132082263856⟩,⟨false,132083266929⟩⟩, ⟨⟨false,1183103807⟩,⟨false,1183201764⟩⟩,
    ⟨⟨true,13609924⟩,⟨true,13609777⟩⟩, ⟨⟨true,1051063⟩,⟨true,1050962⟩⟩,
    ⟨⟨false,10866⟩,⟨false,10870⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1190545229973⟩,⟨false,1190886115252⟩⟩, [
        ⟨⟨false,1184148337927⟩,⟨false,1184493588339⟩⟩,
        ⟨⟨true,122570682339⟩,⟨true,122455880862⟩⟩,
        ⟨⟨false,12743791156⟩,⟨false,12764531505⟩⟩, ⟨⟨true,1337543265⟩,⟨true,1334392037⟩⟩,
        ⟨⟨false,140552443⟩,⟨false,140993778⟩⟩, ⟨⟨true,14947659⟩,⟨true,14888624⟩⟩,
        ⟨⟨false,1585664⟩,⟨false,1593355⟩⟩, ⟨⟨true,170736⟩,⟨true,169727⟩⟩,
        ⟨⟨false,18240⟩,⟨false,18397⟩⟩, ⟨⟨true,2009⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1190545229973⟩,⟨false,1190886115252⟩⟩,
        ⟨⟨true,123240553197⟩,⟨true,123125713646⟩⟩,
        ⟨⟨false,12814347172⟩,⟨false,12835146628⟩⟩, ⟨⟨true,1345029856⟩,⟨true,1341866212⟩⟩,
        ⟨⟨false,141348485⟩,⟨false,141791827⟩⟩, ⟨⟨true,15033165⟩,⟨true,14973843⟩⟩,
        ⟨⟨false,1594828⟩,⟨false,1602561⟩⟩, ⟨⟨true,171730⟩,⟨true,170718⟩⟩,
        ⟨⟨false,18349⟩,⟨false,18504⟩⟩, ⟨⟨true,2024⟩,⟨true,1958⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2005299116320⟩,⟨false,2005821354727⟩⟩, [
        ⟨⟨false,1996604340945⟩,⟨false,1997133396769⟩⟩,
        ⟨⟨true,183278007707⟩,⟨true,183094805628⟩⟩,
        ⟨⟨false,17325487318⟩,⟨false,17355889960⟩⟩, ⟨⟨true,1688881066⟩,⟨true,1684620390⟩⟩,
        ⟨⟨false,167617333⟩,⟨false,168175196⟩⟩, ⟨⟨true,17072059⟩,⟨true,17001327⟩⟩,
        ⟨⟨false,1752103⟩,⟨false,1760959⟩⟩, ⟨⟨true,184087⟩,⟨true,182937⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19490⟩⟩, ⟨⟨true,2118⟩,⟨true,2009⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2005299116320⟩,⟨false,2005821354727⟩⟩,
        ⟨⟨true,184123535902⟩,⟨true,183940294074⟩⟩,
        ⟨⟨false,17409617944⟩,⟨false,17440095389⟩⟩, ⟨⟨true,1697429850⟩,⟨true,1693154242⟩⟩,
        ⟨⟨false,168496863⟩,⟨false,169057042⟩⟩, ⟨⟨true,17164229⟩,⟨true,17093182⟩⟩,
        ⟨⟨false,1761798⟩,⟨false,1770700⟩⟩, ⟨⟨true,185126⟩,⟨true,183969⟩⟩,
        ⟨⟨false,19389⟩,⟨false,19599⟩⟩, ⟨⟨true,2133⟩,⟨true,2018⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2546493863796⟩,⟨false,2547102388675⟩⟩, [
        ⟨⟨false,2537214901672⟩,⟨false,2537831285107⟩⟩,
        ⟨⟨true,208003097271⟩,⟨true,207779203602⟩⟩,
        ⟨⟨false,18490186472⟩,⟨false,18524442129⟩⟩, ⟨⟨true,1745738001⟩,⟨true,1741187144⟩⟩,
        ⟨⟨false,170433572⟩,⟨false,171011504⟩⟩, ⟨⟨true,17216567⟩,⟨true,17144472⟩⟩,
        ⟨⟨false,1759492⟩,⟨false,1768467⟩⟩, ⟨⟨true,184504⟩,⟨true,183303⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19538⟩⟩, ⟨⟨true,2150⟩,⟨true,1993⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2546493863796⟩,⟨false,2547102388675⟩⟩,
        ⟨⟨true,208877001126⟩,⟨true,208653064110⟩⟩,
        ⟨⟨false,18575729637⟩,⟨false,18610063146⟩⟩, ⟨⟨true,1754358905⟩,⟨true,1749792803⟩⟩,
        ⟨⟨false,171316819⟩,⟨false,171897086⟩⟩, ⟨⟨true,17308935⟩,⟨true,17236526⟩⟩,
        ⟨⟨false,1769195⟩,⟨false,1778219⟩⟩, ⟨⟨true,185544⟩,⟨true,184336⟩⟩,
        ⟨⟨false,19389⟩,⟨false,19647⟩⟩, ⟨⟨true,2165⟩,⟨true,2002⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2895414983047⟩,⟨false,2896057310931⟩⟩, [
        ⟨⟨false,2886075966368⟩,⟨false,2886726348233⟩⟩,
        ⟨⟨true,213779496747⟩,⟨true,213531155853⟩⟩,
        ⟨⟨false,18609581153⟩,⟨false,18644841207⟩⟩, ⟨⟨true,1748518388⟩,⟨true,1743931970⟩⟩,
        ⟨⟨false,170500324⟩,⟨false,171079507⟩⟩, ⟨⟨true,17218313⟩,⟨true,17146137⟩⟩,
        ⟨⟨false,1759515⟩,⟨false,1768539⟩⟩, ⟨⟨true,184536⟩,⟨true,183287⟩⟩,
        ⟨⟨false,19261⟩,⟨false,19570⟩⟩, ⟨⟨true,2182⟩,⟨true,1977⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2895414983047⟩,⟨false,2896057310931⟩⟩,
        ⟨⟨true,214654783469⟩,⟨true,214406396508⟩⟩,
        ⟨⟨false,18695157887⟩,⟨false,18730496045⟩⟩, ⟨⟨true,1757140150⟩,⟨true,1752538475⟩⟩,
        ⟨⟨false,171383591⟩,⟨false,171965112⟩⟩, ⟨⟨true,17310681⟩,⟨true,17238193⟩⟩,
        ⟨⟨false,1769218⟩,⟨false,1778291⟩⟩, ⟨⟨true,185576⟩,⟨true,184320⟩⟩,
        ⟨⟨false,19373⟩,⟨false,19679⟩⟩, ⟨⟨true,2197⟩,⟨true,1986⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3113754909066⟩,⟨false,3114419230544⟩⟩, [
        ⟨⟨false,3104390017248⟩,⟨false,3105062524476⟩⟩,
        ⟨⟨true,210983387827⟩,⟨true,210720042708⟩⟩,
        ⟨⟨false,18660984206⟩,⟨false,18696662948⟩⟩, ⟨⟨true,1747438809⟩,⟨true,1742839062⟩⟩,
        ⟨⟨false,170524680⟩,⟨false,171104323⟩⟩, ⟨⟨true,17217756⟩,⟨true,17145523⟩⟩,
        ⟨⟨false,1759510⟩,⟨false,1768582⟩⟩, ⟨⟨true,184552⟩,⟨true,183255⟩⟩,
        ⟨⟨false,19245⟩,⟨false,19602⟩⟩, ⟨⟨true,2198⟩,⟨true,1945⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3113754909066⟩,⟨false,3114419230544⟩⟩,
        ⟨⟨true,211858129668⟩,⟨true,211594741867⟩⟩,
        ⟨⟨false,18746573203⟩,⟨false,18782330111⟩⟩, ⟨⟨true,1756060281⟩,⟨true,1751445276⟩⟩,
        ⟨⟨false,171407951⟩,⟨false,171989936⟩⟩, ⟨⟨true,17310124⟩,⟨true,17237579⟩⟩,
        ⟨⟨false,1769213⟩,⟨false,1778334⟩⟩, ⟨⟨true,185592⟩,⟨true,184288⟩⟩,
        ⟨⟨false,19357⟩,⟨false,19711⟩⟩, ⟨⟨true,2213⟩,⟨true,1954⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3246362599700⟩,⟨false,3247051136740⟩⟩, [
        ⟨⟨false,3236873639093⟩,⟨false,3237570693916⟩⟩,
        ⟨⟨true,205371473224⟩,⟨true,205098684426⟩⟩,
        ⟨⟨false,18908294272⟩,⟨false,18944696515⟩⟩, ⟨⟨true,1736137894⟩,⟨true,1731488409⟩⟩,
        ⟨⟨false,171057904⟩,⟨false,171640882⟩⟩, ⟨⟨true,17191907⟩,⟨true,17119427⟩⟩,
        ⟨⟨false,1760774⟩,⟨false,1769902⟩⟩, ⟨⟨true,184511⟩,⟨true,183165⟩⟩,
        ⟨⟨false,19229⟩,⟨false,19634⟩⟩, ⟨⟨true,2214⟩,⟨true,1913⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3246362599700⟩,⟨false,3247051136740⟩⟩,
        ⟨⟨true,206240544635⟩,⟨true,205967721759⟩⟩,
        ⟨⟨false,18994150949⟩,⟨false,19030631209⟩⟩, ⟨⟨true,1744746391⟩,⟨true,1740081613⟩⟩,
        ⟨⟨false,171941818⟩,⟨false,172527142⟩⟩, ⟨⟨true,17284242⟩,⟨true,17211451⟩⟩,
        ⟨⟨false,1770479⟩,⟨false,1779656⟩⟩, ⟨⟨true,185550⟩,⟨true,184198⟩⟩,
        ⟨⟨false,19341⟩,⟨false,19743⟩⟩, ⟨⟨true,2229⟩,⟨true,1922⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3324534472065⟩,⟨false,3325243791921⟩⟩, [
        ⟨⟨false,3314839424101⟩,⟨false,3315557580836⟩⟩,
        ⟨⟨true,199750776633⟩,⟨true,199471935019⟩⟩,
        ⟨⟨false,19319180825⟩,⟨false,19356374794⟩⟩, ⟨⟨true,1705685831⟩,⟨true,1700954899⟩⟩,
        ⟨⟨false,173344596⟩,⟨false,173935817⟩⟩, ⟨⟨true,17018052⟩,⟨true,16944732⟩⟩,
        ⟨⟨false,1774131⟩,⟨false,1783374⟩⟩, ⟨⟨true,183494⟩,⟨true,182096⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19741⟩⟩, ⟨⟨true,2229⟩,⟨true,1880⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3324534472065⟩,⟨false,3325243791921⟩⟩,
        ⟨⟨true,200604575128⟩,⟨true,200325708892⟩⟩,
        ⟨⟨false,19406184582⟩,⟨false,19443456576⟩⟩, ⟨⟨true,1714207092⟩,⟨true,1709460804⟩⟩,
        ⟨⟨false,174235221⟩,⟨false,174828803⟩⟩, ⟨⟨true,17109865⟩,⟨true,17036233⟩⟩,
        ⟨⟨false,1783880⟩,⟨false,1793170⟩⟩, ⟨⟨true,184530⟩,⟨true,183124⟩⟩,
        ⟨⟨false,19400⟩,⟨false,19850⟩⟩, ⟨⟨true,2244⟩,⟨true,1889⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3369262372807⟩,⟨false,3369987369044⟩⟩, [
        ⟨⟨false,3359333328835⟩,⟨false,3360067390411⟩⟩,
        ⟨⟨true,195212442860⟩,⟨true,194929683773⟩⟩,
        ⟨⟨false,19785334960⟩,⟨false,19823228535⟩⟩, ⟨⟨true,1657465753⟩,⟨true,1652634424⟩⟩,
        ⟨⟨false,178367432⟩,⟨false,178971851⟩⟩, ⟨⟨true,16491324⟩,⟨true,16416245⟩⟩,
        ⟨⟨false,1829721⟩,⟨false,1839215⟩⟩, ⟨⟨true,177610⟩,⟨true,176140⟩⟩,
        ⟨⟨false,19897⟩,⟨false,20401⟩⟩, ⟨⟨true,2184⟩,⟨true,1787⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3369262372807⟩,⟨false,3369987369044⟩⟩,
        ⟨⟨true,196042036597⟩,⟨true,195759260004⟩⟩,
        ⟨⟨false,19874860089⟩,⟨false,19912832332⟩⟩, ⟨⟨true,1665722560⟩,⟨true,1660875692⟩⟩,
        ⟨⟨false,179285971⟩,⟨false,179892794⟩⟩, ⟨⟨true,16580174⟩,⟨true,16504773⟩⟩,
        ⟨⟨false,1839786⟩,⟨false,1849329⟩⟩, ⟨⟨true,178613⟩,⟨true,177131⟩⟩,
        ⟨⟨false,20012⟩,⟨false,20512⟩⟩, ⟨⟨true,2199⟩,⟨true,1794⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3211788127725⟩,⟨false,3213169710618⟩⟩, [
        ⟨⟨false,3193650072939⟩,⟨false,3195037967639⟩⟩,
        ⟨⟨true,339036972724⟩,⟨true,338671748074⟩⟩,
        ⟨⟨false,36132893034⟩,⟨false,36196724097⟩⟩, ⟨⟨true,3887311142⟩,⟨true,3877620087⟩⟩,
        ⟨⟨false,418466278⟩,⟨false,419837464⟩⟩, ⟨⟨true,45587892⟩,⟨true,45401743⟩⟩,
        ⟨⟨false,4950833⟩,⟨false,4975460⟩⟩, ⟨⟨true,545651⟩,⟨true,542427⟩⟩,
        ⟨⟨false,59681⟩,⟨false,60129⟩⟩, ⟨⟨true,6669⟩,⟨true,6579⟩⟩,
        ⟨⟨false,707⟩,⟨false,763⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3211788127725⟩,⟨false,3213169710618⟩⟩,
        ⟨⟨true,340984277192⟩,⟨true,340618303940⟩⟩,
        ⟨⟨false,36342968674⟩,⟨false,36407043318⟩⟩, ⟨⟨true,3910149203⟩,⟨true,3900413085⟩⟩,
        ⟨⟨false,420951825⟩,⟨false,422330062⟩⟩, ⟨⟨true,45861249⟩,⟨true,45674083⟩⟩,
        ⟨⟨false,4980806⟩,⟨false,5005571⟩⟩, ⟨⟨true,548983⟩,⟨true,545742⟩⟩,
        ⟨⟨false,60048⟩,⟨false,60496⟩⟩, ⟨⟨true,6708⟩,⟨true,6618⟩⟩,
        ⟨⟨false,714⟩,⟨false,768⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4881082141039⟩,⟨false,4883063055053⟩⟩, [
        ⟨⟨false,4857946665976⟩,⟨false,4859937182939⟩⟩,
        ⟨⟨true,467228254284⟩,⟨true,466702157701⟩⟩,
        ⟨⟨false,46097694248⟩,⟨false,46183753000⟩⟩, ⟨⟨true,4674028540⟩,⟨true,4661762560⟩⟩,
        ⟨⟨false,480804678⟩,⟨false,482451176⟩⟩, ⟨⟨true,50618676⟩,⟨true,50404337⟩⟩,
        ⟨⟨false,5355727⟩,⟨false,5383192⟩⟩, ⟨⟨true,578970⟩,⟨true,575439⟩⟩,
        ⟨⟨false,62375⟩,⟨false,62888⟩⟩, ⟨⟨true,6922⟩,⟨true,6780⟩⟩,
        ⟨⟨false,704⟩,⟨false,808⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4881082141039⟩,⟨false,4883063055053⟩⟩,
        ⟨⟨true,469568980059⟩,⟨true,469041977233⟩⟩,
        ⟨⟨false,46339034764⟩,⟨false,46425385022⟩⟩, ⟨⟨true,4699382525⟩,⟨true,4687064615⟩⟩,
        ⟨⟨false,483493313⟩,⟨false,485147680⟩⟩, ⟨⟨true,50908689⟩,⟨true,50693248⟩⟩,
        ⟨⟨false,5387063⟩,⟨false,5414671⟩⟩, ⟨⟨true,582415⟩,⟨true,578867⟩⟩,
        ⟨⟨false,62750⟩,⟨false,63264⟩⟩, ⟨⟨true,6961⟩,⟨true,6821⟩⟩,
        ⟨⟨false,711⟩,⟨false,813⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5720276333369⟩,⟨false,5722499478863⟩⟩, [
        ⟨⟨false,5696161472485⟩,⟨false,5698395397914⟩⟩,
        ⟨⟨true,507139971045⟩,⟨true,506544109562⟩⟩,
        ⟨⟨false,48050710623⟩,⟨false,48143383387⟩⟩, ⟨⟨true,4772877054⟩,⟨true,4760100810⟩⟩,
        ⟨⟨false,485870451⟩,⟨false,487553246⟩⟩, ⟨⟨true,50887159⟩,⟨true,50670313⟩⟩,
        ⟨⟨false,5369902⟩,⟨false,5397561⟩⟩, ⟨⟨true,579770⟩,⟨true,576184⟩⟩,
        ⟨⟨false,62395⟩,⟨false,62956⟩⟩, ⟨⟨true,6954⟩,⟨true,6764⟩⟩,
        ⟨⟨false,688⟩,⟨false,840⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5720276333369⟩,⟨false,5722499478863⟩⟩,
        ⟨⟨true,509530042880⟩,⟨true,508933243117⟩⟩,
        ⟨⟨false,48294591530⟩,⟨false,48387562496⟩⟩, ⟨⟨true,4798365065⟩,⟨true,4785536261⟩⟩,
        ⟨⟨false,488566197⟩,⟨false,490256919⟩⟩, ⟨⟨true,51177557⟩,⟨true,50959607⟩⟩,
        ⟨⟨false,5401259⟩,⟨false,5429063⟩⟩, ⟨⟨true,583216⟩,⟨true,579614⟩⟩,
        ⟨⟨false,62770⟩,⟨false,63332⟩⟩, ⟨⟨true,6993⟩,⟨true,6805⟩⟩,
        ⟨⟨false,695⟩,⟨false,845⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6128347303771⟩,⟨false,6130659818693⟩⟩, [
        ⟨⟨false,6104152283711⟩,⟨false,6106475752762⟩⟩,
        ⟨⟨true,514457401044⟩,⟨true,513831363952⟩⟩,
        ⟨⟨false,48210174693⟩,⟨false,48304158862⟩⟩, ⟨⟨true,4776755620⟩,⟨true,4763930560⟩⟩,
        ⟨⟨false,485967332⟩,⟨false,487651912⟩⟩, ⟨⟨true,50889775⟩,⟨true,50672830⟩⟩,
        ⟨⟨false,5369949⟩,⟨false,5397658⟩⟩, ⟨⟨true,579802⟩,⟨true,576168⟩⟩,
        ⟨⟨false,62379⟩,⟨false,62988⟩⟩, ⟨⟨true,6986⟩,⟨true,6748⟩⟩,
        ⟨⟨false,672⟩,⟨false,872⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6128347303771⟩,⟨false,6130659818693⟩⟩,
        ⟨⟨true,516849402948⟩,⟨true,516222422212⟩⟩,
        ⟨⟨false,48454104299⟩,⟨false,48548387061⟩⟩, ⟨⟨true,4802244924⟩,⟨true,4789367287⟩⟩,
        ⟨⟨false,488663111⟩,⟨false,490355619⟩⟩, ⟨⟨true,51180173⟩,⟨true,50962125⟩⟩,
        ⟨⟨false,5401306⟩,⟨false,5429160⟩⟩, ⟨⟨true,583248⟩,⟨true,579598⟩⟩,
        ⟨⟨false,62754⟩,⟨false,63364⟩⟩, ⟨⟨true,7025⟩,⟨true,6789⟩⟩,
        ⟨⟨false,679⟩,⟨false,877⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6320274315695⟩,⟨false,6322630077973⟩⟩, [
        ⟨⟨false,6296058287311⟩,⟨false,6298425110196⟩⟩,
        ⟨⟨true,512152273746⟩,⟨true,511512963019⟩⟩,
        ⟨⟨false,48251917651⟩,⟨false,48346226405⟩⟩, ⟨⟨true,4775884544⟩,⟨true,4763049374⟩⟩,
        ⟨⟨false,485986956⟩,⟨false,487671894⟩⟩, ⟨⟨true,50889329⟩,⟨true,50672332⟩⟩,
        ⟨⟨false,5369940⟩,⟨false,5397698⟩⟩, ⟨⟨true,579819⟩,⟨true,576137⟩⟩,
        ⟨⟨false,62363⟩,⟨false,63020⟩⟩, ⟨⟨true,7003⟩,⟨true,6717⟩⟩,
        ⟨⟨false,656⟩,⟨false,904⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6320274315695⟩,⟨false,6322630077973⟩⟩,
        ⟨⟨true,514543836269⟩,⟨true,513903584419⟩⟩,
        ⟨⟨false,48495857159⟩,⟨false,48590464506⟩⟩, ⟨⟨true,4801373614⟩,⟨true,4788485866⟩⟩,
        ⟨⟨false,488682742⟩,⟨false,490375608⟩⟩, ⟨⟨true,51179727⟩,⟨true,50961627⟩⟩,
        ⟨⟨false,5401297⟩,⟨false,5429200⟩⟩, ⟨⟨true,583265⟩,⟨true,579567⟩⟩,
        ⟨⟨false,62738⟩,⟨false,63396⟩⟩, ⟨⟨true,7042⟩,⟨true,6758⟩⟩,
        ⟨⟨false,663⟩,⟨false,909⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6407583265414⟩,⟨false,6409967821834⟩⟩, [
        ⟨⟨false,6383285966971⟩,⟨false,6385681796797⟩⟩,
        ⟨⟨true,508469063078⟩,⟨true,507823728452⟩⟩,
        ⟨⟨false,48413921536⟩,⟨false,48508701560⟩⟩, ⟨⟨true,4768480447⟩,⟨true,4755615365⟩⟩,
        ⟨⟨false,486337095⟩,⟨false,488024035⟩⟩, ⟨⟨true,50872285⟩,⟨true,50655128⟩⟩,
        ⟨⟨false,5370767⟩,⟨false,5398583⟩⟩, ⟨⟨true,579800⟩,⟨true,576069⟩⟩,
        ⟨⟨false,62347⟩,⟨false,63052⟩⟩, ⟨⟨true,7019⟩,⟨true,6685⟩⟩,
        ⟨⟨false,640⟩,⟨false,936⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6407583265414⟩,⟨false,6409967821834⟩⟩,
        ⟨⟨true,510856911696⟩,⟨true,510210640436⟩⟩,
        ⟨⟨false,48658036765⟩,⟨false,48753115293⟩⟩, ⟨⟨true,4793960955⟩,⟨true,4781043282⟩⟩,
        ⟨⟨false,489033311⟩,⟨false,490728182⟩⟩, ⟨⟨true,51162662⟩,⟨true,50944405⟩⟩,
        ⟨⟨false,5402125⟩,⟨false,5430085⟩⟩, ⟨⟨true,583246⟩,⟨true,579499⟩⟩,
        ⟨⟨false,62722⟩,⟨false,63428⟩⟩, ⟨⟨true,7058⟩,⟨true,6726⟩⟩,
        ⟨⟨false,647⟩,⟨false,941⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6446000356470⟩,⟨false,6448401669693⟩⟩, [
        ⟨⟨false,6421600060410⟩,⟨false,6424012793632⟩⟩,
        ⟨⟨true,505683607222⟩,⟨true,505035419963⟩⟩,
        ⟨⟨false,48619285242⟩,⟨false,48714451588⟩⟩, ⟨⟨true,4753124523⟩,⟨true,4740218927⟩⟩,
        ⟨⟨false,487501209⟩,⟨false,489192051⟩⟩, ⟨⟨true,50782890⟩,⟨true,50565321⟩⟩,
        ⟨⟨false,5377697⟩,⟨false,5405593⟩⟩, ⟨⟨true,579277⟩,⟨true,575494⟩⟩,
        ⟨⟨false,62366⟩,⟨false,63119⟩⟩, ⟨⟨true,7035⟩,⟨true,6653⟩⟩,
        ⟨⟨false,624⟩,⟨false,968⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6446000356470⟩,⟨false,6448401669693⟩⟩,
        ⟨⟨true,508063754441⟩,⟨true,507414634754⟩⟩,
        ⟨⟨false,48863984315⟩,⟨false,48959449281⟩⟩, ⟨⟨true,4778560180⟩,⟨true,4765601958⟩⟩,
        ⟨⟨false,490200914⟩,⟨false,491899692⟩⟩, ⟨⟨true,51072992⟩,⟨true,50854319⟩⟩,
        ⟨⟨false,5409079⟩,⟨false,5437118⟩⟩, ⟨⟨true,582721⟩,⟨true,578922⟩⟩,
        ⟨⟨false,62741⟩,⟨false,63495⟩⟩, ⟨⟨true,7074⟩,⟨true,6694⟩⟩,
        ⟨⟨false,631⟩,⟨false,973⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6462350935447⟩,⟨false,6464761151409⟩⟩, [
        ⟨⟨false,6437862700604⟩,⟨false,6440284408082⟩⟩,
        ⟨⟨true,504001621043⟩,⟨true,503351868080⟩⟩,
        ⟨⟨false,48794477476⟩,⟨false,48889897558⟩⟩, ⟨⟨true,4734746685⟩,⟨true,4721803480⟩⟩,
        ⟨⟨false,489442874⟩,⟨false,491138774⟩⟩, ⟨⟨true,50576308⟩,⟨true,50358071⟩⟩,
        ⟨⟨false,5399808⟩,⟨false,5427827⟩⟩, ⟨⟨true,576913⟩,⟨true,573072⟩⟩,
        ⟨⟨false,62601⟩,⟨false,63403⟩⟩, ⟨⟨true,7031⟩,⟨true,6601⟩⟩,
        ⟨⟨false,608⟩,⟨false,1000⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6462350935447⟩,⟨false,6464761151409⟩⟩,
        ⟨⟨true,506372542521⟩,⟨true,505721860149⟩⟩,
        ⟨⟨false,49040151232⟩,⟨false,49135870317⟩⟩, ⟨⟨true,4760078630⟩,⟨true,4747082708⟩⟩,
        ⟨⟨false,492153690⟩,⟨false,493857543⟩⟩, ⟨⟨true,50865213⟩,⟨true,50645871⟩⟩,
        ⟨⟨false,5431320⟩,⟨false,5459485⟩⟩, ⟨⟨true,580344⟩,⟨true,576487⟩⟩,
        ⟨⟨false,62977⟩,⟨false,63780⟩⟩, ⟨⟨true,7070⟩,⟨true,6642⟩⟩,
        ⟨⟨false,615⟩,⟨false,1005⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,951500447114⟩,⟨false,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,951500447114⟩,⟨false,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z97B0
