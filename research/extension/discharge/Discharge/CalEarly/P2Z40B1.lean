import Discharge.CalEarly.P2Z40D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z40B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z40D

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

private def midA : Iv := ⟨⟨false,14705419354456⟩,⟨false,14707497937880⟩⟩
private def halfA : Iv := ⟨⟨false,3797006892466⟩,⟨false,3797054697490⟩⟩
private def midB : Iv := ⟨⟨false,22512168371221⟩,⟨false,22514362772738⟩⟩
private def halfB : Iv := ⟨⟨false,4009742124295⟩,⟨false,4009810137373⟩⟩
private def midDiff : Iv := ⟨⟨true,7806864834860⟩,⟨true,7806749016764⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888185860380⟩,⟨true,3888126143529⟩⟩,
    ⟨⟨false,129407543611⟩,⟨false,129407970356⟩⟩, ⟨⟨false,819352723⟩,⟨false,819450718⟩⟩,
    ⟨⟨true,15709695⟩,⟨true,15708673⟩⟩, ⟨⟨true,774021⟩,⟨true,773952⟩⟩,
    ⟨⟨false,14977⟩,⟨false,14983⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888125297268⟩,⟨false,3888186739119⟩⟩,
    ⟨⟨false,131969911514⟩,⟨false,131970904079⟩⟩, ⟨⟨false,1172051084⟩,⟨false,1172148878⟩⟩,
    ⟨⟨true,13622710⟩,⟨true,13622577⟩⟩, ⟨⟨true,1040485⟩,⟨true,1040386⟩⟩,
    ⟨⟨false,10956⟩,⟨false,10960⟩⟩, ⟨⟨false,1345⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1157822818055⟩,⟨false,1158150967876⟩⟩, [
        ⟨⟨false,1151601667157⟩,⟨false,1151933493609⟩⟩,
        ⟨⟨true,119201933252⟩,⟨true,119096696331⟩⟩,
        ⟨⟨false,12394889145⟩,⟨false,12413775080⟩⟩, ⟨⟨true,1300798404⟩,⟨true,1297932200⟩⟩,
        ⟨⟨false,136720199⟩,⟨false,137121844⟩⟩, ⟨⟨true,14537384⟩,⟨true,14483589⟩⟩,
        ⟨⟨false,1542629⟩,⟨false,1549653⟩⟩, ⟨⟨true,166057⟩,⟨true,165131⟩⟩,
        ⟨⟨false,17749⟩,⟨false,17893⟩⟩, ⟨⟨true,1957⟩,⟨true,1896⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1157822818055⟩,⟨false,1158150967876⟩⟩,
        ⟨⟨true,119853464806⟩,⟨true,119748164072⟩⟩,
        ⟨⟨false,12463514801⟩,⟨false,12482457633⟩⟩, ⟨⟨true,1308080206⟩,⟨true,1305202346⟩⟩,
        ⟨⟨false,137494565⟩,⟨false,137898081⟩⟩, ⟨⟨true,14620557⟩,⟨true,14566494⟩⟩,
        ⟨⟨false,1551546⟩,⟨false,1558608⟩⟩, ⟨⟨true,167024⟩,⟨true,166096⟩⟩,
        ⟨⟨false,17853⟩,⟨false,17999⟩⟩, ⟨⟨true,1969⟩,⟨true,1910⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1956363577226⟩,⟨false,1956867242563⟩⟩, [
        ⟨⟨false,1947890044031⟩,⟨false,1948399503339⟩⟩,
        ⟨⟨true,178703921754⟩,⟨true,178535983939⟩⟩,
        ⟨⟨false,16886464095⟩,⟨false,16914186083⟩⟩, ⟨⟨true,1645193901⟩,⟨true,1641311667⟩⟩,
        ⟨⟨false,163259029⟩,⟨false,163767640⟩⟩, ⟨⟨true,16620052⟩,⟨true,16555495⟩⟩,
        ⟨⟨false,1705875⟩,⟨false,1713977⟩⟩, ⟨⟨true,179147⟩,⟨true,178088⟩⟩,
        ⟨⟨false,18765⟩,⟨false,18964⟩⟩, ⟨⟨true,2066⟩,⟨true,1956⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1956363577226⟩,⟨false,1956867242563⟩⟩,
        ⟨⟨true,179527662644⟩,⟨true,179359649469⟩⟩,
        ⟨⟨false,16968398760⟩,⟨false,16996192895⟩⟩, ⟨⟨true,1653517167⟩,⟨true,1649620895⟩⟩,
        ⟨⟨false,164115277⟩,⟨false,164626041⟩⟩, ⟨⟨true,16709762⟩,⟨true,16644906⟩⟩,
        ⟨⟨false,1715313⟩,⟨false,1723459⟩⟩, ⟨⟨true,180156⟩,⟨true,179096⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19074⟩⟩, ⟨⟨true,2078⟩,⟨true,1970⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2490971530463⟩,⟨false,2491559000260⟩⟩, [
        ⟨⟨false,2481920694554⟩,⟨false,2482514868674⟩⟩,
        ⟨⟨true,203132930218⟩,⟨true,202927651138⟩⟩,
        ⟨⟨false,18037686017⟩,⟨false,18068956722⟩⟩, ⟨⟨true,1701390658⟩,⟨true,1697239896⟩⟩,
        ⟨⟨false,166044306⟩,⟨false,166571572⟩⟩, ⟨⟨true,16762940⟩,⟨true,16697115⟩⟩,
        ⟨⟨false,1713187⟩,⟨false,1721405⟩⟩, ⟨⟨true,179560⟩,⟨true,178450⟩⟩,
        ⟨⟨false,18765⟩,⟨false,19012⟩⟩, ⟨⟨true,2098⟩,⟨true,1940⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2490971530463⟩,⟨false,2491559000260⟩⟩,
        ⟨⟨true,203984723171⟩,⟨true,203779362600⟩⟩,
        ⟨⟨false,18121017405⟩,⟨false,18152363250⟩⟩, ⟨⟨true,1709785249⟩,⟨true,1705620154⟩⟩,
        ⟨⟨false,166904233⟩,⟨false,167433668⟩⟩, ⟨⟨true,16852847⟩,⟨true,16786720⟩⟩,
        ⟨⟨false,1722634⟩,⟨false,1730897⟩⟩, ⟨⟨true,180570⟩,⟨true,179459⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19122⟩⟩, ⟨⟨true,2110⟩,⟨true,1954⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2838393315582⟩,⟨false,2839013550598⟩⟩, [
        ⟨⟨false,2829282586745⟩,⟨false,2829909692933⟩⟩,
        ⟨⟨true,208890478795⟩,⟨true,208662684303⟩⟩,
        ⟨⟨false,18156817976⟩,⟨false,18189029157⟩⟩, ⟨⟨true,1704165522⟩,⟨true,1699981192⟩⟩,
        ⟨⟨false,166111037⟩,⟨false,166639500⟩⟩, ⟨⟨true,16764687⟩,⟨true,16698782⟩⟩,
        ⟨⟨false,1713210⟩,⟨false,1721477⟩⟩, ⟨⟨true,179592⟩,⟨true,178434⟩⟩,
        ⟨⟨false,18749⟩,⟨false,19044⟩⟩, ⟨⟨true,2130⟩,⟨true,1924⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2838393315582⟩,⟨false,2839013550598⟩⟩,
        ⟨⟨true,209743652482⟩,⟨true,209515773521⟩⟩,
        ⟨⟨false,18240182908⟩,⟨false,18272469480⟩⟩, ⟨⟨true,1712560973⟩,⟨true,1708362296⟩⟩,
        ⟨⟨false,166970988⟩,⟨false,167501619⟩⟩, ⟨⟨true,16854595⟩,⟨true,16788387⟩⟩,
        ⟨⟨false,1722657⟩,⟨false,1730969⟩⟩, ⟨⟨true,180602⟩,⟨true,179443⟩⟩,
        ⟨⟨false,18858⟩,⟨false,19154⟩⟩, ⟨⟨true,2142⟩,⟨true,1938⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3057546451908⟩,⟨false,3058188183735⟩⟩, [
        ⟨⟨false,3048409847798⟩,⟨false,3049058568013⟩⟩,
        ⟨⟨true,206090039760⟩,⟨true,205848322562⟩⟩,
        ⟨⟨false,18208249374⟩,⟨false,18240852217⟩⟩, ⟨⟨true,1703086879⟩,⟨true,1698889976⟩⟩,
        ⟨⟨false,166135330⟩,⟨false,166664236⟩⟩, ⟨⟨true,16764133⟩,⟨true,16698173⟩⟩,
        ⟨⟨false,1713204⟩,⟨false,1721520⟩⟩, ⟨⟨true,179608⟩,⟨true,178402⟩⟩,
        ⟨⟨false,18733⟩,⟨false,19076⟩⟩, ⟨⟨true,2146⟩,⟨true,1892⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3057546451908⟩,⟨false,3058188183735⟩⟩,
        ⟨⟨true,206942669280⟩,⟨true,206700870878⟩⟩,
        ⟨⟨false,18291626533⟩,⟨false,18324304829⟩⟩, ⟨⟨true,1711482042⟩,⟨true,1707270788⟩⟩,
        ⟨⟨false,166995289⟩,⟨false,167526361⟩⟩, ⟨⟨true,16854041⟩,⟨true,16787778⟩⟩,
        ⟨⟨false,1722651⟩,⟨false,1731012⟩⟩, ⟨⟨true,180618⟩,⟨true,179411⟩⟩,
        ⟨⟨false,18842⟩,⟨false,19186⟩⟩, ⟨⟨true,2158⟩,⟨true,1906⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3191731717514⟩,⟨false,3192397532679⟩⟩, [
        ⟨⟨false,3182469832824⟩,⟨false,3183142942728⟩⟩,
        ⟨⟨true,200416832043⟩,⟨true,200166248379⟩⟩,
        ⟨⟨false,18458032916⟩,⟨false,18491308659⟩⟩, ⟨⟨true,1691683137⟩,⟨true,1687439734⟩⟩,
        ⟨⟨false,166672927⟩,⟨false,167204970⟩⟩, ⟨⟨true,16738096⟩,⟨true,16671903⟩⟩,
        ⟨⟨false,1714474⟩,⟨false,1722848⟩⟩, ⟨⟨true,179566⟩,⟨true,178312⟩⟩,
        ⟨⟨false,18717⟩,⟨false,19108⟩⟩, ⟨⟨true,2162⟩,⟨true,1860⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3191731717514⟩,⟨false,3192397532679⟩⟩,
        ⟨⟨true,201263740755⟩,⟨true,201013083987⟩⟩,
        ⟨⟨false,18541679891⟩,⟨false,18575030939⟩⟩, ⟨⟨true,1700065230⟩,⟨true,1695807442⟩⟩,
        ⟨⟨false,167533533⟩,⟨false,168067746⟩⟩, ⟨⟨true,16827971⟩,⟨true,16761476⟩⟩,
        ⟨⟨false,1723924⟩,⟨false,1732341⟩⟩, ⟨⟨true,180576⟩,⟨true,179321⟩⟩,
        ⟨⟨false,18826⟩,⟨false,19218⟩⟩, ⟨⟨true,2174⟩,⟨true,1874⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3271484340902⟩,⟨false,3272171069191⟩⟩, [
        ⟨⟨false,3262012556876⟩,⟨false,3262706875987⟩⟩,
        ⟨⟨true,194686950484⟩,⟨true,194430598433⟩⟩,
        ⟨⟨false,18876578711⟩,⟨false,18910602193⟩⟩, ⟨⟨true,1660687129⟩,⟨true,1656367228⟩⟩,
        ⟨⟨false,168998684⟩,⟨false,169538493⟩⟩, ⟨⟨true,16561406⟩,⟨true,16494416⟩⟩,
        ⟨⟨false,1728042⟩,⟨false,1736524⟩⟩, ⟨⟨true,178534⟩,⟨true,177227⟩⟩,
        ⟨⟨false,18776⟩,⟨false,19216⟩⟩, ⟨⟨true,2177⟩,⟨true,1827⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3271484340902⟩,⟨false,3272171069191⟩⟩,
        ⟨⟨true,195518315604⟩,⟨true,195261899081⟩⟩,
        ⟨⟨false,18961392207⟩,⟨false,18995490995⟩⟩, ⟨⟨true,1668980579⟩,⟨true,1664646227⟩⟩,
        ⟨⟨false,169866101⟩,⟨false,170408100⟩⟩, ⟨⟨true,16650751⟩,⟨true,16583457⟩⟩,
        ⟨⟨false,1737533⟩,⟨false,1746058⟩⟩, ⟨⟨true,179541⟩,⟨true,178232⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19326⟩⟩, ⟨⟨true,2189⟩,⟨true,1841⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3317496020135⟩,⟨false,3318198683775⟩⟩, [
        ⟨⟨false,3307783897943⟩,⟨false,3308494363853⟩⟩,
        ⟨⟨true,190021744392⟩,⟨true,189761598791⟩⟩,
        ⟨⟨false,19355416275⟩,⟨false,19390110625⟩⟩, ⟨⟨true,1611190898⟩,⟨true,1606775344⟩⟩,
        ⟨⟨false,174150712⟩,⟨false,174703053⟩⟩, ⟨⟨true,16021523⟩,⟨true,15952855⟩⟩,
        ⟨⟨false,1784977⟩,⟨false,1793701⟩⟩, ⟨⟨true,172511⟩,⟨true,171132⟩⟩,
        ⟨⟨false,19397⟩,⟨false,19887⟩⟩, ⟨⟨true,2130⟩,⟨true,1732⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3317496020135⟩,⟨false,3318198683775⟩⟩,
        ⟨⟨true,190828266804⟩,⟨true,190568062677⟩⟩,
        ⟨⟨false,19442815745⟩,⟨false,19477586036⟩⟩, ⟨⟨true,1619213318⟩,⟨true,1614783137⟩⟩,
        ⟨⟨false,175046721⟩,⟨false,175601287⟩⟩, ⟨⟨true,16107836⟩,⟨true,16038855⟩⟩,
        ⟨⟨false,1794793⟩,⟨false,1803561⟩⟩, ⟨⟨true,173483⟩,⟨true,172102⟩⟩,
        ⟨⟨false,19510⟩,⟨false,20002⟩⟩, ⟨⟨true,2142⟩,⟨true,1746⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3105811964011⟩,⟨false,3107131004889⟩⟩, [
        ⟨⟨false,3088325044216⟩,⟨false,3089650675247⟩⟩,
        ⟨⟨true,327357160353⟩,⟨true,327003375479⟩⟩,
        ⟨⟨false,34835346941⟩,⟨false,34897313310⟩⟩, ⟨⟨true,3742197797⟩,⟨true,3732790363⟩⟩,
        ⟨⟨false,402241312⟩,⟨false,403571260⟩⟩, ⟨⟨true,43757959⟩,⟨true,43577622⟩⟩,
        ⟨⟨false,4745046⟩,⟨false,4768880⟩⟩, ⟨⟨true,522253⟩,⟨true,519136⟩⟩,
        ⟨⟨false,57037⟩,⟨false,57466⟩⟩, ⟨⟨true,6367⟩,⟨true,6277⟩⟩,
        ⟨⟨false,673⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3105811964011⟩,⟨false,3107131004889⟩⟩,
        ⟨⟨true,329231717637⟩,⟨true,328877249276⟩⟩,
        ⟨⟨false,35037279783⟩,⟨false,35099478092⟩⟩, ⟨⟨true,3764118497⟩,⟨true,3754667849⟩⟩,
        ⟨⟨false,404623572⟩,⟨false,405960299⟩⟩, ⟨⟨true,44019582⟩,⟨true,43838270⟩⟩,
        ⟨⟨false,4773697⟩,⟨false,4797657⟩⟩, ⟨⟨true,525433⟩,⟨true,522298⟩⟩,
        ⟨⟨false,57388⟩,⟨false,57819⟩⟩, ⟨⟨true,6405⟩,⟨true,6318⟩⟩,
        ⟨⟨false,678⟩,⟨false,733⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4735041775224⟩,⟨false,4736937126761⟩⟩, [
        ⟨⟨false,4712695310945⟩,⟨false,4714600636786⟩⟩,
        ⟨⟨true,452239447519⟩,⟨true,451728040317⟩⟩,
        ⟨⟨false,44525001438⟩,⟨false,44608771062⟩⟩, ⟨⟨true,4505837004⟩,⟨true,4493906165⟩⟩,
        ⟨⟨false,462642130⟩,⟨false,464241471⟩⟩, ⟨⟨true,48624193⟩,⟨true,48416318⟩⟩,
        ⟨⟨false,5136010⟩,⟨false,5162606⟩⟩, ⟨⟨true,554376⟩,⟨true,550959⟩⟩,
        ⟨⟨false,59628⟩,⟨false,60120⟩⟩, ⟨⟨true,6609⟩,⟨true,6468⟩⟩,
        ⟨⟨false,669⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4735041775224⟩,⟨false,4736937126761⟩⟩,
        ⟨⟨true,454495872278⟩,⟨true,453983638078⟩⟩,
        ⟨⟨false,44757228070⟩,⟨false,44841275690⟩⟩, ⟨⟨true,4530191256⟩,⟨true,4518210558⟩⟩,
        ⟨⟨false,465220495⟩,⟨false,466827406⟩⟩, ⟨⟨true,48901874⟩,⟨true,48692937⟩⟩,
        ⟨⟨false,5165970⟩,⟨false,5192702⟩⟩, ⟨⟨true,557663⟩,⟨true,554229⟩⟩,
        ⟨⟨false,59989⟩,⟨false,60482⟩⟩, ⟨⟨true,6648⟩,⟨true,6509⟩⟩,
        ⟨⟨false,674⟩,⟨false,778⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5561818802918⟩,⟨false,5563948545397⟩⟩, [
        ⟨⟨false,5538512310359⟩,⟨false,5540653236119⟩⟩,
        ⟨⟨true,491458566549⟩,⟨true,490877975221⟩⟩,
        ⟨⟨false,46439332242⟩,⟨false,46529654640⟩⟩, ⟨⟨true,4602504092⟩,⟨true,4590068891⟩⟩,
        ⟨⟨false,467584639⟩,⟨false,469219767⟩⟩, ⟨⟨true,48885596⟩,⟨true,48675252⟩⟩,
        ⟨⟨false,5149779⟩,⟨false,5176569⟩⟩, ⟨⟨true,555152⟩,⟨true,551680⟩⟩,
        ⟨⟨false,59648⟩,⟨false,60188⟩⟩, ⟨⟨true,6641⟩,⟨true,6452⟩⟩,
        ⟨⟨false,653⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5561818802918⟩,⟨false,5563948545397⟩⟩,
        ⟨⟨true,493763246053⟩,⟨true,493181798079⟩⟩,
        ⟨⟨false,46674037552⟩,⟨false,46764644447⟩⟩, ⟨⟨true,4626988834⟩,⟨true,4614503152⟩⟩,
        ⟨⟨false,470169915⟩,⟨false,471812663⟩⟩, ⟨⟨true,49163654⟩,⟨true,48952247⟩⟩,
        ⟨⟨false,5179760⟩,⟨false,5206687⟩⟩, ⟨⟨true,558440⟩,⟨true,554951⟩⟩,
        ⟨⟨false,60009⟩,⟨false,60550⟩⟩, ⟨⟨true,6680⟩,⟨true,6493⟩⟩,
        ⟨⟨false,658⟩,⟨false,810⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5967694671134⟩,⟨false,5969911272411⟩⟩, [
        ⟨⟨false,5944309196463⟩,⟨false,5946537161969⟩⟩,
        ⟨⟨true,498695525333⟩,⟨true,498084632989⟩⟩,
        ⟨⟨false,46596437295⟩,⟨false,46688068375⟩⟩, ⟨⟨true,4606312911⟩,⟨true,4593829231⟩⟩,
        ⟨⟨false,467679457⟩,⟨false,469316350⟩⟩, ⟨⟨true,48888151⟩,⟨true,48677708⟩⟩,
        ⟨⟨false,5149826⟩,⟨false,5176664⟩⟩, ⟨⟨true,555184⟩,⟨true,551664⟩⟩,
        ⟨⟨false,59632⟩,⟨false,60220⟩⟩, ⟨⟨true,6673⟩,⟨true,6436⟩⟩,
        ⟨⟨false,637⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5967694671134⟩,⟨false,5969911272411⟩⟩,
        ⟨⟨true,501002100011⟩,⟨true,500390345853⟩⟩,
        ⟨⟨false,46831190272⟩,⟨false,46923106230⟩⟩, ⟨⟨true,4630798916⟩,⟨true,4618264732⟩⟩,
        ⟨⟨false,470264766⟩,⟨false,471909280⟩⟩, ⟨⟨true,49166211⟩,⟨true,48954704⟩⟩,
        ⟨⟨false,5179807⟩,⟨false,5206782⟩⟩, ⟨⟨true,558472⟩,⟨true,554935⟩⟩,
        ⟨⟨false,59993⟩,⟨false,60582⟩⟩, ⟨⟨true,6712⟩,⟨true,6477⟩⟩,
        ⟨⟨false,642⟩,⟨false,842⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6160438491894⟩,⟨false,6162697541512⟩⟩, [
        ⟨⟨false,6137031746478⟩,⟨false,6139302270178⟩⟩,
        ⟨⟨true,496365878387⟩,⟨true,495741490553⟩⟩,
        ⟨⟨false,46638697978⟩,⟨false,46730660967⟩⟩, ⟨⟨true,4605429485⟩,⟨true,4592935444⟩⟩,
        ⟨⟨false,467699392⟩,⟨false,469336652⟩⟩, ⟨⟨true,48887699⟩,⟨true,48677202⟩⟩,
        ⟨⟨false,5149818⟩,⟨false,5176704⟩⟩, ⟨⟨true,555201⟩,⟨true,551633⟩⟩,
        ⟨⟨false,59616⟩,⟨false,60252⟩⟩, ⟨⟨true,6690⟩,⟨true,6405⟩⟩,
        ⟨⟨false,621⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6160438491894⟩,⟨false,6162697541512⟩⟩,
        ⟨⟨true,498672007416⟩,⟨true,498046760351⟩⟩,
        ⟨⟨false,46873461010⟩,⟨false,46965708886⟩⟩, ⟨⟨true,4629915251⟩,⟨true,4617370706⟩⟩,
        ⟨⟨false,470284706⟩,⟨false,471929587⟩⟩, ⟨⟨true,49165759⟩,⟨true,48954198⟩⟩,
        ⟨⟨false,5179799⟩,⟨false,5206822⟩⟩, ⟨⟨true,558489⟩,⟨true,554904⟩⟩,
        ⟨⟨false,59977⟩,⟨false,60614⟩⟩, ⟨⟨true,6729⟩,⟨true,6446⟩⟩,
        ⟨⟨false,626⟩,⟨false,874⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6248979665818⟩,⟨false,6251267400234⟩⟩, [
        ⟨⟨false,6225490320574⟩,⟨false,6227789748636⟩⟩,
        ⟨⟨true,492626374706⟩,⟨true,491995790680⟩⟩,
        ⟨⟨false,46803346044⟩,⟨false,46895794341⟩⟩, ⟨⟨true,4597897955⟩,⟨true,4585373019⟩⟩,
        ⟨⟨false,468055821⟩,⟨false,469695152⟩⟩, ⟨⟨true,48870338⟩,⟨true,48659678⟩⟩,
        ⟨⟨false,5150662⟩,⟨false,5177605⟩⟩, ⟨⟨true,555179⟩,⟨true,551563⟩⟩,
        ⟨⟨false,59600⟩,⟨false,60284⟩⟩, ⟨⟨true,6706⟩,⟨true,6373⟩⟩,
        ⟨⟨false,605⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6248979665818⟩,⟨false,6251267400234⟩⟩,
        ⟨⟨true,494928725740⟩,⟨true,494297287150⟩⟩,
        ⟨⟨false,47038287967⟩,⟨false,47131021051⟩⟩, ⟨⟨true,4622375000⟩,⟨true,4609799547⟩⟩,
        ⟨⟨false,470641572⟩,⟨false,472288523⟩⟩, ⟨⟨true,49148375⟩,⟨true,48936651⟩⟩,
        ⟨⟨false,5180645⟩,⟨false,5207723⟩⟩, ⟨⟨true,558467⟩,⟨true,554834⟩⟩,
        ⟨⟨false,59961⟩,⟨false,60646⟩⟩, ⟨⟨true,6745⟩,⟨true,6414⟩⟩,
        ⟨⟨false,610⟩,⟨false,906⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6288326366956⟩,⟨false,6290631005412⟩⟩, [
        ⟨⟨false,6264731476656⟩,⟨false,6267047961905⟩⟩,
        ⟨⟨true,489772781390⟩,⟨true,489139238609⟩⟩,
        ⟨⟨false,47013783291⟩,⟨false,47106632820⟩⟩, ⟨⟨true,4582159375⟩,⟨true,4569592347⟩⟩,
        ⟨⟨false,469249154⟩,⟨false,470892540⟩⟩, ⟨⟨true,48778685⟩,⟨true,48567597⟩⟩,
        ⟨⟨false,5157771⟩,⟨false,5184792⟩⟩, ⟨⟨true,554640⟩,⟨true,550976⟩⟩,
        ⟨⟨false,59620⟩,⟨false,60352⟩⟩, ⟨⟨true,6722⟩,⟨true,6341⟩⟩,
        ⟨⟨false,589⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6288326366956⟩,⟨false,6290631005412⟩⟩,
        ⟨⟨true,492067238901⟩,⟨true,491432845996⟩⟩,
        ⟨⟨false,47249323728⟩,⟨false,47342458165⟩⟩, ⟨⟨true,4606590430⟩,⟨true,4593972857⟩⟩,
        ⟨⟨false,471838482⟩,⟨false,473489491⟩⟩, ⟨⟨true,49056439⟩,⟨true,48844290⟩⟩,
        ⟨⟨false,5187776⟩,⟨false,5214934⟩⟩, ⟨⟨true,557928⟩,⟨true,554246⟩⟩,
        ⟨⟨false,59981⟩,⟨false,60714⟩⟩, ⟨⟨true,6761⟩,⟨true,6382⟩⟩,
        ⟨⟨false,594⟩,⟨false,938⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6305241270019⟩,⟨false,6307554994725⟩⟩, [
        ⟨⟨false,6281555428334⟩,⟨false,6283881075854⟩⟩,
        ⟨⟨true,488032966895⟩,⟨true,487397796443⟩⟩,
        ⟨⟨false,47194973595⟩,⟨false,47288089068⟩⟩, ⟨⟨true,4563155095⟩,⟨true,4550548663⟩⟩,
        ⟨⟨false,471256690⟩,⟨false,472905372⟩⟩, ⟨⟨true,48565129⟩,⟨true,48353346⟩⟩,
        ⟨⟨false,5180626⟩,⟨false,5207776⟩⟩, ⟨⟨true,552198⟩,⟨true,548474⟩⟩,
        ⟨⟨false,59867⟩,⟨false,60647⟩⟩, ⟨⟨true,6718⟩,⟨true,6289⟩⟩,
        ⟨⟨false,573⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6305241270019⟩,⟨false,6307554994725⟩⟩,
        ⟨⟨true,490317884017⟩,⟨true,489681866665⟩⟩,
        ⟨⟨false,47431521800⟩,⟨false,47524922570⟩⟩, ⟨⟨true,4587478936⟩,⟨true,4574821869⟩⟩,
        ⟨⟨false,473857505⟩,⟨false,475513824⟩⟩, ⟨⟨true,48841646⟩,⟨true,48628797⟩⟩,
        ⟨⟨false,5210764⟩,⟨false,5238052⟩⟩, ⟨⟨true,555470⟩,⟨true,551729⟩⟩,
        ⟨⟨false,60228⟩,⟨false,61009⟩⟩, ⟨⟨true,6757⟩,⟨true,6330⟩⟩,
        ⟨⟨false,578⟩,⟨false,970⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,243161225374⟩,⟨true,232588998183⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,243161225374⟩,⟨true,232588998183⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z40B1
