import Discharge.CalEarly.P0Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z12B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z12D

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

private def midA : Iv := ⟨⟨true,25769803776⟩,⟨true,12884901888⟩⟩
private def halfA : Iv := ⟨⟨false,3622478220153⟩,⟨false,3622478632311⟩⟩
private def midB : Iv := ⟨⟨false,7262709934245⟩,⟨false,7275751803810⟩⟩
private def halfB : Iv := ⟨⟨false,3666001517866⟩,⟨false,3666158073388⟩⟩
private def midDiff : Iv := ⟨⟨true,7288636705698⟩,⟨true,7288479738021⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610817538721⟩,⟨true,3610729669461⟩⟩,
    ⟨⟨false,128620106280⟩,⟨false,128620106831⟩⟩, ⟨⟨true,1601981⟩,⟨true,800989⟩⟩,
    ⟨⟨true,22857210⟩,⟨true,22857177⟩⟩, ⟨⟨false,967⟩,⟨false,1937⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610729051701⟩,⟨false,3610818464549⟩⟩,
    ⟨⟨false,128642988266⟩,⟨false,128643336127⟩⟩, ⟨⟨false,436399512⟩,⟨false,437134168⟩⟩,
    ⟨⟨true,20240262⟩,⟨true,20232179⟩⟩, ⟨⟨true,485402⟩,⟨true,484713⟩⟩,
    ⟨⟨false,23800⟩,⟨false,23822⟩⟩, ⟨⟨false,530⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,483789737683⟩,⟨false,484358423221⟩⟩, [
        ⟨⟨false,481896839333⟩,⟨false,482466788772⟩⟩,
        ⟨⟨true,41941180927⟩,⟨true,41848009129⟩⟩, ⟨⟨false,3770156117⟩,⟨false,3782011501⟩⟩,
        ⟨⟨true,352643541⟩,⟨true,351079394⟩⟩, ⟨⟨false,33656478⟩,⟨false,33856556⟩⟩,
        ⟨⟨true,3332678⟩,⟨true,3307473⟩⟩, ⟨⟨false,331843⟩,⟨false,335016⟩⟩,
        ⟨⟨true,34284⟩,⟨true,33861⟩⟩, ⟨⟨false,3488⟩,⟨false,3574⟩⟩, ⟨⟨true,396⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,483789737683⟩,⟨false,484358423221⟩⟩,
        ⟨⟨true,42117512177⟩,⟨true,42024370134⟩⟩, ⟨⟨false,3787055666⟩,⟨false,3798951888⟩⟩,
        ⟨⟨true,354311175⟩,⟨true,352740360⟩⟩, ⟨⟨false,33823159⟩,⟨false,34024189⟩⟩,
        ⟨⟨true,3349823⟩,⟨true,3324491⟩⟩, ⟨⟨false,333606⟩,⟨false,336794⟩⟩,
        ⟨⟨true,34471⟩,⟨true,34046⟩⟩, ⟨⟨false,3507⟩,⟨false,3595⟩⟩, ⟨⟨true,397⟩,⟨true,348⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1023346780975⟩,⟨false,1024140390318⟩⟩, [
        ⟨⟨false,1021150688973⟩,⟨false,1021947197719⟩⟩,
        ⟨⟨true,57577377886⟩,⟨true,57430911133⟩⟩, ⟨⟨false,4372617297⟩,⟨false,4388440454⟩⟩,
        ⟨⟨true,379159024⟩,⟨true,377327180⟩⟩, ⟨⟨false,34876683⟩,⟨false,35094643⟩⟩,
        ⟨⟨true,3392962⟩,⟨true,3366540⟩⟩, ⟨⟨false,334769⟩,⟨false,338056⟩⟩,
        ⟨⟨true,34464⟩,⟨true,33992⟩⟩, ⟨⟨false,3477⟩,⟨false,3612⟩⟩, ⟨⟨true,428⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1023346780975⟩,⟨false,1024140390318⟩⟩,
        ⟨⟨true,57766872990⟩,⟨true,57620504713⟩⟩, ⟨⟨false,4390129861⟩,⟨false,4405997708⟩⟩,
        ⟨⟨true,380856674⟩,⟨true,379017842⟩⟩, ⟨⟨false,35044843⟩,⟨false,35263779⟩⟩,
        ⟨⟨true,3410184⟩,⟨true,3383633⟩⟩, ⟨⟨false,336536⟩,⟨false,339839⟩⟩,
        ⟨⟨true,34651⟩,⟨true,34177⟩⟩, ⟨⟨false,3496⟩,⟨false,3633⟩⟩, ⟨⟨true,429⟩,⟨true,332⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1563523460598⟩,⟨false,1564542371245⟩⟩, [
        ⟨⟨false,1561022371481⟩,⟨false,1562045823189⟩⟩,
        ⟨⟨true,41926428853⟩,⟨true,41726627868⟩⟩, ⟨⟨false,4978668375⟩,⟨false,4998475539⟩⟩,
        ⟨⟨true,352715089⟩,⟨true,350614011⟩⟩, ⟨⟨false,36107816⟩,⟨false,36343783⟩⟩,
        ⟨⟨true,3333283⟩,⟨true,3305627⟩⟩, ⟨⟨false,337729⟩,⟨false,341134⟩⟩,
        ⟨⟨true,34332⟩,⟨true,33809⟩⟩, ⟨⟨false,3467⟩,⟨false,3650⟩⟩, ⟨⟨true,444⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1563523460598⟩,⟨false,1564542371245⟩⟩,
        ⟨⟨true,42102592664⟩,⟨true,41902959238⟩⟩, ⟨⟨false,4996799437⟩,⟨false,5016655175⟩⟩,
        ⟨⟨true,354382733⟩,⟨true,352274346⟩⟩, ⟨⟨false,36277472⟩,⟨false,36514440⟩⟩,
        ⟨⟨true,3350429⟩,⟨true,3322643⟩⟩, ⟨⟨false,339500⟩,⟨false,342921⟩⟩,
        ⟨⟨true,34519⟩,⟨true,33994⟩⟩, ⟨⟨false,3486⟩,⟨false,3671⟩⟩, ⟨⟨true,445⟩,⟨true,300⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048981963555⟩,⟨false,2050571707133⟩⟩, [
        ⟨⟨false,2044577632436⟩,⟨false,2046173186657⟩⟩,
        ⟨⟨false,109505389⟩,⟨false,402825533⟩⟩, ⟨⟨false,8769413808⟩,⟨false,8801139022⟩⟩,
        ⟨⟨false,598777⟩,⟨false,4273459⟩⟩, ⟨⟨false,70007037⟩,⟨false,70444434⟩⟩,
        ⟨⟨false,706⟩,⟨false,53756⟩⟩, ⟨⟨false,672489⟩,⟨false,679090⟩⟩,
        ⟨⟨true,148⟩,⟨false,800⟩⟩, ⟨⟨false,6993⟩,⟨false,7261⟩⟩, ⟨⟨true,95⟩,⟨false,104⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048981963555⟩,⟨false,2050571707133⟩⟩,
        ⟨⟨false,110825634⟩,⟨false,403948230⟩⟩, ⟨⟨false,8804566330⟩,⟨false,8836381284⟩⟩,
        ⟨⟨false,605416⟩,⟨false,4294129⟩⟩, ⟨⟨false,70344837⟩,⟨false,70784202⟩⟩,
        ⟨⟨false,740⟩,⟨false,54045⟩⟩, ⟨⟨false,676040⟩,⟨false,682675⟩⟩,
        ⟨⟨true,147⟩,⟨false,805⟩⟩, ⟨⟨false,7030⟩,⟨false,7301⟩⟩, ⟨⟨true,94⟩,⟨false,102⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,937859728796⟩,⟨false,939028822067⟩⟩, [
        ⟨⟨false,934017252356⟩,⟨false,935189937454⟩⟩,
        ⟨⟨true,83291036222⟩,⟨true,83099369329⟩⟩, ⟨⟨false,7649900887⟩,⟨false,7677316804⟩⟩,
        ⟨⟨true,729512846⟩,⟨true,725854936⟩⟩, ⟨⟨false,70688715⟩,⟨false,71160006⟩⟩,
        ⟨⟨true,7096518⟩,⟨true,7036888⟩⟩, ⟨⟨false,713404⟩,⟨false,720896⟩⟩,
        ⟨⟨true,74379⟩,⟨true,73413⟩⟩, ⟨⟨false,7637⟩,⟨false,7785⟩⟩, ⟨⟨true,839⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,937859728796⟩,⟨false,939028822067⟩⟩,
        ⟨⟨true,83656032830⟩,⟨true,83463824974⟩⟩, ⟨⟨false,7685397400⟩,⟨false,7712924080⟩⟩,
        ⟨⟨true,733064107⟩,⟨true,729388862⟩⟩, ⟨⟨false,71047028⟩,⟨false,71520768⟩⟩,
        ⟨⟨true,7133733⟩,⟨true,7073770⟩⟩, ⟨⟨false,717248⟩,⟨false,724789⟩⟩,
        ⟨⟨true,74788⟩,⟨true,73816⟩⟩, ⟨⟨false,7680⟩,⟨false,7831⟩⟩, ⟨⟨true,844⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1614622929080⟩,⟨false,1616092158963⟩⟩, [
        ⟨⟨false,1610350302592⟩,⟨false,1611823808166⟩⟩,
        ⟨⟨true,104624112819⟩,⟨true,104355071253⟩⟩, ⟨⟨false,8505971738⟩,⟨false,8539565470⟩⟩,
        ⟨⟨true,768233225⟩,⟨true,764148401⟩⟩, ⟨⟨false,72503362⟩,⟨false,73003553⟩⟩,
        ⟨⟨true,7187664⟩,⟨true,7126069⟩⟩, ⟨⟨false,717884⟩,⟨false,725541⟩⟩,
        ⟨⟨true,74642⟩,⟨true,73626⟩⟩, ⟨⟨false,7630⟩,⟨false,7826⟩⟩, ⟨⟨true,871⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1614622929080⟩,⟨false,1616092158963⟩⟩,
        ⟨⟨true,105008405017⟩,⟨true,104738760594⟩⟩, ⟨⟨false,8542379742⟩,⟨false,8576091479⟩⟩,
        ⟨⟨true,771829899⟩,⟨true,767727138⟩⟩, ⟨⟨false,72863938⟩,⟨false,73366617⟩⟩,
        ⟨⟨true,7224997⟩,⟨true,7163069⟩⟩, ⟨⟨false,721732⟩,⟨false,729438⟩⟩,
        ⟨⟨true,75052⟩,⟨true,74029⟩⟩, ⟨⟨false,7673⟩,⟨false,7872⟩⟩, ⟨⟨true,876⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2051868199219⟩,⟨false,2053520255343⟩⟩, [
        ⟨⟨false,2047380368984⟩,⟨false,2049037276015⟩⟩,
        ⟨⟨true,93073366901⟩,⟨true,92754551043⟩⟩, ⟨⟨false,8934213126⟩,⟨false,8970572151⟩⟩,
        ⟨⟨true,750066873⟩,⟨true,745801151⟩⟩, ⟨⟨false,73332135⟩,⟨false,73844226⟩⟩,
        ⟨⟨true,7148123⟩,⟨true,7085711⟩⟩, ⟨⟨false,719813⟩,⟨false,727559⟩⟩,
        ⟨⟨true,74564⟩,⟨true,73499⟩⟩, ⟨⟨false,7617⟩,⟨false,7861⟩⟩, ⟨⟨true,887⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2051868199219⟩,⟨false,2053520255343⟩⟩,
        ⟨⟨true,93448505054⟩,⟨true,93129127734⟩⟩, ⟨⟨false,8971037639⟩,⟨false,9007516860⟩⟩,
        ⟨⟨true,753643653⟩,⟨true,749359810⟩⟩, ⟨⟨false,73693693⟩,⟨false,74208281⟩⟩,
        ⟨⟨true,7185407⟩,⟨true,7122659⟩⟩, ⟨⟨false,723664⟩,⟨false,731460⟩⟩,
        ⟨⟨true,74974⟩,⟨true,73901⟩⟩, ⟨⟨false,7660⟩,⟨false,7907⟩⟩, ⟨⟨true,892⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2304785848955⟩,⟨false,2306759306456⟩⟩, [
        ⟨⟨false,2299353195046⟩,⟨false,2301332211011⟩⟩,
        ⟨⟨true,71715766077⟩,⟨true,71345556990⟩⟩, ⟨⟨false,10815956863⟩,⟨false,10858575006⟩⟩,
        ⟨⟨true,578218339⟩,⟨true,573214690⟩⟩, ⟨⟨false,89534426⟩,⟨false,90139054⟩⟩,
        ⟨⟨true,5577587⟩,⟨true,5503632⟩⟩, ⟨⟨false,875659⟩,⟨false,884859⟩⟩,
        ⟨⟨true,58806⟩,⟨true,57534⟩⟩, ⟨⟨false,9222⟩,⟨false,9523⟩⟩, ⟨⟨true,741⟩,⟨true,542⟩⟩,
        ⟨⟨false,27⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2304785848955⟩,⟨false,2306759306456⟩⟩,
        ⟨⟨true,72004607124⟩,⟨true,71633818894⟩⟩, ⟨⟨false,10860922828⟩,⟨false,10903665989⟩⟩,
        ⟨⟨true,581006083⟩,⟨true,575982109⟩⟩, ⟨⟨false,89974274⟩,⟨false,90581799⟩⟩,
        ⟨⟨true,5606947⟩,⟨true,5532598⟩⟩, ⟨⟨false,880322⟩,⟨false,889586⟩⟩,
        ⟨⟨true,59130⟩,⟨true,57853⟩⟩, ⟨⟨false,9272⟩,⟨false,9581⟩⟩, ⟨⟨true,746⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,137438953472⟩,⟨true,68719476736⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,137438953472⟩,⟨true,68719476736⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z12B0
