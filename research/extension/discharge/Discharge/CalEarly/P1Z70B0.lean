import Discharge.CalEarly.P1Z70D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z70B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z70D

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

private def midA : Iv := ⟨⟨false,7429014907562⟩,⟨false,7430645786201⟩⟩
private def halfA : Iv := ⟨⟨false,3668008252957⟩,⟨false,3668028147492⟩⟩
private def midB : Iv := ⟨⟨false,14898470593784⟩,⟨false,14900160447245⟩⟩
private def halfB : Iv := ⟨⟨false,3801447433261⟩,⟨false,3801486513558⟩⟩
private def midDiff : Iv := ⟨⟨true,7469514661047⟩,⟨true,7469455686220⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710430891935⟩,⟨true,3710397402449⟩⟩,
    ⟨⟨false,128647506311⟩,⟨false,128647552480⟩⟩, ⟨⟨false,445751255⟩,⟨false,445843322⟩⟩,
    ⟨⟨true,20137044⟩,⟨true,20136022⟩⟩, ⟨⟨true,493472⟩,⟨true,493381⟩⟩,
    ⟨⟨false,23583⟩,⟨false,23590⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710398248586⟩,⟨false,3710430059627⟩⟩,
    ⟨⟨false,129447189239⟩,⟨false,129447541451⟩⟩, ⟨⟨false,828442096⟩,⟨false,828521819⟩⟩,
    ⟨⟨true,15616253⟩,⟨true,15615411⟩⟩, ⟨⟨true,779893⟩,⟨true,779837⟩⟩,
    ⟨⟨false,14820⟩,⟨false,14825⟩⟩, ⟨⟨false,823⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952602050823⟩,⟨false,952759707558⟩⟩, [
        ⟨⟨false,948701823389⟩,⟨false,948863257471⟩⟩,
        ⟨⟨true,84477294415⟩,⟨true,84425610189⟩⟩, ⟨⟨false,7773536451⟩,⟨false,7783774387⟩⟩,
        ⟨⟨true,739342603⟩,⟨true,737695962⟩⟩, ⟨⟨false,71848662⟩,⟨false,72088866⟩⟩,
        ⟨⟨true,7185916⟩,⟨true,7152651⟩⟩, ⟨⟨false,725135⟩,⟨false,729626⟩⟩,
        ⟨⟨true,75239⟩,⟨true,74613⟩⟩, ⟨⟨false,7763⟩,⟨false,7872⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,952602050823⟩,⟨false,952759707558⟩⟩,
        ⟨⟨true,84847609665⟩,⟨true,84795609548⟩⟩, ⟨⟨false,7809577246⟩,⟨false,7819884506⟩⟩,
        ⟨⟨true,742942309⟩,⟨true,741284297⟩⟩, ⟨⟨false,72212494⟩,⟨false,72454373⟩⟩,
        ⟨⟨true,7223597⟩,⟨true,7190102⟩⟩, ⟨⟨false,729037⟩,⟨false,733560⟩⟩,
        ⟨⟨true,75653⟩,⟨true,75027⟩⟩, ⟨⟨false,7806⟩,⟨false,7916⟩⟩, ⟨⟨true,857⟩,⟨true,803⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1633081519126⟩,⟨false,1633286230806⟩⟩, [
        ⟨⟨false,1628749429137⟩,⟨false,1628957519900⟩⟩,
        ⟨⟨true,105901574506⟩,⟨true,105817185700⟩⟩, ⟨⟨false,8635419952⟩,⟨false,8649218853⟩⟩,
        ⟨⟨true,778174172⟩,⟨true,776252754⟩⟩, ⟨⟨false,73675666⟩,⟨false,73935909⟩⟩,
        ⟨⟨true,7277138⟩,⟨true,7242425⟩⟩, ⟨⟨false,729643⟩,⟨false,734270⟩⟩,
        ⟨⟨true,75502⟩,⟨true,74827⟩⟩, ⟨⟨false,7756⟩,⟨false,7913⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1633081519126⟩,⟨false,1633286230806⟩⟩,
        ⟨⟨true,106291285172⟩,⟨true,106206506439⟩⟩, ⟨⟨false,8672376440⟩,⟨false,8686251445⟩⟩,
        ⟨⟨true,781819422⟩,⟨true,779886103⟩⟩, ⟨⟨false,74041767⟩,⟨false,74303725⟩⟩,
        ⟨⟨true,7314938⟩,⟨true,7279993⟩⟩, ⟨⟨false,733551⟩,⟨false,738209⟩⟩,
        ⟨⟨true,75916⟩,⟨true,75241⟩⟩, ⟨⟨false,7799⟩,⟨false,7957⟩⟩, ⟨⟨true,889⟩,⟨true,787⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2068392921510⟩,⟨false,2068638839469⟩⟩, [
        ⟨⟨false,2063846871833⟩,⟨false,2064096264300⟩⟩,
        ⟨⟨true,94390019244⟩,⟨true,94283605405⟩⟩, ⟨⟨false,9062367189⟩,⟨false,9077503689⟩⟩,
        ⟨⟨true,760048790⟩,⟨true,758023914⟩⟩, ⟨⟨false,74503369⟩,⟨false,74771205⟩⟩,
        ⟨⟨true,7237605⟩,⟨true,7202318⟩⟩, ⟨⟨false,731573⟩,⟨false,736276⟩⟩,
        ⟨⟨true,75424⟩,⟨true,74700⟩⟩, ⟨⟨false,7743⟩,⟨false,7948⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2068392921510⟩,⟨false,2068638839469⟩⟩,
        ⟨⟨true,94770618825⟩,⟨true,94663850169⟩⟩, ⟨⟨false,9099738712⟩,⟨false,9114953238⟩⟩,
        ⟨⟨true,763674195⟩,⟨true,761637262⟩⟩, ⟨⟨false,74870451⟩,⟨false,75140010⟩⟩,
        ⟨⟨true,7275352⟩,⟨true,7239838⟩⟩, ⟨⟨false,735484⟩,⟨false,740219⟩⟩,
        ⟨⟨true,75838⟩,⟨true,75114⟩⟩, ⟨⟨false,7786⟩,⟨false,7992⟩⟩, ⟨⟨true,905⟩,⟨true,755⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317775067088⟩,⟨false,2318080215351⟩⟩, [
        ⟨⟨false,2312297711855⟩,⟨false,2312606994218⟩⟩,
        ⟨⟨true,73321824435⟩,⟨true,73200280442⟩⟩, ⟨⟨false,10919340824⟩,⟨false,10936410224⟩⟩,
        ⟨⟨true,590395845⟩,⟨true,588127038⟩⟩, ⟨⟨false,90505187⟩,⟨false,90810100⟩⟩,
        ⟨⟨true,5685820⟩,⟨true,5645189⟩⟩, ⟨⟨false,885629⟩,⟨false,891098⟩⟩,
        ⟨⟨true,59839⟩,⟨true,58987⟩⟩, ⟨⟨false,9330⟩,⟨false,9587⟩⟩, ⟨⟨true,758⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2317775067088⟩,⟨false,2318080215351⟩⟩,
        ⟨⟨true,73617325782⟩,⟨true,73495459290⟩⟩, ⟨⟨false,10964744200⟩,⟨false,10981886951⟩⟩,
        ⟨⟨true,593242468⟩,⟨true,590960790⟩⟩, ⟨⟨false,90949581⟩,⟨false,91256436⟩⟩,
        ⟨⟨true,5715735⟩,⟨true,5674846⟩⟩, ⟨⟨false,890345⟩,⟨false,895850⟩⟩,
        ⟨⟨true,60169⟩,⟨true,59314⟩⟩, ⟨⟨false,9380⟩,⟨false,9641⟩⟩, ⟨⟨true,760⟩,⟨true,562⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1996253152854⟩,⟨false,1996916025439⟩⟩, [
        ⟨⟨false,1987601277925⟩,⟨false,1988259779005⟩⟩,
        ⟨⟨true,182480301278⟩,⟨true,182303622094⟩⟩,
        ⟨⟨false,17250455640⟩,⟨false,17282065166⟩⟩, ⟨⟨true,1681895256⟩,⟨true,1677031015⟩⟩,
        ⟨⟨false,166808661⟩,⟨false,167503481⟩⟩, ⟨⟨true,17006791⟩,⟨true,16911579⟩⟩,
        ⟨⟨false,1741829⟩,⟨false,1754576⟩⟩, ⟨⟨true,183449⟩,⟨true,181745⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19407⟩⟩, ⟨⟨true,2089⟩,⟨true,2021⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1996253152854⟩,⟨false,1996916025439⟩⟩,
        ⟨⟨true,183322802738⟩,⟨true,183144830930⟩⟩,
        ⟨⟨false,17334137710⟩,⟨false,17365976988⟩⟩, ⟨⟨true,1690415252⟩,⟨true,1685515933⟩⟩,
        ⟨⟨false,167682684⟩,⟨false,168382493⟩⟩, ⟨⟨true,17098683⟩,⟨true,17002795⟩⟩,
        ⟨⟨false,1751454⟩,⟨false,1764289⟩⟩, ⟨⟨true,184485⟩,⟨true,182772⟩⟩,
        ⟨⟨false,19266⟩,⟨false,19519⟩⟩, ⟨⟨true,2101⟩,⟨true,2032⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2884777978192⟩,⟨false,2885691225641⟩⟩, [
        ⟨⟨false,2875484111061⟩,⟨false,2876391849886⟩⟩,
        ⟨⟨true,212940781083⟩,⟨true,212699094931⟩⟩,
        ⟨⟨false,18531687825⟩,⟨false,18569632536⟩⟩, ⟨⟨true,1741494105⟩,⟨true,1736140776⟩⟩,
        ⟨⟨false,169676918⟩,⟨false,170407530⟩⟩, ⟨⟨true,17153117⟩,⟨true,17055333⟩⟩,
        ⟨⟨false,1749184⟩,⟨false,1762143⟩⟩, ⟨⟨true,183869⟩,⟨true,182110⟩⟩,
        ⟨⟨false,19156⟩,⟨false,19456⟩⟩, ⟨⟨true,2121⟩,⟨true,2005⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2884777978192⟩,⟨false,2885691225641⟩⟩,
        ⟨⟨true,213813050145⟩,⟨true,213569926715⟩⟩,
        ⟨⟨false,18616807647⟩,⟨false,18654994621⟩⟩, ⟨⟨true,1750087157⟩,⟨true,1744697777⟩⟩,
        ⟨⟨false,170554639⟩,⟨false,171290308⟩⟩, ⟨⟨true,17245208⟩,⟨true,17146742⟩⟩,
        ⟨⟨false,1758820⟩,⟨false,1771867⟩⟩, ⟨⟨true,184905⟩,⟨true,183139⟩⟩,
        ⟨⟨false,19267⟩,⟨false,19568⟩⟩, ⟨⟨true,2133⟩,⟨true,2016⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3236079368913⟩,⟨false,3237111642563⟩⟩, [
        ⟨⟨false,3226635801319⟩,⟨false,3227662734122⟩⟩,
        ⟨⟨true,204527386073⟩,⟨true,204263301475⟩⟩,
        ⟨⟨false,18830280863⟩,⟨false,18869226896⟩⟩, ⟨⟨true,1729135842⟩,⟨true,1723716850⟩⟩,
        ⟨⟨false,170232265⟩,⟨false,170967696⟩⟩, ⟨⟨true,17126877⟩,⟨true,17028715⟩⟩,
        ⟨⟨false,1750450⟩,⟨false,1763472⟩⟩, ⟨⟨true,183823⟩,⟨true,182016⟩⟩,
        ⟨⟨false,19141⟩,⟨false,19489⟩⟩, ⟨⟨true,2137⟩,⟨true,1973⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3236079368913⟩,⟨false,3237111642563⟩⟩,
        ⟨⟨true,205393445932⟩,⟨true,205127944765⟩⟩,
        ⟨⟨false,18915680069⟩,⟨false,18954867679⟩⟩, ⟨⟨true,1737715713⟩,⟨true,1732260585⟩⟩,
        ⟨⟨false,171110631⟩,⟨false,171851126⟩⟩, ⟨⟨true,17218936⟩,⟨true,17120090⟩⟩,
        ⟨⟨false,1760088⟩,⟨false,1773197⟩⟩, ⟨⟨true,184859⟩,⟨true,183045⟩⟩,
        ⟨⟨false,19252⟩,⟨false,19601⟩⟩, ⟨⟨true,2149⟩,⟨true,1984⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3359456024893⟩,⟨false,3360555026578⟩⟩, [
        ⟨⟨false,3349570925269⟩,⟨false,3350664973372⟩⟩,
        ⟨⟨true,194328539215⟩,⟨true,194057053145⟩⟩,
        ⟨⟨false,19710559791⟩,⟨false,19750626205⟩⟩, ⟨⟨true,1650192450⟩,⟨true,1644648593⟩⟩,
        ⟨⟨false,177564028⟩,⟨false,178314712⟩⟩, ⟨⟨true,16424615⟩,⟨true,16324289⟩⟩,
        ⟨⟨false,1819519⟩,⟨false,1832870⟩⟩, ⟨⟨true,176890⟩,⟨true,175010⟩⟩,
        ⟨⟨false,19831⟩,⟨false,20229⟩⟩, ⟨⟨true,2086⟩,⟨true,1873⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3359456024893⟩,⟨false,3360555026578⟩⟩,
        ⟨⟨true,195155004938⟩,⟨true,194882108633⟩⟩,
        ⟨⟨false,19799637610⟩,⟨false,19839945100⟩⟩, ⟨⟨true,1658419760⟩,⟨true,1652839801⟩⟩,
        ⟨⟨false,178477082⟩,⟨false,179232861⟩⟩, ⟨⟨true,16513186⟩,⟨true,16412161⟩⟩,
        ⟨⟨false,1829516⟩,⟨false,1842953⟩⟩, ⟨⟨true,177889⟩,⟨true,176000⟩⟩,
        ⟨⟨false,19945⟩,⟨false,20345⟩⟩, ⟨⟨true,2097⟩,⟨true,1884⟩⟩,
        ⟨⟨false,153⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,738734374912⟩,⟨false,747324309504⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,738734374912⟩,⟨false,747324309504⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z70B0
