import Discharge.CalEarly.P1Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z13B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z13D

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

private def midA : Iv := ⟨⟨false,7125820324857⟩,⟨false,7129082298589⟩⟩
private def halfA : Iv := ⟨⟨false,3664382899378⟩,⟨false,3664422797569⟩⟩
private def midB : Iv := ⟨⟨false,14584451545340⟩,⟨false,14587831679579⟩⟩
private def halfB : Iv := ⟨⟨false,3794248321100⟩,⟨false,3794326583425⟩⟩
private def midDiff : Iv := ⟨⟨true,7458749380990⟩,⟨true,7458631220480⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704615430983⟩,⟨true,3704553327901⟩⟩,
    ⟨⟨false,128639545025⟩,⟨false,128639638276⟩⟩, ⟨⟨false,428673864⟩,⟨false,428858069⟩⟩,
    ⟨⟨true,20324517⟩,⟨true,20322475⟩⟩, ⟨⟨true,477658⟩,⟨true,477480⟩⟩,
    ⟨⟨false,24002⟩,⟨false,24011⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704549812045⟩,⟨false,3704619002189⟩⟩,
    ⟨⟨false,129383284700⟩,⟨false,129383991457⟩⟩, ⟨⟨false,813640596⟩,⟨false,813800077⟩⟩,
    ⟨⟨true,15769268⟩,⟨true,15767588⟩⟩, ⟨⟨true,770362⟩,⟨true,770253⟩⟩,
    ⟨⟨false,15076⟩,⟨false,15083⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,925924848464⟩,⟨false,926223252101⟩⟩, [
        ⟨⟨false,922141182317⟩,⟨false,922444761717⟩⟩,
        ⟨⟨true,82040967588⟩,⟨true,81954325628⟩⟩, ⟨⟨false,7537037459⟩,⟨false,7552377449⟩⟩,
        ⟨⟨true,716795981⟩,⟨true,714503350⟩⟩, ⟨⟨false,69526328⟩,⟨false,69843867⟩⟩,
        ⟨⟨true,6958283⟩,⟨true,6915994⟩⟩, ⟨⟨false,700663⟩,⟨false,706194⟩⟩,
        ⟨⟨true,72792⟩,⟨true,72058⟩⟩, ⟨⟨false,7489⟩,⟨false,7613⟩⟩, ⟨⟨true,823⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925924848464⟩,⟨false,926223252101⟩⟩,
        ⟨⟨true,82399791047⟩,⟨true,82312888730⟩⟩, ⟨⟨false,7571931928⟩,⟨false,7587344183⟩⟩,
        ⟨⟨true,720279827⟩,⟨true,717974773⟩⟩, ⟨⟨false,69878064⟩,⟨false,70197449⟩⟩,
        ⟨⟨true,6994724⟩,⟨true,6952177⟩⟩, ⟨⟨false,704434⟩,⟨false,709998⟩⟩,
        ⟨⟨true,73194⟩,⟨true,72452⟩⟩, ⟨⟨false,7530⟩,⟨false,7657⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1599653651485⟩,⟨false,1600031799890⟩⟩, [
        ⟨⟨false,1595444333110⟩,⟨false,1595828199238⟩⟩,
        ⟨⟨true,103183371409⟩,⟨true,103045875882⟩⟩, ⟨⟨false,8385023445⟩,⟨false,8405014171⟩⟩,
        ⟨⟨true,755011501⟩,⟨true,752380424⟩⟩, ⟨⟨false,71318904⟩,⟨false,71660160⟩⟩,
        ⟨⟨true,7047932⟩,⟨true,7003982⟩⟩, ⟨⟨false,705074⟩,⟨false,710756⟩⟩,
        ⟨⟨true,73052⟩,⟨true,72267⟩⟩, ⟨⟨false,7482⟩,⟨false,7654⟩⟩, ⟨⟨true,855⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1599653651485⟩,⟨false,1600031799890⟩⟩,
        ⟨⟨true,103561260092⟩,⟨true,103423442193⟩⟩, ⟨⟨false,8420817369⟩,⟨false,8440887001⟩⟩,
        ⟨⟨true,758540051⟩,⟨true,755896018⟩⟩, ⟨⟨false,71672861⟩,⟨false,72016008⟩⟩,
        ⟨⟨true,7084489⟩,⟨true,7040279⟩⟩, ⟨⟨false,708852⟩,⟨false,714566⟩⟩,
        ⟨⟨true,73454⟩,⟨true,72661⟩⟩, ⟨⟨false,7523⟩,⟨false,7698⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2038738345046⟩,⟨false,2039175940031⟩⟩, [
        ⟨⟨false,2034311679569⟩,⟨false,2034755371549⟩⟩,
        ⟨⟨true,91526912982⟩,⟨true,91355227309⟩⟩, ⟨⟨false,8818124758⟩,⟨false,8840119704⟩⟩,
        ⟨⟨true,736604165⟩,⟨true,733832118⟩⟩, ⟨⟨false,72160137⟩,⟨false,72511132⟩⟩,
        ⟨⟨true,7007727⟩,⟨true,6963084⟩⟩, ⟨⟨false,707038⟩,⟨false,712804⟩⟩,
        ⟨⟨true,72972⟩,⟨true,72139⟩⟩, ⟨⟨false,7469⟩,⟨false,7689⟩⟩, ⟨⟨true,871⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2038738345046⟩,⟨false,2039175940031⟩⟩,
        ⟨⟨true,91895537298⟩,⟨true,91723570064⟩⟩, ⟨⟨false,8854340981⟩,⟨false,8876416841⟩⟩,
        ⟨⟨true,740112515⟩,⟨true,737327339⟩⟩, ⟨⟨false,72515086⟩,⟨false,72867991⟩⟩,
        ⟨⟨true,7044235⟩,⟨true,6999329⟩⟩, ⟨⟨false,710819⟩,⟨false,716617⟩⟩,
        ⟨⟨true,73374⟩,⟨true,72533⟩⟩, ⟨⟨false,7510⟩,⟨false,7733⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2295046355365⟩,⟨false,2295580850460⟩⟩, [
        ⟨⟨false,2289660100380⟩,⟨false,2290201774634⟩⟩,
        ⟨⟨true,69852054345⟩,⟨true,69654805695⟩⟩, ⟨⟨false,10730376295⟩,⟨false,10755782630⟩⟩,
        ⟨⟨true,561755917⟩,⟨true,558552503⟩⟩, ⟨⟨false,88663699⟩,⟨false,89074318⟩⟩,
        ⟨⟨true,5406347⟩,⟨true,5353711⟩⟩, ⟨⟨false,866091⟩,⟨false,872930⟩⟩,
        ⟨⟨true,56874⟩,⟨true,55874⟩⟩, ⟨⟨false,9108⟩,⟨false,9386⟩⟩, ⟨⟨true,722⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295046355365⟩,⟨false,2295580850460⟩⟩,
        ⟨⟨true,70132923274⟩,⟨true,69935437993⟩⟩, ⟨⟨false,10774880969⟩,⟨false,10800364645⟩⟩,
        ⟨⟨true,564460186⟩,⟨true,561242382⟩⟩, ⟨⟨false,89098509⟩,⟨false,89511320⟩⟩,
        ⟨⟨true,5434763⟩,⟨true,5381826⟩⟩, ⟨⟨false,870709⟩,⟨false,877578⟩⟩,
        ⟨⟨true,57190⟩,⟨true,56183⟩⟩, ⟨⟨false,9160⟩,⟨false,9436⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1931508485016⟩,⟨false,1932477082791⟩⟩, [
        ⟨⟨false,1923155765986⟩,⟨false,1924124799184⟩⟩,
        ⟨⟨true,176387763705⟩,⟨true,176121057053⟩⟩,
        ⟨⟨false,16641987650⟩,⟨false,16687387280⟩⟩, ⟨⟨true,1622499750⟩,⟨true,1615826867⟩⟩,
        ⟨⟨false,160538353⟩,⟨false,161456014⟩⟩, ⟨⟨true,16381153⟩,⟨true,16259297⟩⟩,
        ⟨⟨false,1673110⟩,⟨false,1688989⟩⟩, ⟨⟨true,176493⟩,⟨true,174429⟩⟩,
        ⟨⟨false,18371⟩,⟨false,18663⟩⟩, ⟨⟨true,2010⟩,⟨true,1934⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1931508485016⟩,⟨false,1932477082791⟩⟩,
        ⟨⟨true,177199935843⟩,⟨true,176932134475⟩⟩,
        ⟨⟨false,16722579406⟩,⟨false,16768213564⟩⟩, ⟨⟨true,1630700750⟩,⟨true,1623990016⟩⟩,
        ⟨⟨false,161378447⟩,⟨false,162301602⟩⟩, ⟨⟨true,16469510⟩,⟨true,16346899⟩⟩,
        ⟨⟨false,1682343⟩,⟨false,1698322⟩⟩, ⟨⟨true,177491⟩,⟨true,175411⟩⟩,
        ⟨⟨false,18474⟩,⟨false,18774⟩⟩, ⟨⟨true,2020⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2809289125260⟩,⟨false,2810551923268⟩⟩, [
        ⟨⟨false,2800304897531⟩,⟨false,2801568004811⟩⟩,
        ⟨⟨true,206398114176⟩,⟨true,206035895820⟩⟩,
        ⟨⟨false,17900255981⟩,⟨false,17953990825⟩⟩, ⟨⟨true,1681071908⟩,⟨true,1673787193⟩⟩,
        ⟨⟨false,163347292⟩,⟨false,164308099⟩⟩, ⟨⟨true,16524787⟩,⟨true,16399924⟩⟩,
        ⟨⟨false,1680295⟩,⟨false,1696418⟩⟩, ⟨⟨true,176907⟩,⟨true,174786⟩⟩,
        ⟨⟨false,18372⟩,⟨false,18712⟩⟩, ⟨⟨true,2042⟩,⟨true,1918⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2809289125260⟩,⟨false,2810551923268⟩⟩,
        ⟨⟨true,207239498001⟩,⟨true,206876063216⟩⟩,
        ⟨⟨false,17982257742⟩,⟨false,18036239431⟩⟩, ⟨⟨true,1689344517⟩,⟨true,1682020961⟩⟩,
        ⟨⟨false,164191003⟩,⟨false,165157382⟩⟩, ⟨⟨true,16613340⟩,⟨true,16487714⟩⟩,
        ⟨⟨false,1689538⟩,⟨false,1705758⟩⟩, ⟨⟨true,177905⟩,⟨true,175768⟩⟩,
        ⟨⟨false,18475⟩,⟨false,18823⟩⟩, ⟨⟨true,2052⟩,⟨true,1928⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3163778833591⟩,⟨false,3165174098641⟩⟩, [
        ⟨⟨false,3154642621728⟩,⟨false,3156038640136⟩⟩,
        ⟨⟨true,197883692942⟩,⟨true,197486373992⟩⟩,
        ⟨⟨false,18202830214⟩,⟨false,18258181902⟩⟩, ⟨⟨true,1668543786⟩,⟨true,1661159946⟩⟩,
        ⟨⟨false,163910253⟩,⟨false,164877744⟩⟩, ⟨⟨true,16498192⟩,⟨true,16372850⟩⟩,
        ⟨⟨false,1681579⟩,⟨false,1697772⟩⟩, ⟨⟨true,176861⟩,⟨true,174692⟩⟩,
        ⟨⟨false,18357⟩,⟨false,18745⟩⟩, ⟨⟨true,2058⟩,⟨true,1886⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3163778833591⟩,⟨false,3165174098641⟩⟩,
        ⟨⟨true,198718771695⟩,⟨true,198320262101⟩⟩,
        ⟨⟨false,18285115529⟩,⟨false,18340713582⟩⟩, ⟨⟨true,1676803021⟩,⟨true,1669380239⟩⟩,
        ⟨⟨false,164754624⟩,⟨false,165727687⟩⟩, ⟨⟨true,16586713⟩,⟨true,16460607⟩⟩,
        ⟨⟨false,1690823⟩,⟨false,1707113⟩⟩, ⟨⟨true,177859⟩,⟨true,175674⟩⟩,
        ⟨⟨false,18460⟩,⟨false,18856⟩⟩, ⟨⟨true,2068⟩,⟨true,1896⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3290990958368⟩,⟨false,3292473997817⟩⟩, [
        ⟨⟨false,3281398796760⟩,⟨false,3282883265674⟩⟩,
        ⟨⟨true,187364057349⟩,⟨true,186952900682⟩⟩,
        ⟨⟨false,19111137109⟩,⟨false,19168524565⟩⟩, ⟨⟨true,1587061012⟩,⟨true,1579440368⟩⟩,
        ⟨⟨false,171479462⟩,⟨false,172475362⟩⟩, ⟨⟨true,15773124⟩,⟨true,15644086⟩⟩,
        ⟨⟨false,1752888⟩,⟨false,1769588⟩⟩, ⟨⟨true,169704⟩,⟨true,167442⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19510⟩⟩, ⟨⟨true,2004⟩,⟨true,1784⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3290990958368⟩,⟨false,3292473997817⟩⟩,
        ⟨⟨true,188158237936⟩,⟨true,187745903814⟩⟩,
        ⟨⟨false,19197223011⟩,⟨false,19254856983⟩⟩, ⟨⟨true,1594955963⟩,⟨true,1587296228⟩⟩,
        ⟨⟨false,172359667⟩,⟨false,173361222⟩⟩, ⟨⟨true,15858039⟩,⟨true,15728224⟩⟩,
        ⟨⟨false,1762503⟩,⟨false,1779299⟩⟩, ⟨⟨true,170660⟩,⟨true,168383⟩⟩,
        ⟨⟨false,19178⟩,⟨false,19625⟩⟩, ⟨⟨true,2014⟩,⟨true,1794⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,858993459200⟩,⟨true,841813590016⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,858993459200⟩,⟨true,841813590016⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z13B0
