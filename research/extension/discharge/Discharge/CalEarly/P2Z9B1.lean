import Discharge.CalEarly.P2Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z9B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z9D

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

private def midA : Iv := ⟨⟨false,14576668304205⟩,⟨false,14578748492043⟩⟩
private def halfA : Iv := ⟨⟨false,3794071774524⟩,⟨false,3794119961032⟩⟩
private def midB : Iv := ⟨⟨false,22376287998922⟩,⟨false,22378484685969⟩⟩
private def halfB : Iv := ⟨⟨false,4005547920186⟩,⟨false,4005616232900⟩⟩
private def midDiff : Iv := ⟨⟨true,7799736193929⟩,⟨true,7799619694714⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884492293632⟩,⟨true,3884432899163⟩⟩,
    ⟨⟨false,129381746738⟩,⟨false,129382182247⟩⟩, ⟨⟨false,813272560⟩,⟨false,813370714⟩⟩,
    ⟨⟨true,15773126⟩,⟨true,15772091⟩⟩, ⟨⟨true,770084⟩,⟨true,770015⟩⟩,
    ⟨⟨false,15084⟩,⟨false,15089⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884429715611⟩,⟨false,3884495509743⟩⟩,
    ⟨⟨false,131909095459⟩,⟨false,131910097602⟩⟩, ⟨⟨false,1165999577⟩,⟨false,1166097519⟩⟩,
    ⟨⟨true,13630917⟩,⟨true,13630771⟩⟩, ⟨⟨true,1034766⟩,⟨true,1034666⟩⟩,
    ⟨⟨false,11003⟩,⟨false,11008⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1140320446976⟩,⟨false,1140642467960⟩⟩, [
        ⟨⟨false,1134196604677⟩,⟨false,1134522227542⟩⟩,
        ⟨⟨true,117368527063⟩,⟨true,117265430037⟩⟩,
        ⟨⟨false,12201095693⟩,⟨false,12219591019⟩⟩, ⟨⟨true,1280115515⟩,⟨true,1277309084⟩⟩,
        ⟨⟨false,134513723⟩,⟨false,134906933⟩⟩, ⟨⟨true,14298961⟩,⟨true,14246307⟩⟩,
        ⟨⟨false,1516989⟩,⟨false,1523859⟩⟩, ⟨⟨true,163254⟩,⟨true,162349⟩⟩,
        ⟨⟨false,17446⟩,⟨false,17587⟩⟩, ⟨⟨true,1923⟩,⟨true,1865⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1140320446976⟩,⟨false,1140642467960⟩⟩,
        ⟨⟨true,118009701668⟩,⟨true,117906542158⟩⟩,
        ⟨⟨false,12268613364⟩,⟨false,12287164426⟩⟩, ⟨⟨true,1287277920⟩,⟨true,1284460080⟩⟩,
        ⟨⟨false,135275208⟩,⟨false,135670260⟩⟩, ⟨⟨true,14380737⟩,⟨true,14327812⟩⟩,
        ⟨⟨false,1525752⟩,⟨false,1532665⟩⟩, ⟨⟨true,164204⟩,⟨true,163294⟩⟩,
        ⟨⟨false,17548⟩,⟨false,17691⟩⟩, ⟨⟨true,1934⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1930137756376⟩,⟨false,1930632494622⟩⟩, [
        ⟨⟨false,1921787683973⟩,⟨false,1922288107714⟩⟩,
        ⟨⟨true,176199775537⟩,⟨true,176035026552⟩⟩,
        ⟨⟨false,16640555883⟩,⟨false,16667738495⟩⟩, ⟨⟨true,1620397642⟩,⟨true,1616592373⟩⟩,
        ⟨⟨false,160727590⟩,⟨false,161225947⟩⟩, ⟨⟨true,16355444⟩,⟨true,16292207⟩⟩,
        ⟨⟨false,1678140⟩,⟨false,1686067⟩⟩, ⟨⟨true,176172⟩,⟨true,175136⟩⟩,
        ⟨⟨false,18448⟩,⟨false,18645⟩⟩, ⟨⟨true,2031⟩,⟨true,1923⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1930137756376⟩,⟨false,1930632494622⟩⟩,
        ⟨⟨true,177011103717⟩,⟨true,176846280921⟩⟩,
        ⟨⟨false,16721219492⟩,⟨false,16748472842⟩⟩, ⟨⟨true,1628588428⟩,⟨true,1624769397⟩⟩,
        ⟨⟨false,161569903⟩,⟨false,162070380⟩⟩, ⟨⟨true,16443672⟩,⟨true,16380133⟩⟩,
        ⟨⟨false,1687417⟩,⟨false,1695393⟩⟩, ⟨⟨true,177163⟩,⟨true,176123⟩⟩,
        ⟨⟨false,18555⟩,⟨false,18751⟩⟩, ⟨⟨true,2043⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2461180700414⟩,⟨false,2461758042759⟩⟩, [
        ⟨⟨false,2452257744256⟩,⟨false,2452841671398⟩⟩,
        ⟨⟨true,200453411607⟩,⟨true,200251801199⟩⟩,
        ⟨⟨false,17782979459⟩,⟨false,17813665586⟩⟩, ⟨⟨true,1676138912⟩,⟨true,1672068545⟩⟩,
        ⟨⟨false,163489219⟩,⟨false,164005983⟩⟩, ⟨⟨true,16497061⟩,⟨true,16432570⟩⟩,
        ⟨⟨false,1685381⟩,⟨false,1693425⟩⟩, ⟨⟨true,176579⟩,⟨true,175494⟩⟩,
        ⟨⟨false,18447⟩,⟨false,18693⟩⟩, ⟨⟨true,2063⟩,⟨true,1907⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2461180700414⟩,⟨false,2461758042759⟩⟩,
        ⟨⟨true,201292564781⟩,⟨true,201090874479⟩⟩,
        ⟨⟨false,17865027912⟩,⟨false,17895787739⟩⟩, ⟨⟨true,1684400392⟩,⟨true,1680315962⟩⟩,
        ⟨⟨false,164335170⟩,⟨false,164854082⟩⟩, ⟨⟨true,16585481⟩,⟨true,16520687⟩⟩,
        ⟨⟨false,1694668⟩,⟨false,1702761⟩⟩, ⟨⟨true,177573⟩,⟨true,176481⟩⟩,
        ⟨⟨false,18555⟩,⟨false,18799⟩⟩, ⟨⟨true,2075⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2807786528020⟩,⟨false,2808396107183⟩⟩, [
        ⟨⟨false,2798803931560⟩,⟨false,2799420260543⟩⟩,
        ⟨⟨true,206190752590⟩,⟨true,205966819394⟩⟩,
        ⟨⟨false,17901611952⟩,⟨false,17933230833⟩⟩, ⟨⟨true,1678900472⟩,⟨true,1674796818⟩⟩,
        ⟨⟨false,163555603⟩,⟨false,164073547⟩⟩, ⟨⟨true,16498796⟩,⟨true,16434225⟩⟩,
        ⟨⟨false,1685404⟩,⟨false,1693496⟩⟩, ⟨⟨true,176611⟩,⟨true,175478⟩⟩,
        ⟨⟨false,18431⟩,⟨false,18725⟩⟩, ⟨⟨true,2095⟩,⟨true,1891⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2807786528020⟩,⟨false,2808396107183⟩⟩,
        ⟨⟨true,207031279908⟩,⟨true,206807263852⟩⟩,
        ⟨⟨false,17983693769⟩,⟨false,18015386606⟩⟩, ⟨⟨true,1687162806⟩,⟨true,1683045074⟩⟩,
        ⟨⟨false,164401572⟩,⟨false,164921670⟩⟩, ⟨⟨true,16587217⟩,⟨true,16522343⟩⟩,
        ⟨⟨false,1694691⟩,⟨false,1702832⟩⟩, ⟨⟨true,177605⟩,⟨true,176465⟩⟩,
        ⟨⟨false,18539⟩,⟨false,18831⟩⟩, ⟨⟨true,2107⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3027385850755⟩,⟨false,3028016673663⟩⟩, [
        ⟨⟨false,3018377290600⟩,⟨false,3019014979921⟩⟩,
        ⟨⟨true,203381611615⟩,⟨true,203143807600⟩⟩,
        ⟨⟨false,17953220930⟩,⟨false,17985231191⟩⟩, ⟨⟨true,1677817880⟩,⟨true,1673701648⟩⟩,
        ⟨⟨false,163579990⟩,⟨false,164098375⟩⟩, ⟨⟨true,16498241⟩,⟨true,16433613⟩⟩,
        ⟨⟨false,1685399⟩,⟨false,1693539⟩⟩, ⟨⟨true,176627⟩,⟨true,175446⟩⟩,
        ⟨⟨false,18415⟩,⟨false,18757⟩⟩, ⟨⟨true,2111⟩,⟨true,1859⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3027385850755⟩,⟨false,3028016673663⟩⟩,
        ⟨⟨true,204221592789⟩,⟨true,203983709182⟩⟩,
        ⟨⟨false,18035315023⟩,⟨false,18067399302⟩⟩, ⟨⟨true,1686079923⟩,⟨true,1681949609⟩⟩,
        ⟨⟨false,164425966⟩,⟨false,164946506⟩⟩, ⟨⟨true,16586662⟩,⟨true,16521731⟩⟩,
        ⟨⟨false,1694686⟩,⟨false,1702875⟩⟩, ⟨⟨true,177621⟩,⟨true,176433⟩⟩,
        ⟨⟨false,18523⟩,⟨false,18863⟩⟩, ⟨⟨true,2123⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3162441439143⟩,⟨false,3163096304966⟩⟩, [
        ⟨⟨false,3153306751191⟩,⟨false,3153968789814⟩⟩,
        ⟨⟨true,197670713059⟩,⟨true,197424028508⟩⟩,
        ⟨⟨false,18204697588⟩,⟨false,18237381453⟩⟩, ⟨⟨true,1666335693⟩,⟨true,1662172831⟩⟩,
        ⟨⟨false,164121320⟩,⟨false,164642855⟩⟩, ⟨⟨true,16472021⟩,⟨true,16407159⟩⟩,
        ⟨⟨false,1686677⟩,⟨false,1694875⟩⟩, ⟨⟨true,176585⟩,⟨true,175356⟩⟩,
        ⟨⟨false,18399⟩,⟨false,18789⟩⟩, ⟨⟨true,2127⟩,⟨true,1827⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3162441439143⟩,⟨false,3163096304966⟩⟩,
        ⟨⟨true,198504934130⟩,⟨true,198258178120⟩⟩,
        ⟨⟨false,18287063373⟩,⟨false,18319821102⟩⟩, ⟨⟨true,1674584576⟩,⟨true,1670407598⟩⟩,
        ⟨⟨false,164967949⟩,⟨false,165491640⟩⟩, ⟨⟨true,16560408⟩,⟨true,16495243⟩⟩,
        ⟨⟨false,1695965⟩,⟨false,1704212⟩⟩, ⟨⟨true,177579⟩,⟨true,176343⟩⟩,
        ⟨⟨false,18507⟩,⟨false,18895⟩⟩, ⟨⟨true,2139⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3243071511188⟩,⟨false,3243747394701⟩⟩, [
        ⟨⟨false,3233724627704⟩,⟨false,3234407981464⟩⟩,
        ⟨⟨true,191877934559⟩,⟨true,191625440143⟩⟩,
        ⟨⟨false,18627825875⟩,⟨false,18661261898⟩⟩, ⟨⟨true,1635001442⟩,⟨true,1630761638⟩⟩,
        ⟨⟨false,166472347⟩,⟨false,167001705⟩⟩, ⟨⟨true,16293423⟩,⟨true,16227755⟩⟩,
        ⟨⟨false,1700389⟩,⟨false,1708697⟩⟩, ⟨⟨true,175541⟩,⟨true,174260⟩⟩,
        ⟨⟨false,18459⟩,⟨false,18897⟩⟩, ⟨⟨true,2142⟩,⟨true,1794⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3243071511188⟩,⟨false,3243747394701⟩⟩,
        ⟨⟨true,192696442529⟩,⟨true,192443885358⟩⟩,
        ⟨⟨false,18711370854⟩,⟨false,18744880735⟩⟩, ⟨⟨true,1643160722⟩,⟨true,1638906739⟩⟩,
        ⟨⟨false,167325861⟩,⟨false,167857392⟩⟩, ⟨⟨true,16381270⟩,⟨true,16315303⟩⟩,
        ⟨⟨false,1709719⟩,⟨false,1718075⟩⟩, ⟨⟨true,176532⟩,⟨true,175241⟩⟩,
        ⟨⟨false,18567⟩,⟨false,19003⟩⟩, ⟨⟨true,2154⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3289800288036⟩,⟨false,3290492277936⟩⟩, [
        ⟨⟨false,3280209377837⟩,⟨false,3280909051310⟩⟩,
        ⟨⟨true,187140557161⟩,⟨true,186884221237⟩⟩,
        ⟨⟨false,19114015378⟩,⟨false,19148129795⟩⟩, ⟨⟨true,1584751141⟩,⟨true,1580414696⟩⟩,
        ⟨⟨false,171702234⟩,⟨false,172244252⟩⟩, ⟨⟨true,15745452⟩,⟨true,15678088⟩⟩,
        ⟨⟨false,1758172⟩,⟨false,1766724⟩⟩, ⟨⟨true,169427⟩,⟨true,168075⟩⟩,
        ⟨⟨false,19091⟩,⟨false,19580⟩⟩, ⟨⟨true,2095⟩,⟨true,1699⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3289800288036⟩,⟨false,3290492277936⟩⟩,
        ⟨⟨true,187933844105⟩,⟨true,187677451416⟩⟩,
        ⟨⟨false,19200185395⟩,⟨false,19234374312⟩⟩, ⟨⟨true,1592635332⟩,⟨true,1588284528⟩⟩,
        ⟨⟨false,172584763⟩,⟨false,173128993⟩⟩, ⟨⟨true,15830219⟩,⟨true,15762548⟩⟩,
        ⟨⟨false,1767831⟩,⟨false,1776430⟩⟩, ⟨⟨true,170385⟩,⟨true,169022⟩⟩,
        ⟨⟨false,19204⟩,⟨false,19691⟩⟩, ⟨⟨true,2107⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3049425523766⟩,⟨false,3050713880781⟩⟩, [
        ⟨⟨false,3032273969614⟩,⟨false,3033570137919⟩⟩,
        ⟨⟨true,321246315399⟩,⟨true,320887884999⟩⟩,
        ⟨⟨false,34164812932⟩,⟨false,34228031933⟩⟩, ⟨⟨true,3668533706⟩,⟨true,3658918413⟩⟩,
        ⟨⟨false,394065651⟩,⟨false,395425103⟩⟩, ⟨⟨true,42853054⟩,⟨true,42668844⟩⟩,
        ⟨⟨false,4643613⟩,⟨false,4667932⟩⟩, ⟨⟨true,510948⟩,⟨true,507773⟩⟩,
        ⟨⟨false,55759⟩,⟨false,56195⟩⟩, ⟨⟨true,6222⟩,⟨true,6133⟩⟩,
        ⟨⟨false,657⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3049425523766⟩,⟨false,3050713880781⟩⟩,
        ⟨⟨true,323083829956⟩,⟨true,322724806156⟩⟩,
        ⟨⟨false,34362655491⟩,⟨false,34426100704⟩⟩, ⟨⟨true,3689999446⟩,⟨true,3680341171⟩⟩,
        ⟨⟨false,396397151⟩,⟨false,397763390⟩⟩, ⟨⟨true,43109002⟩,⟨true,42923806⟩⟩,
        ⟨⟨false,4671622⟩,⟨false,4696072⟩⟩, ⟨⟨true,514054⟩,⟨true,510861⟩⟩,
        ⟨⟨false,56102⟩,⟨false,56542⟩⟩, ⟨⟨true,6264⟩,⟨true,6171⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4657186870925⟩,⟨false,4659040195740⟩⟩, [
        ⟨⟨false,4635245521569⟩,⟨false,4637110506730⟩⟩,
        ⟨⟨true,444408901899⟩,⟨true,443889018847⟩⟩,
        ⟨⟨false,43714426906⟩,⟨false,43800075928⟩⟩, ⟨⟨true,4420772200⟩,⟨true,4408560997⟩⟩,
        ⟨⟨false,453519197⟩,⟨false,455155441⟩⟩, ⟨⟨true,47641224⟩,⟨true,47428771⟩⟩,
        ⟨⟨false,5027982⟩,⟨false,5055133⟩⟩, ⟨⟨true,542523⟩,⟨true,539040⟩⟩,
        ⟨⟨false,58305⟩,⟨false,58804⟩⟩, ⟨⟨true,6461⟩,⟨true,6322⟩⟩,
        ⟨⟨false,653⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4657186870925⟩,⟨false,4659040195740⟩⟩,
        ⟨⟨true,446622543926⟩,⟨true,446101947312⟩⟩,
        ⟨⟨false,43942091100⟩,⟨false,44028011479⟩⟩, ⟨⟨true,4444632205⟩,⟨true,4432371392⟩⟩,
        ⟨⟨false,456043518⟩,⟨false,457687337⟩⟩, ⟨⟨true,47912952⟩,⟨true,47699428⟩⟩,
        ⟨⟨false,5057277⟩,⟨false,5084567⟩⟩, ⟨⟨true,545734⟩,⟨true,542231⟩⟩,
        ⟨⟨false,58656⟩,⟨false,59162⟩⟩, ⟨⟨true,6503⟩,⟨true,6360⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5477262756504⟩,⟨false,5479346557210⟩⟩, [
        ⟨⟨false,5454370553444⟩,⟨false,5456467372836⟩⟩,
        ⟨⟨true,483280926663⟩,⟨true,482689361862⟩⟩,
        ⟨⟨false,45610154910⟩,⟨false,45702592695⟩⟩, ⟨⟨true,4516449545⟩,⟨true,4503717163⟩⟩,
        ⟨⟨false,458406443⟩,⟨false,460079561⟩⟩, ⟨⟨true,47899624⟩,⟨true,47684633⟩⟩,
        ⟨⟨false,5041578⟩,⟨false,5068929⟩⟩, ⟨⟨true,543290⟩,⟨true,539750⟩⟩,
        ⟨⟨false,58324⟩,⟨false,58872⟩⟩, ⟨⟨true,6493⟩,⟨true,6306⟩⟩,
        ⟨⟨false,637⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5477262756504⟩,⟨false,5479346557210⟩⟩,
        ⟨⟨true,485542321741⟩,⟨true,484950018184⟩⟩,
        ⟨⟨false,45840270446⟩,⟨false,45932985997⟩⟩, ⟨⟨true,4540438522⟩,⟨true,4527655905⟩⟩,
        ⟨⟨false,460937595⟩,⟨false,462618331⟩⟩, ⟨⟨true,48171723⟩,⟨true,47955659⟩⟩,
        ⟨⟨false,5070892⟩,⟨false,5098381⟩⟩, ⟨⟨true,546502⟩,⟨true,542943⟩⟩,
        ⟨⟨false,58675⟩,⟨false,59230⟩⟩, ⟨⟨true,6535⟩,⟨true,6344⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5881946091000⟩,⟨false,5884115448663⟩⟩, [
        ⟨⟨false,5858975314037⟩,⟨false,5861157899853⟩⟩,
        ⟨⟨true,490487072446⟩,⟨true,489863759835⟩⟩,
        ⟨⟨false,45766390591⟩,⟨false,45860186269⟩⟩, ⟨⟨true,4520235735⟩,⟨true,4507453329⟩⟩,
        ⟨⟨false,458500573⟩,⟨false,460175504⟩⟩, ⟨⟨true,47902160⟩,⟨true,47687068⟩⟩,
        ⟨⟨false,5041624⟩,⟨false,5069024⟩⟩, ⟨⟨true,543322⟩,⟨true,539734⟩⟩,
        ⟨⟨false,58308⟩,⟨false,58904⟩⟩, ⟨⟨true,6525⟩,⟨true,6290⟩⟩,
        ⟨⟨false,621⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5881946091000⟩,⟨false,5884115448663⟩⟩,
        ⟨⟨true,492750350808⟩,⟨true,492126294648⟩⟩,
        ⟨⟨false,45996553461⟩,⟨false,46090627282⟩⟩, ⟨⟨true,4544225962⟩,⟨true,4531393306⟩⟩,
        ⟨⟨false,461031760⟩,⟨false,462714306⟩⟩, ⟨⟨true,48174260⟩,⟨true,47958095⟩⟩,
        ⟨⟨false,5070938⟩,⟨false,5098476⟩⟩, ⟨⟨true,546534⟩,⟨true,542927⟩⟩,
        ⟨⟨false,58659⟩,⟨false,59262⟩⟩, ⟨⟨true,6567⟩,⟨true,6328⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6075138044769⟩,⟨false,6077349434685⟩⟩, [
        ⟨⟨false,6052145918733⟩,⟨false,6054370656166⟩⟩,
        ⟨⟨true,488150061293⟩,⟨true,487512473853⟩⟩,
        ⟨⟨false,45808788607⟩,⟨false,45902935784⟩⟩, ⟨⟨true,4519349517⟩,⟨true,4506556205⟩⟩,
        ⟨⟨false,458520566⟩,⟨false,460195880⟩⟩, ⟨⟨true,47901707⟩,⟨true,47686561⟩⟩,
        ⟨⟨false,5041616⟩,⟨false,5069064⟩⟩, ⟨⟨true,543339⟩,⟨true,539703⟩⟩,
        ⟨⟨false,58292⟩,⟨false,58936⟩⟩, ⟨⟨true,6542⟩,⟨true,6259⟩⟩,
        ⟨⟨false,605⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6075138044769⟩,⟨false,6077349434685⟩⟩,
        ⟨⟨true,490412892428⟩,⟨true,489774564113⟩⟩,
        ⟨⟨false,46038961570⟩,⟨false,46133386890⟩⟩, ⟨⟨true,4543339509⟩,⟨true,4530495941⟩⟩,
        ⟨⟨false,461051759⟩,⟨false,462734689⟩⟩, ⟨⟨true,48173807⟩,⟨true,47957588⟩⟩,
        ⟨⟨false,5070930⟩,⟨false,5098516⟩⟩, ⟨⟨true,546551⟩,⟨true,542896⟩⟩,
        ⟨⟨false,58643⟩,⟨false,59294⟩⟩, ⟨⟨true,6584⟩,⟨true,6297⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6164359724421⟩,⟨false,6166599766060⟩⟩, [
        ⟨⟨false,6141284369032⟩,⟨false,6143537994154⟩⟩,
        ⟨⟨true,484382246589⟩,⟨true,483738062295⟩⟩,
        ⟨⟨false,45974662093⟩,⟨false,46069327737⟩⟩, ⟨⟨true,4511763124⟩,⟨true,4498936711⟩⟩,
        ⟨⟨false,458879524⟩,⟨false,460557045⟩⟩, ⟨⟨true,47884226⟩,⟨true,47668909⟩⟩,
        ⟨⟨false,5042468⟩,⟨false,5069968⟩⟩, ⟨⟨true,543317⟩,⟨true,539632⟩⟩,
        ⟨⟨false,58276⟩,⟨false,58968⟩⟩, ⟨⟨true,6558⟩,⟨true,6227⟩⟩,
        ⟨⟨false,589⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6164359724421⟩,⟨false,6166599766060⟩⟩,
        ⟨⟨true,486641271541⟩,⟨true,485996351415⟩⟩,
        ⟨⟨false,46205015244⟩,⟨false,46299958933⟩⟩, ⟨⟨true,4535744334⟩,⟨true,4522867650⟩⟩,
        ⟨⟨false,461411157⟩,⟨false,463096292⟩⟩, ⟨⟨true,48156302⟩,⟨true,47939915⟩⟩,
        ⟨⟨false,5071784⟩,⟨false,5099423⟩⟩, ⟨⟨true,546529⟩,⟨true,542825⟩⟩,
        ⟨⟨false,58627⟩,⟨false,59326⟩⟩, ⟨⟨true,6600⟩,⟨true,6265⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6204223647882⟩,⟨false,6206480695422⟩⟩, [
        ⟨⟨false,6181041410412⟩,⟨false,6183312207994⟩⟩,
        ⟨⟨true,481491976341⟩,⟨true,480844636442⟩⟩,
        ⟨⟨false,46187742350⟩,⟨false,46282837258⟩⟩, ⟨⟨true,4495831548⟩,⟨true,4482960010⟩⟩,
        ⟨⟨false,460087123⟩,⟨false,461769003⟩⟩, ⟨⟨true,47791504⟩,⟨true,47575729⟩⟩,
        ⟨⟨false,5049656⟩,⟨false,5077240⟩⟩, ⟨⟨true,542774⟩,⟨true,539037⟩⟩,
        ⟨⟨false,58296⟩,⟨false,59036⟩⟩, ⟨⟨true,6574⟩,⟨true,6195⟩⟩,
        ⟨⟨false,573⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6204223647882⟩,⟨false,6206480695422⟩⟩,
        ⟨⟨true,483743010136⟩,⟨true,483094939329⟩⟩,
        ⟨⟨false,46418701235⟩,⟨false,46514074309⟩⟩, ⟨⟨true,4519766234⟩,⟨true,4506844382⟩⟩,
        ⟨⟨false,462622375⟩,⟨false,464311871⟩⟩, ⟨⟨true,48063297⟩,⟨true,47846452⟩⟩,
        ⟨⟨false,5078995⟩,⟨false,5106719⟩⟩, ⟨⟨true,545986⟩,⟨true,542229⟩⟩,
        ⟨⟨false,58647⟩,⟨false,59394⟩⟩, ⟨⟨true,6616⟩,⟨true,6233⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6221454940962⟩,⟨false,6223721189637⟩⟩, [
        ⟨⟨false,6198180112784⟩,⟨false,6200460196030⟩⟩,
        ⟨⟨true,479720274010⟩,⟨true,479071211402⟩⟩,
        ⟨⟨false,46372184559⟩,⟨false,46467564511⟩⟩, ⟨⟨true,4476493406⟩,⟨true,4463579567⟩⟩,
        ⟨⟨false,462129160⟩,⟨false,463816734⟩⟩, ⟨⟨true,47574362⟩,⟨true,47357836⟩⟩,
        ⟨⟨false,5072886⟩,⟨false,5100605⟩⟩, ⟨⟨true,540291⟩,⟨true,536496⟩⟩,
        ⟨⟨false,58544⟩,⟨false,59332⟩⟩, ⟨⟨true,6570⟩,⟨true,6143⟩⟩,
        ⟨⟨false,557⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6221454940962⟩,⟨false,6223721189637⟩⟩,
        ⟨⟨true,481961599102⟩,⟨true,481311809224⟩⟩,
        ⟨⟨false,46604168608⟩,⟨false,46699827114⟩⟩, ⟨⟨true,4500319071⟩,⟨true,4487354818⟩⟩,
        ⟨⟨false,464676086⟩,⟨false,466371291⟩⟩, ⟨⟨true,47844898⟩,⟨true,47627298⟩⟩,
        ⟨⟨false,5102362⟩,⟨false,5130220⟩⟩, ⟨⟨true,543487⟩,⟨true,539673⟩⟩,
        ⟨⟨false,58896⟩,⟨false,59694⟩⟩, ⟨⟨true,6611⟩,⟨true,6178⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,898639311163⟩,⟨true,888067083973⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,898639311163⟩,⟨true,888067083973⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z9B1
