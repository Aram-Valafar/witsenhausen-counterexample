import Discharge.CalEarly.P2Z81D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z81B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z81D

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

private def midA : Iv := ⟨⟨false,14875854212973⟩,⟨false,14877933753650⟩⟩
private def halfA : Iv := ⟨⟨false,3800924760032⟩,⟨false,3800972792542⟩⟩
private def midB : Iv := ⟨⟨false,22692096472036⟩,⟨false,22694292236781⟩⟩
private def halfB : Iv := ⟨⟨false,4015317499026⟩,⟨false,4015385690593⟩⟩
private def midDiff : Iv := ⟨⟨true,7816358483133⟩,⟨true,7816242259060⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893103034949⟩,⟨true,3893039646185⟩⟩,
    ⟨⟨false,129442484316⟩,⟨false,129442916284⟩⟩, ⟨⟨false,827378894⟩,⟨false,827476983⟩⟩,
    ⟨⟨true,15627098⟩,⟨true,15626067⟩⟩, ⟨⟨true,779216⟩,⟨true,779148⟩⟩,
    ⟨⟨false,14838⟩,⟨false,14844⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893041269867⟩,⟨false,3893101443720⟩⟩,
    ⟨⟨false,132051247338⟩,⟨false,132052245612⟩⟩, ⟨⟨false,1180068571⟩,⟨false,1180166453⟩⟩,
    ⟨⟨true,13613155⟩,⟨true,13613015⟩⟩, ⟨⟨true,1048140⟩,⟨true,1048041⟩⟩,
    ⟨⟨false,10891⟩,⟨false,10896⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1181460745331⟩,⟨false,1181797998932⟩⟩, [
        ⟨⟨false,1175107840657⟩,⟨false,1175449228405⟩⟩,
        ⟨⟨true,121681343511⟩,⟨true,121569598773⟩⟩,
        ⟨⟨false,12656557717⟩,⟨false,12676707691⟩⟩, ⟨⟨true,1328837514⟩,⟨true,1325776124⟩⟩,
        ⟨⟨false,139699033⟩,⟨false,140128005⟩⟩, ⟨⟨true,14861336⟩,⟨true,14803916⟩⟩,
        ⟨⟨false,1577243⟩,⟨false,1584735⟩⟩, ⟨⟨true,169872⟩,⟨true,168890⟩⟩,
        ⟨⟨false,18160⟩,⟨false,18312⟩⟩, ⟨⟨true,2001⟩,⟨true,1943⟩⟩,
        ⟨⟨false,188⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1181460745331⟩,⟨false,1181797998932⟩⟩,
        ⟨⟨true,122346877919⟩,⟨true,122235085799⟩⟩,
        ⟨⟨false,12726683149⟩,⟨false,12746891680⟩⟩, ⟨⟨true,1336281130⟩,⟨true,1333207547⟩⟩,
        ⟨⟨false,140490822⟩,⟨false,140921770⟩⟩, ⟨⟨true,14946418⟩,⟨true,14888709⟩⟩,
        ⟨⟨false,1586368⟩,⟨false,1593895⟩⟩, ⟨⟨true,170867⟩,⟨true,169876⟩⟩,
        ⟨⟨false,18265⟩,⟨false,18419⟩⟩, ⟨⟨true,2014⟩,⟨true,1954⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1991725884107⟩,⟨false,1992242826598⟩⟩, [
        ⟨⟨false,1983085306798⟩,⟨false,1983608723919⟩⟩,
        ⟨⟨true,182086725818⟩,⟨true,181908428216⟩⟩,
        ⟨⟨false,17218099406⟩,⟨false,17247647214⟩⟩, ⟨⟨true,1678794007⟩,⟨true,1674652549⟩⟩,
        ⟨⟨false,166673789⟩,⟨false,167216342⟩⟩, ⟨⟨true,16979523⟩,⟨true,16910689⟩⟩,
        ⟨⟨false,1743302⟩,⟨false,1751932⟩⟩, ⟨⟨true,183196⟩,⟨true,182077⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19402⟩⟩, ⟨⟨true,2110⟩,⟨true,2003⟩⟩,
        ⟨⟨false,174⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1991725884107⟩,⟨false,1992242826598⟩⟩,
        ⟨⟨true,182927235242⟩,⟨true,182748885101⟩⟩,
        ⟨⟨false,17301753645⟩,⟨false,17331375612⟩⟩, ⟨⟨true,1687296760⟩,⟨true,1683140626⟩⟩,
        ⟨⟨false,167548877⟩,⟨false,168093699⟩⟩, ⟨⟨true,17071260⟩,⟨true,17002105⟩⟩,
        ⟨⟨false,1752956⟩,⟨false,1761626⟩⟩, ⟨⟨true,184236⟩,⟨true,183105⟩⟩,
        ⟨⟨false,19304⟩,⟨false,19512⟩⟩, ⟨⟨true,2123⟩,⟨true,2014⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2531102038925⟩,⟨false,2531704562403⟩⟩, [
        ⟨⟨false,2521878200148⟩,⟨false,2522488196065⟩⟩,
        ⟨⟨true,206751348614⟩,⟨true,206533461082⟩⟩,
        ⟨⟨false,18381039890⟩,⟨false,18414343443⟩⟩, ⟨⟨true,1735606956⟩,⟨true,1731182002⟩⟩,
        ⟨⟨false,169490489⟩,⟨false,170052686⟩⟩, ⟨⟨true,17124148⟩,⟨true,17053975⟩⟩,
        ⟨⟨false,1750704⟩,⟨false,1759451⟩⟩, ⟨⟨true,183615⟩,⟨true,182444⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19450⟩⟩, ⟨⟨true,2142⟩,⟨true,1987⟩⟩,
        ⟨⟨false,158⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2531102038925⟩,⟨false,2531704562403⟩⟩,
        ⟨⟨true,207620213836⟩,⟨true,207402269285⟩⟩,
        ⟨⟨false,18466106794⟩,⟨false,18499487551⟩⟩, ⟨⟨true,1744181888⟩,⟨true,1739741950⟩⟩,
        ⟨⟨false,170369297⟩,⟨false,170933789⟩⟩, ⟨⟨true,17216079⟩,⟨true,17145586⟩⟩,
        ⟨⟨false,1760368⟩,⟨false,1769155⟩⟩, ⟨⟨true,184656⟩,⟨true,183472⟩⟩,
        ⟨⟨false,19304⟩,⟨false,19560⟩⟩, ⟨⟨true,2155⟩,⟨true,1998⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2879610257713⟩,⟨false,2880246292926⟩⟩, [
        ⟨⟨false,2870326180197⟩,⟨false,2870969874194⟩⟩,
        ⟨⟨true,212536355005⟩,⟨true,212294664921⟩⟩,
        ⟨⟨false,18500821635⟩,⟨false,18535110122⟩⟩, ⟨⟨true,1738400143⟩,⟨true,1733940169⟩⟩,
        ⟨⟨false,169557673⟩,⟨false,170121111⟩⟩, ⟨⟨true,17125908⟩,⟨true,17055656⟩⟩,
        ⟨⟨false,1750727⟩,⟨false,1759524⟩⟩, ⟨⟨true,183647⟩,⟨true,182428⟩⟩,
        ⟨⟨false,19180⟩,⟨false,19482⟩⟩, ⟨⟨true,2174⟩,⟨true,1971⟩⟩,
        ⟨⟨false,142⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2879610257713⟩,⟨false,2880246292926⟩⟩,
        ⟨⟨true,213406609677⟩,⟨true,213164859760⟩⟩,
        ⟨⟨false,18585922322⟩,⟨false,18620288261⟩⟩, ⟨⟨true,1746975938⟩,⟨true,1742500970⟩⟩,
        ⟨⟨false,170436504⟩,⟨false,171002236⟩⟩, ⟨⟨true,17217839⟩,⟨true,17147267⟩⟩,
        ⟨⟨false,1760391⟩,⟨false,1769228⟩⟩, ⟨⟨true,184688⟩,⟨true,183456⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19592⟩⟩, ⟨⟨true,2187⟩,⟨true,1982⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3098173276008⟩,⟨false,3098831165708⟩⟩, [
        ⟨⟨false,3088863435531⟩,⟨false,3089529110297⟩⟩,
        ⟨⟨true,209747717894⟩,⟨true,209491390834⟩⟩,
        ⟨⟨false,18552010920⟩,⟨false,18586707975⟩⟩, ⟨⟨true,1737326923⟩,⟨true,1732853923⟩⟩,
        ⟨⟨false,169581841⟩,⟨false,170145732⟩⟩, ⟨⟨true,17125356⟩,⟨true,17055048⟩⟩,
        ⟨⟨false,1750721⟩,⟨false,1759567⟩⟩, ⟨⟨true,183663⟩,⟨true,182396⟩⟩,
        ⟨⟨false,19164⟩,⟨false,19514⟩⟩, ⟨⟨true,2190⟩,⟨true,1939⟩⟩,
        ⟨⟨false,126⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3098173276008⟩,⟨false,3098831165708⟩⟩,
        ⟨⟨true,210617430962⟩,⟨true,210361047408⟩⟩,
        ⟨⟨false,18637123774⟩,⟨false,18671898342⟩⟩, ⟨⟨true,1745902431⟩,⟨true,1741414437⟩⟩,
        ⟨⟨false,170460679⟩,⟨false,171026864⟩⟩, ⟨⟨true,17217287⟩,⟨true,17146659⟩⟩,
        ⟨⟨false,1760385⟩,⟨false,1769271⟩⟩, ⟨⟨true,184704⟩,⟨true,183424⟩⟩,
        ⟨⟨false,19272⟩,⟨false,19624⟩⟩, ⟨⟨true,2203⟩,⟨true,1950⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3231212639060⟩,⟨false,3231894704035⟩⟩, [
        ⟨⟨false,3221778623308⟩,⟨false,3222468796242⟩⟩,
        ⟨⟨true,204124288907⟩,⟨true,203858719001⟩⟩,
        ⟨⟨false,18799552317⟩,⟨false,18834954709⟩⟩, ⟨⟨true,1726027309⟩,⟨true,1721505780⟩⟩,
        ⟨⟨false,170114471⟩,⟨false,170681616⟩⟩, ⟨⟨true,17099561⟩,⟨true,17029014⟩⟩,
        ⟨⟨false,1751978⟩,⟨false,1760884⟩⟩, ⟨⟨true,183622⟩,⟨true,182306⟩⟩,
        ⟨⟨false,19148⟩,⟨false,19546⟩⟩, ⟨⟨true,2206⟩,⟨true,1907⟩⟩,
        ⟨⟨false,110⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3231212639060⟩,⟨false,3231894704035⟩⟩,
        ⟨⟨true,204988332598⟩,⟨true,204722714617⟩⟩,
        ⟨⟨false,18884932538⟩,⟨false,18920412287⟩⟩, ⟨⟨true,1734589872⟩,⟨true,1730053310⟩⟩,
        ⟨⟨false,170993950⟩,⟨false,171563394⟩⟩, ⟨⟨true,17191457⟩,⟨true,17120590⟩⟩,
        ⟨⟨false,1761644⟩,⟨false,1770591⟩⟩, ⟨⟨true,184663⟩,⟨true,183334⟩⟩,
        ⟨⟨false,19256⟩,⟨false,19656⟩⟩, ⟨⟨true,2219⟩,⟨true,1918⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3309815802736⟩,⟨false,3310518682212⟩⟩, [
        ⟨⟨false,3300174885227⟩,⟨false,3300886183543⟩⟩,
        ⟨⟨true,198476889860⟩,⟨true,198205370194⟩⟩,
        ⟨⟨false,19212082497⟩,⟨false,19248260534⟩⟩, ⟨⟨true,1695475779⟩,⟨true,1690874643⟩⟩,
        ⟨⟨false,172406984⟩,⟨false,172982189⟩⟩, ⟨⟨true,16925387⟩,⟨true,16854014⟩⟩,
        ⟨⟨false,1765354⟩,⟨false,1774368⟩⟩, ⟨⟨true,182604⟩,⟨true,181237⟩⟩,
        ⟨⟨false,19207⟩,⟨false,19653⟩⟩, ⟨⟨true,2221⟩,⟨true,1874⟩⟩, ⟨⟨false,94⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3309815802736⟩,⟨false,3310518682212⟩⟩,
        ⟨⟨true,199325611464⟩,⟨true,199054052895⟩⟩,
        ⟨⟨false,19298612665⟩,⟨false,19334868068⟩⟩, ⟨⟨true,1703950950⟩,⟨true,1699334714⟩⟩,
        ⟨⟨false,173293181⟩,⟨false,173870702⟩⟩, ⟨⟨true,17016760⟩,⟨true,16945068⟩⟩,
        ⟨⟨false,1775061⟩,⟨false,1784118⟩⟩, ⟨⟨true,183642⟩,⟨true,182258⟩⟩,
        ⟨⟨false,19315⟩,⟨false,19763⟩⟩, ⟨⟨true,2234⟩,⟨true,1885⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3354892930641⟩,⟨false,3355611553878⟩⟩, [
        ⟨⟨false,3345016474105⟩,⟨false,3345743738546⟩⟩,
        ⟨⟨true,193905796468⟩,⟨true,193630407844⟩⟩,
        ⟨⟨false,19681327438⟩,⟨false,19718194048⟩⟩, ⟨⟨true,1646964012⟩,⟨true,1642264301⟩⟩,
        ⟨⟨false,177457308⟩,⟨false,178045453⟩⟩, ⟨⟨true,16396080⟩,⟨true,16322977⟩⟩,
        ⟨⟨false,1821184⟩,⟨false,1830447⟩⟩, ⟨⟨true,176697⟩,⟨true,175257⟩⟩,
        ⟨⟨false,19819⟩,⟨false,20313⟩⟩, ⟨⟨true,2176⟩,⟨true,1780⟩⟩, ⟨⟨false,79⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3354892930641⟩,⟨false,3355611553878⟩⟩,
        ⟨⟨true,194730167772⟩,⟨true,194454747024⟩⟩,
        ⟨⟨false,19770392692⟩,⟨false,19807337303⟩⟩, ⟨⟨true,1655173448⟩,⟨true,1650458449⟩⟩,
        ⟨⟨false,178371544⟩,⟨false,178962041⟩⟩, ⟨⟨true,16484474⟩,⟨true,16411048⟩⟩,
        ⟨⟨false,1831209⟩,⟨false,1840517⟩⟩, ⟨⟨true,177701⟩,⟨true,176244⟩⟩,
        ⟨⟨false,19928⟩,⟨false,20428⟩⟩, ⟨⟨true,2188⟩,⟨true,1790⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3182294735988⟩,⟨false,3183658537166⟩⟩, [
        ⟨⟨false,3164351530144⟩,⟨false,3165721588159⟩⟩,
        ⟨⟨true,335659277464⟩,⟨true,335298622198⟩⟩,
        ⟨⟨false,35744950504⟩,⟨false,35807957171⟩⟩, ⟨⟨true,3842571849⟩,⟨true,3833011260⟩⟩,
        ⟨⟨false,413334623⟩,⟨false,414686525⟩⟩, ⟨⟨true,44994329⟩,⟨true,44810912⟩⟩,
        ⟨⟨false,4882728⟩,⟨false,4906978⟩⟩, ⟨⟨true,537740⟩,⟨true,534563⟩⟩,
        ⟨⟨false,58772⟩,⟨false,59211⟩⟩, ⟨⟨true,6562⟩,⟨true,6474⟩⟩,
        ⟨⟨false,696⟩,⟨false,750⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3182294735988⟩,⟨false,3183658537166⟩⟩,
        ⟨⟨true,337584164722⟩,⟨true,337222772845⟩⟩,
        ⟨⟨false,35952448727⟩,⟨false,36015695407⟩⟩, ⟨⟨true,3865112488⟩,⟨true,3855507504⟩⟩,
        ⟨⟨false,415785961⟩,⟨false,417144813⟩⟩, ⟨⟨true,45263719⟩,⟨true,45079307⟩⟩,
        ⟨⟨false,4912246⟩,⟨false,4936640⟩⟩, ⟨⟨true,541022⟩,⟨true,537826⟩⟩,
        ⟨⟨false,59135⟩,⟨false,59575⟩⟩, ⟨⟨true,6604⟩,⟨true,6513⟩⟩,
        ⟨⟨false,699⟩,⟨false,756⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4840475484447⟩,⟨false,4842432087992⟩⟩, [
        ⟨⟨false,4817578243794⟩,⟨false,4819544369354⟩⟩,
        ⟨⟨true,462866269000⟩,⟨true,462346349640⟩⟩,
        ⟨⟨false,45623290016⟩,⟨false,45708290044⟩⟩, ⟨⟨true,4621688072⟩,⟨true,4609581577⟩⟩,
        ⟨⟨false,475011189⟩,⟨false,476635094⟩⟩, ⟨⟨true,49966930⟩,⟨true,49755682⟩⟩,
        ⟨⟨false,5282568⟩,⟨false,5309618⟩⟩, ⟨⟨true,570612⟩,⟨true,567132⟩⟩,
        ⟨⟨false,61428⟩,⟨false,61932⟩⟩, ⟨⟨true,6809⟩,⟨true,6670⟩⟩,
        ⟨⟨false,693⟩,⟨false,795⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4840475484447⟩,⟨false,4842432087992⟩⟩,
        ⟨⟨true,465180775895⟩,⟨true,464659964440⟩⟩,
        ⟨⟨false,45861721033⟩,⟨false,45947008401⟩⟩, ⟨⟨true,4646715541⟩,⟨true,4634557860⟩⟩,
        ⟨⟨false,477663084⟩,⟨false,479294741⟩⟩, ⟨⟨true,50252751⟩,⟨true,50040422⟩⟩,
        ⟨⟨false,5313423⟩,⟨false,5340629⟩⟩, ⟨⟨true,574006⟩,⟨true,570509⟩⟩,
        ⟨⟨false,61800⟩,⟨false,62303⟩⟩, ⟨⟨true,6852⟩,⟨true,6710⟩⟩,
        ⟨⟨false,696⟩,⟨false,801⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5676236702283⟩,⟨false,5678433323681⟩⟩, [
        ⟨⟨false,5652367024038⟩,⟨false,5654574336390⟩⟩,
        ⟨⟨true,502553011404⟩,⟨true,501963837744⟩⟩,
        ⟨⟨false,47562457789⟩,⟨false,47654017169⟩⟩, ⟨⟨true,4719698461⟩,⟨true,4707086488⟩⟩,
        ⟨⟨false,480027318⟩,⟨false,481687140⟩⟩, ⟨⟨true,50232432⟩,⟨true,50018711⟩⟩,
        ⟨⟨false,5296570⟩,⟨false,5323810⟩⟩, ⟨⟨true,571402⟩,⟨true,567867⟩⟩,
        ⟨⟨false,61448⟩,⟨false,62000⟩⟩, ⟨⟨true,6841⟩,⟨true,6654⟩⟩,
        ⟨⟨false,677⟩,⟨false,827⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5676236702283⟩,⟨false,5678433323681⟩⟩,
        ⟨⟨true,504916445967⟩,⟨true,504326348485⟩⟩,
        ⟨⟨false,47803404295⟩,⟨false,47895257638⟩⟩, ⟨⟨true,4744858472⟩,⟨true,4732194685⟩⟩,
        ⟨⟨false,482686237⟩,⟨false,484353866⟩⟩, ⟨⟨true,50518639⟩,⟨true,50303827⟩⟩,
        ⟨⟨false,5327443⟩,⟨false,5354843⟩⟩, ⟨⟨true,574797⟩,⟨true,571247⟩⟩,
        ⟨⟨false,61820⟩,⟨false,62371⟩⟩, ⟨⟨true,6884⟩,⟨true,6694⟩⟩,
        ⟨⟨false,680⟩,⟨false,833⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6083702677482⟩,⟨false,6085987966867⟩⟩, [
        ⟨⟨false,6059753456324⟩,⟨false,6062049609188⟩⟩,
        ⟨⟨true,509831956779⟩,⟨true,509212741568⟩⟩,
        ⟨⟨false,47720695809⟩,⟨false,47813557563⟩⟩, ⟨⟨true,4723538565⟩,⟨true,4710878217⟩⟩,
        ⟨⟨false,480123024⟩,⟨false,481784611⟩⟩, ⟨⟨true,50235012⟩,⟨true,50021191⟩⟩,
        ⟨⟨false,5296617⟩,⟨false,5323905⟩⟩, ⟨⟨true,571434⟩,⟨true,567851⟩⟩,
        ⟨⟨false,61432⟩,⟨false,62032⟩⟩, ⟨⟨true,6873⟩,⟨true,6638⟩⟩,
        ⟨⟨false,661⟩,⟨false,859⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6083702677482⟩,⟨false,6085987966867⟩⟩,
        ⟨⟨true,512197302268⟩,⟨true,511577157909⟩⟩,
        ⟨⟨false,47961690423⟩,⟨false,48054846531⟩⟩, ⟨⟨true,4748699849⟩,⟨true,4735987671⟩⟩,
        ⟨⟨false,482781979⟩,⟨false,484451371⟩⟩, ⟨⟨true,50521222⟩,⟨true,50306309⟩⟩,
        ⟨⟨false,5327490⟩,⟨false,5354938⟩⟩, ⟨⟨true,574829⟩,⟨true,571231⟩⟩,
        ⟨⟨false,61804⟩,⟨false,62403⟩⟩, ⟨⟨true,6916⟩,⟨true,6678⟩⟩,
        ⟨⟨false,664⟩,⟨false,865⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6275853773630⟩,⟨false,6278182087911⟩⟩, [
        ⟨⟨false,6251883380234⟩,⟨false,6254222664891⟩⟩,
        ⟨⟨true,507512428692⟩,⟨true,506879957921⟩⟩,
        ⟨⟨false,47762765774⟩,⟨false,47855952792⟩⟩, ⟨⟨true,4722659078⟩,⟨true,4709988567⟩⟩,
        ⟨⟨false,480142871⟩,⟨false,481804820⟩⟩, ⟨⟨true,50234562⟩,⟨true,50020688⟩⟩,
        ⟨⟨false,5296609⟩,⟨false,5323945⟩⟩, ⟨⟨true,571451⟩,⟨true,567820⟩⟩,
        ⟨⟨false,61416⟩,⟨false,62064⟩⟩, ⟨⟨true,6890⟩,⟨true,6607⟩⟩,
        ⟨⟨false,645⟩,⟨false,891⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6275853773630⟩,⟨false,6278182087911⟩⟩,
        ⟨⟨true,509877330573⟩,⟨true,509243933190⟩⟩,
        ⟨⟨false,48003770403⟩,⟨false,48097251778⟩⟩, ⟨⟨true,4747820129⟩,⟨true,4735097780⟩⟩,
        ⟨⟨false,482801834⟩,⟨false,484471588⟩⟩, ⟨⟨true,50520772⟩,⟨true,50305805⟩⟩,
        ⟨⟨false,5327482⟩,⟨false,5354978⟩⟩, ⟨⟨true,574846⟩,⟨true,571200⟩⟩,
        ⟨⟨false,61788⟩,⟨false,62435⟩⟩, ⟨⟨true,6933⟩,⟨true,6647⟩⟩,
        ⟨⟨false,648⟩,⟨false,897⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6363499729240⟩,⟨false,6365856804444⟩⟩, [
        ⟨⟨false,6339447555882⟩,⟨false,6341815814799⟩⟩,
        ⟨⟨true,503810336898⟩,⟨true,503171831146⟩⟩,
        ⟨⟨false,47925787548⟩,⟨false,48019447134⟩⟩, ⟨⟨true,4715200664⟩,⟨true,4702500120⟩⟩,
        ⟨⟨false,480495918⟩,⟨false,482159880⟩⟩, ⟨⟨true,50217362⟩,⟨true,50003327⟩⟩,
        ⟨⟨false,5297448⟩,⟨false,5324837⟩⟩, ⟨⟨true,571431⟩,⟨true,567750⟩⟩,
        ⟨⟨false,61400⟩,⟨false,62096⟩⟩, ⟨⟨true,6906⟩,⟨true,6575⟩⟩,
        ⟨⟨false,629⟩,⟨false,923⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6363499729240⟩,⟨false,6365856804444⟩⟩,
        ⟨⟨true,506171497655⟩,⟨true,505532069800⟩⟩,
        ⟨⟨false,48166969358⟩,⟨false,48260923210⟩⟩, ⟨⟨true,4740353077⟩,⟨true,4727600681⟩⟩,
        ⟨⟨false,483155314⟩,⟨false,484827081⟩⟩, ⟨⟨true,50503550⟩,⟨true,50288421⟩⟩,
        ⟨⟨false,5328322⟩,⟨false,5355870⟩⟩, ⟨⟨true,574826⟩,⟨true,571130⟩⟩,
        ⟨⟨false,61772⟩,⟨false,62467⟩⟩, ⟨⟨true,6949⟩,⟨true,6615⟩⟩,
        ⟨⟨false,632⟩,⟨false,929⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6402170171613⟩,⟨false,6404544041472⟩⟩, [
        ⟨⟨false,6378014195619⟩,⟨false,6380399396495⟩⟩,
        ⟨⟨true,501004781762⟩,⟨true,500363410218⟩⟩,
        ⟨⟨false,48132756979⟩,⟨false,48226804868⟩⟩, ⟨⟨true,4699715756⟩,⟨true,4686974484⟩⟩,
        ⟨⟨false,481670458⟩,⟨false,483338345⟩⟩, ⟨⟨true,50127117⟩,⟨true,49912667⟩⟩,
        ⟨⟨false,5304448⟩,⟨false,5331921⟩⟩, ⟨⟨true,570900⟩,⟨true,567168⟩⟩,
        ⟨⟨false,61419⟩,⟨false,62163⟩⟩, ⟨⟨true,6922⟩,⟨true,6543⟩⟩,
        ⟨⟨false,613⟩,⟨false,955⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6402170171613⟩,⟨false,6404544041472⟩⟩,
        ⟨⟨true,503358176452⟩,⟨true,502715887039⟩⟩,
        ⟨⟨false,48374527860⟩,⟨false,48468870136⟩⟩, ⟨⟨true,4724822892⟩,⟨true,4712029730⟩⟩,
        ⟨⟨false,484333377⟩,⟨false,486009075⟩⟩, ⟨⟨true,50413027⟩,⟨true,50197484⟩⟩,
        ⟨⟨false,5335348⟩,⟨false,5362973⟩⟩, ⟨⟨true,574294⟩,⟨true,570547⟩⟩,
        ⟨⟨false,61791⟩,⟨false,62535⟩⟩, ⟨⟨true,6965⟩,⟨true,6583⟩⟩,
        ⟨⟨false,616⟩,⟨false,961⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6418673993980⟩,⟨false,6421056815108⟩⟩, [
        ⟨⟨false,6394429193986⟩,⟨false,6396823418187⟩⟩,
        ⟨⟨true,499306443761⟩,⟨true,498663496271⟩⟩,
        ⟨⟨false,48309712872⟩,⟨false,48404016513⟩⟩, ⟨⟨true,4681146697⟩,⟨true,4668367514⟩⟩,
        ⟨⟨false,483632965⟩,⟨false,485305951⟩⟩, ⟨⟨true,49918250⟩,⟨true,49703129⟩⟩,
        ⟨⟨false,5326812⟩,⟨false,5354408⟩⟩, ⟨⟨true,568510⟩,⟨true,564720⟩⟩,
        ⟨⟨false,61656⟩,⟨false,62450⟩⟩, ⟨⟨true,6918⟩,⟨true,6491⟩⟩,
        ⟨⟨false,597⟩,⟨false,987⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6418673993980⟩,⟨false,6421056815108⟩⟩,
        ⟨⟨true,501650516727⟩,⟨true,501006654412⟩⟩,
        ⟨⟨false,48552468905⟩,⟨false,48647067302⟩⟩, ⟨⟨true,4706148971⟩,⟨true,4693317812⟩⟩,
        ⟨⟨false,486307124⟩,⟨false,487987935⟩⟩, ⟨⟨true,50202946⟩,⟨true,49986732⟩⟩,
        ⟨⟨false,5357842⟩,⟨false,5385594⟩⟩, ⟨⟨true,571890⟩,⟨true,568084⟩⟩,
        ⟨⟨false,62030⟩,⟨false,62826⟩⟩, ⟨⟨true,6961⟩,⟨true,6531⟩⟩,
        ⟨⟨false,600⟩,⟨false,993⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,623761404219⟩,⟨false,634333631409⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,623761404219⟩,⟨false,634333631409⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z81B1
