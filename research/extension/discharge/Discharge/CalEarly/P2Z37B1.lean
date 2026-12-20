import Discharge.CalEarly.P2Z37D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z37B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z37D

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

private def midA : Iv := ⟨⟨false,14692955226734⟩,⟨false,14695033965375⟩⟩
private def halfA : Iv := ⟨⟨false,3796721814097⟩,⟨false,3796769656001⟩⟩
private def midB : Iv := ⟨⟨false,22499012460610⟩,⟨false,22501207083147⟩⟩
private def halfB : Iv := ⟨⟨false,4009335419773⟩,⟨false,4009403461776⟩⟩
private def midDiff : Iv := ⟨⟨true,7806173117774⟩,⟨true,7806057233873⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887827548056⟩,⟨true,3887767862297⟩⟩,
    ⟨⟨false,129405023577⟩,⟨false,129405451171⟩⟩, ⟨⟨false,818764758⟩,⟨false,818862768⟩⟩,
    ⟨⟨true,15715798⟩,⟨true,15714774⟩⟩, ⟨⟨true,773640⟩,⟨true,773572⟩⟩,
    ⟨⟨false,14987⟩,⟨false,14993⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887766790063⟩,⟨false,3887828652771⟩⟩,
    ⟨⟨false,131964000110⟩,⟨false,131964993602⟩⟩, ⟨⟨false,1171465059⟩,⟨false,1171562867⟩⟩,
    ⟨⟨true,13623468⟩,⟨true,13623334⟩⟩, ⟨⟨true,1039928⟩,⟨true,1039830⟩⟩,
    ⟨⟨false,10960⟩,⟨false,10964⟩⟩, ⟨⟨false,1344⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1156115234286⟩,⟨false,1156442784764⟩⟩, [
        ⟨⟨false,1149903581356⟩,⟨false,1150234801146⟩⟩,
        ⟨⟨true,119023020306⟩,⟨true,118917992452⟩⟩,
        ⟨⟨false,12375973654⟩,⟨false,12394821421⟩⟩, ⟨⟨true,1298779181⟩,⟨true,1295918811⟩⟩,
        ⟨⟨false,136504742⟩,⟨false,136905558⟩⟩, ⟨⟨true,14514095⟩,⟨true,14460416⟩⟩,
        ⟨⟨false,1540124⟩,⟨false,1547134⟩⟩, ⟨⟨true,165782⟩,⟨true,164863⟩⟩,
        ⟨⟨false,17719⟩,⟨false,17867⟩⟩, ⟨⟨true,1953⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1156115234286⟩,⟨false,1156442784764⟩⟩,
        ⟨⟨true,119673540737⟩,⟨true,119568449196⟩⟩,
        ⟨⟨false,12444491111⟩,⟨false,12463395670⟩⟩, ⟨⟨true,1306049318⟩,⟨true,1303177329⟩⟩,
        ⟨⟨false,137277847⟩,⟨false,137680537⟩⟩, ⟨⟨true,14597132⟩,⟨true,14543184⟩⟩,
        ⟨⟨false,1549027⟩,⟨false,1556073⟩⟩, ⟨⟨true,166748⟩,⟨true,165824⟩⟩,
        ⟨⟨false,17824⟩,⟨false,17970⟩⟩, ⟨⟨true,1964⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1953806506661⟩,⟨false,1954309299352⟩⟩, [
        ⟨⟨false,1945345019580⟩,⟨false,1945853595630⟩⟩,
        ⟨⟨true,178459673321⟩,⟨true,178292046819⟩⟩,
        ⟨⟨false,16862470789⟩,⟨false,16890140104⟩⟩, ⟨⟨true,1642773778⟩,⟨true,1638899062⟩⟩,
        ⟨⟨false,163011892⟩,⟨false,163519497⟩⟩, ⟨⟨true,16594210⟩,⟨true,16529785⟩⟩,
        ⟨⟨false,1703167⟩,⟨false,1711254⟩⟩, ⟨⟨true,178853⟩,⟨true,177804⟩⟩,
        ⟨⟨false,18734⟩,⟨false,18938⟩⟩, ⟨⟨true,2062⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1953806506661⟩,⟨false,1954309299352⟩⟩,
        ⟨⟨true,179282202723⟩,⟨true,179114501022⟩⟩,
        ⟨⟨false,16944281356⟩,⟨false,16972022696⟩⟩, ⟨⟨true,1651084108⟩,⟨true,1647195384⟩⟩,
        ⟨⟨false,163866776⟩,⟨false,164376538⟩⟩, ⟨⟨true,16683775⟩,⟨true,16619054⟩⟩,
        ⟨⟨false,1712591⟩,⟨false,1720717⟩⟩, ⟨⟨true,179865⟩,⟨true,178804⟩⟩,
        ⟨⟨false,18843⟩,⟨false,19043⟩⟩, ⟨⟨true,2073⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2488067952353⟩,⟨false,2488654432389⟩⟩, [
        ⟨⟨false,2479029592395⟩,⟨false,2479622765063⟩⟩,
        ⟨⟨true,202871629215⟩,⟨true,202666708097⟩⟩,
        ⟨⟨false,18012836870⟩,⟨false,18044050507⟩⟩, ⟨⟨true,1698926212⟩,⟨true,1694783304⟩⟩,
        ⟨⟨false,165794869⟩,⟨false,166321103⟩⟩, ⟨⟨true,16736973⟩,⟨true,16671283⟩⟩,
        ⟨⟨false,1710469⟩,⟨false,1718675⟩⟩, ⟨⟨true,179266⟩,⟨true,178165⟩⟩,
        ⟨⟨false,18734⟩,⟨false,18986⟩⟩, ⟨⟨true,2094⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2488067952353⟩,⟨false,2488654432389⟩⟩,
        ⟨⟨true,203722188588⟩,⟨true,203517186142⟩⟩,
        ⟨⟨false,18096043007⟩,⟨false,18127331657⟩⟩, ⟨⟨true,1707307808⟩,⟨true,1703150592⟩⟩,
        ⟨⟨false,166653427⟩,⟨false,167181836⟩⟩, ⟨⟨true,16826735⟩,⟨true,16760745⟩⟩,
        ⟨⟨false,1719906⟩,⟨false,1728147⟩⟩, ⟨⟨true,180279⟩,⟨true,179166⟩⟩,
        ⟨⟨false,18843⟩,⟨false,19091⟩⟩, ⟨⟨true,2105⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2835410567500⟩,⟨false,2836029761263⟩⟩, [
        ⟨⟨false,2826312339159⟩,⟨false,2826938392222⟩⟩,
        ⟨⟨true,208627216108⟩,⟨true,208399798241⟩⟩,
        ⟨⟨false,18131920315⟩,⟨false,18164073681⟩⟩, ⟨⟨true,1701699784⟩,⟨true,1697523333⟩⟩,
        ⟨⟨false,165861567⟩,⟨false,166388996⟩⟩, ⟨⟨true,16738717⟩,⟨true,16672949⟩⟩,
        ⟨⟨false,1710492⟩,⟨false,1718747⟩⟩, ⟨⟨true,179298⟩,⟨true,178149⟩⟩,
        ⟨⟨false,18718⟩,⟨false,19018⟩⟩, ⟨⟨true,2126⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2835410567500⟩,⟨false,2836029761263⟩⟩,
        ⟨⟨true,209479155576⟩,⟨true,209251653400⟩⟩,
        ⟨⟨false,18215159981⟩,⟨false,18247388607⟩⟩, ⟨⟨true,1710082237⟩,⟨true,1705891469⟩⟩,
        ⟨⟨false,166720147⟩,⟨false,167249750⟩⟩, ⟨⟨true,16828480⟩,⟨true,16762412⟩⟩,
        ⟨⟨false,1719929⟩,⟨false,1728219⟩⟩, ⟨⟨true,180311⟩,⟨true,179150⟩⟩,
        ⟨⟨false,18827⟩,⟨false,19123⟩⟩, ⟨⟨true,2137⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3054606882890⟩,⟨false,3055247548869⟩⟩, [
        ⟨⟨false,3045482770742⟩,⟨false,3046130413163⟩⟩,
        ⟨⟨true,205825935820⟩,⟨true,205584600232⟩⟩,
        ⟨⟨false,18183368871⟩,⟨false,18215913868⟩⟩, ⟨⟨true,1700620761⟩,⟨true,1696431734⟩⟩,
        ⟨⟨false,165885870⟩,⟨false,166413740⟩⟩, ⟨⟨true,16738163⟩,⟨true,16672340⟩⟩,
        ⟨⟨false,1710486⟩,⟨false,1718790⟩⟩, ⟨⟨true,179314⟩,⟨true,178117⟩⟩,
        ⟨⟨false,18702⟩,⟨false,19050⟩⟩, ⟨⟨true,2142⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3054606882890⟩,⟨false,3055247548869⟩⟩,
        ⟨⟨true,206677330930⟩,⟨true,206435914303⟩⟩,
        ⟨⟨false,18266620768⟩,⟨false,18299241086⟩⟩, ⟨⟨true,1709002924⟩,⟨true,1704799578⟩⟩,
        ⟨⟨false,166744457⟩,⟨false,167274503⟩⟩, ⟨⟨true,16827926⟩,⟨true,16761803⟩⟩,
        ⟨⟨false,1719923⟩,⟨false,1728262⟩⟩, ⟨⟨true,180327⟩,⟨true,179118⟩⟩,
        ⟨⟨false,18811⟩,⟨false,19155⟩⟩, ⟨⟨true,2153⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3188876225540⟩,⟨false,3189540970925⟩⟩, [
        ⟨⟨false,3179626751020⟩,⟨false,3180298779205⟩⟩,
        ⟨⟨true,200149088252⟩,⟨true,199898884805⟩⟩,
        ⟨⟨false,18433315867⟩,⟨false,18466533836⟩⟩, ⟨⟨true,1689209447⟩,⟨true,1684973906⟩⟩,
        ⟨⟨false,166423827⟩,⟨false,166954836⟩⟩, ⟨⟨true,16712109⟩,⟨true,16646052⟩⟩,
        ⟨⟨false,1711758⟩,⟨false,1720119⟩⟩, ⟨⟨true,179272⟩,⟨true,178027⟩⟩,
        ⟨⟨false,18686⟩,⟨false,19082⟩⟩, ⟨⟨true,2158⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3188876225540⟩,⟨false,3189540970925⟩⟩,
        ⟨⟨true,200994758761⟩,⟨true,200744482380⟩⟩,
        ⟨⟨false,18516837761⟩,⟨false,18550130905⟩⟩, ⟨⟨true,1697578530⟩,⟨true,1693328643⟩⟩,
        ⟨⟨false,167283063⟩,⟨false,167816249⟩⟩, ⟨⟨true,16801836⟩,⟨true,16735481⟩⟩,
        ⟨⟨false,1721198⟩,⟨false,1729592⟩⟩, ⟨⟨true,180285⟩,⟨true,179028⟩⟩,
        ⟨⟨false,18795⟩,⟨false,19187⟩⟩, ⟨⟨true,2169⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3268713447888⟩,⟨false,3269399116494⟩⟩, [
        ⟨⟨false,3259253852702⟩,⟨false,3259947100329⟩⟩,
        ⟨⟨true,194413143352⟩,⟨true,194157167495⟩⟩,
        ⟨⟨false,18852303360⟩,⟨false,18886269494⟩⟩, ⟨⟨true,1658180842⟩,⟨true,1653868758⟩⟩,
        ⟨⟨false,168752019⟩,⟨false,169290802⟩⟩, ⟨⟨true,16535236⟩,⟨true,16468381⟩⟩,
        ⟨⟨false,1725340⟩,⟨false,1733810⟩⟩, ⟨⟨true,178240⟩,⟨true,176940⟩⟩,
        ⟨⟨false,18745⟩,⟨false,19190⟩⟩, ⟨⟨true,2173⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3268713447888⟩,⟨false,3269399116494⟩⟩,
        ⟨⟨true,195243253931⟩,⟨true,194987213782⟩⟩,
        ⟨⟨false,18936992993⟩,⟨false,18971034309⟩⟩, ⟨⟨true,1666461186⟩,⟨true,1662134696⟩⟩,
        ⟨⟨false,169618075⟩,⟨false,170159048⟩⟩, ⟨⟨true,16624431⟩,⟨true,16557278⟩⟩,
        ⟨⟨false,1734820⟩,⟨false,1743322⟩⟩, ⟨⟨true,179250⟩,⟨true,177938⟩⟩,
        ⟨⟨false,18855⟩,⟨false,19295⟩⟩, ⟨⟨true,2184⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3314794126750⟩,⟨false,3315495747188⟩⟩, [
        ⟨⟨false,3305093838515⟩,⟨false,3305803249607⟩⟩,
        ⟨⟨true,189740993223⟩,⟨true,189481219188⟩⟩,
        ⟨⟨false,19331848267⟩,⟨false,19366485989⟩⟩, ⟨⟨true,1608612064⟩,⟨true,1604204236⟩⟩,
        ⟨⟨false,173911540⟩,⟨false,174462864⟩⟩, ⟨⟨true,15994576⟩,⟨true,15926042⟩⟩,
        ⟨⟨false,1782359⟩,⟨false,1791068⟩⟩, ⟨⟨true,172207⟩,⟨true,170838⟩⟩,
        ⟨⟨false,19367⟩,⟨false,19863⟩⟩, ⟨⟨true,2126⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3314794126750⟩,⟨false,3315495747188⟩⟩,
        ⟨⟨true,190546224696⟩,⟨true,190286392324⟩⟩,
        ⟨⟨false,19419127628⟩,⟨false,19453841175⟩⟩, ⟨⟨true,1616620986⟩,⟨true,1612198573⟩⟩,
        ⟨⟨false,174806226⟩,⟨false,175359780⟩⟩, ⟨⟨true,16080732⟩,⟨true,16011892⟩⟩,
        ⟨⟨false,1792162⟩,⟨false,1800904⟩⟩, ⟨⟨true,173184⟩,⟨true,171799⟩⟩,
        ⟨⟨false,19481⟩,⟨false,19971⟩⟩, ⟨⟨true,2137⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3100301530729⟩,⟨false,3101617565124⟩⟩, [
        ⟨⟨false,3082847404726⟩,⟨false,3084170149420⟩⟩,
        ⟨⟨true,326759789810⟩,⟨true,326405545040⟩⟩,
        ⟨⟨false,34769777396⟩,⟨false,34831867603⟩⟩, ⟨⟨true,3734992437⟩,⟨true,3725564445⟩⟩,
        ⟨⟨false,401441352⟩,⟨false,402774225⟩⟩, ⟨⟨true,43669394⟩,⟨true,43488678⟩⟩,
        ⟨⟨false,4735117⟩,⟨false,4758996⟩⟩, ⟨⟨true,521147⟩,⟨true,518023⟩⟩,
        ⟨⟨false,56914⟩,⟨false,57342⟩⟩, ⟨⟨true,6351⟩,⟨true,6262⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3100301530729⟩,⟨false,3101617565124⟩⟩,
        ⟨⟨true,328630723719⟩,⟨true,328275804320⟩⟩,
        ⟨⟨false,34971310027⟩,⟨false,35033631612⟩⟩, ⟨⟨true,3756868610⟩,⟨true,3747397426⟩⟩,
        ⟨⟨false,403818647⟩,⟨false,405158294⟩⟩, ⟨⟨true,43930468⟩,⟨true,43748768⟩⟩,
        ⟨⟨false,4763702⟩,⟨false,4787712⟩⟩, ⟨⟨true,524320⟩,⟨true,521176⟩⟩,
        ⟨⟨false,57261⟩,⟨false,57695⟩⟩, ⟨⟨true,6391⟩,⟨true,6299⟩⟩,
        ⟨⟨false,677⟩,⟨false,730⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4727438024017⟩,⟨false,4729329259654⟩⟩, [
        ⟨⟨false,4705131159369⟩,⟨false,4707032535014⟩⟩,
        ⟨⟨true,451474334569⟩,⟨true,450962092119⟩⟩,
        ⟨⟨false,44445767060⟩,⟨false,44529721982⟩⟩, ⟨⟨true,4497518840⟩,⟨true,4485560326⟩⟩,
        ⟨⟨false,461749673⟩,⟨false,463352666⟩⟩, ⟨⟨true,48528003⟩,⟨true,48319682⟩⟩,
        ⟨⟨false,5125435⟩,⟨false,5152084⟩⟩, ⟨⟨true,553216⟩,⟨true,549793⟩⟩,
        ⟨⟨false,59501⟩,⟨false,59994⟩⟩, ⟨⟨true,6592⟩,⟨true,6453⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4727438024017⟩,⟨false,4729329259654⟩⟩,
        ⟨⟨true,453726575661⟩,⟨true,453213517357⟩⟩,
        ⟨⟨false,44677547378⟩,⟨false,44761779649⟩⟩, ⟨⟨true,4521824729⟩,⟨true,4509816378⟩⟩,
        ⟨⟨false,464322751⟩,⟨false,465933311⟩⟩, ⟨⟨true,48805108⟩,⟨true,48595714⟩⟩,
        ⟨⟨false,5155330⟩,⟨false,5182117⟩⟩, ⟨⟨true,556499⟩,⟨true,553052⟩⟩,
        ⟨⟨false,59856⟩,⟨false,60354⟩⟩, ⟨⟨true,6633⟩,⟨true,6490⟩⟩,
        ⟨⟨false,673⟩,⟨false,775⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5553563118058⟩,⟨false,5555688362385⟩⟩, [
        ⟨⟨false,5530297118486⟩,⟨false,5532433726371⟩⟩,
        ⟨⟨true,490659670316⟩,⟨true,490078000462⟩⟩,
        ⟨⟨false,46358286422⟩,⟨false,46448817127⟩⟩, ⟨⟨true,4594089518⟩,⟨true,4581624996⟩⟩,
        ⟨⟨false,466686794⟩,⟨false,468325685⟩⟩, ⟨⟨true,48789115⟩,⟨true,48578316⟩⟩,
        ⟨⟨false,5139185⟩,⟨false,5166032⟩⟩, ⟨⟨true,553992⟩,⟨true,550514⟩⟩,
        ⟨⟨false,59521⟩,⟨false,60062⟩⟩, ⟨⟨true,6624⟩,⟨true,6437⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5553563118058⟩,⟨false,5555688362385⟩⟩,
        ⟨⟨true,492960117281⟩,⟨true,492377602361⟩⟩,
        ⟨⟨false,46592542754⟩,⟨false,46683357299⟩⟩, ⟨⟨true,4618525745⟩,⟨true,4606010768⟩⟩,
        ⟨⟨false,469266779⟩,⟨false,470913284⟩⟩, ⟨⟨true,49066594⟩,⟨true,48854723⟩⟩,
        ⟨⟨false,5169103⟩,⟨false,5196086⟩⟩, ⟨⟨true,557275⟩,⟨true,553773⟩⟩,
        ⟨⟨false,59876⟩,⟨false,60422⟩⟩, ⟨⟨true,6665⟩,⟨true,6474⟩⟩,
        ⟨⟨false,657⟩,⟨false,807⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5959323213792⟩,⟨false,5961535190076⟩⟩, [
        ⟨⟨false,5935978271772⟩,⟨false,5938201795351⟩⟩,
        ⟨⟨true,497893635780⟩,⟨true,497281524675⟩⟩,
        ⟨⟨false,46515306982⟩,⟨false,46607151143⟩⟩, ⟨⟨true,4597896138⟩,⟨true,4585382985⟩⟩,
        ⟨⟨false,466781545⟩,⟨false,468422205⟩⟩, ⟨⟨true,48791668⟩,⟨true,48580770⟩⟩,
        ⟨⟨false,5139232⟩,⟨false,5166127⟩⟩, ⟨⟨true,554024⟩,⟨true,550498⟩⟩,
        ⟨⟨false,59505⟩,⟨false,60094⟩⟩, ⟨⟨true,6656⟩,⟨true,6421⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5959323213792⟩,⟨false,5961535190076⟩⟩,
        ⟨⟨true,500195976764⟩,⟨true,499583015462⟩⟩,
        ⟨⟨false,46749610946⟩,⟨false,46841739333⟩⟩, ⟨⟨true,4622333624⟩,⟨true,4609769999⟩⟩,
        ⟨⟨false,469361563⟩,⟨false,471009838⟩⟩, ⟨⟨true,49069147⟩,⟨true,48857178⟩⟩,
        ⟨⟨false,5169150⟩,⟨false,5196181⟩⟩, ⟨⟨true,557307⟩,⟨true,553757⟩⟩,
        ⟨⟨false,59860⟩,⟨false,60454⟩⟩, ⟨⟨true,6697⟩,⟨true,6458⟩⟩,
        ⟨⟨false,641⟩,⟨false,839⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6152110403011⟩,⟨false,6154364787233⟩⟩, [
        ⟨⟨false,6128744182677⟩,⟨false,6131010224967⟩⟩,
        ⟨⟨true,495563276529⟩,⟨true,494937594728⟩⟩,
        ⟨⟨false,46557580941⟩,⟨false,46649758903⟩⟩, ⟨⟨true,4597012442⟩,⟨true,4584488875⟩⟩,
        ⟨⟨false,466801485⟩,⟨false,468442513⟩⟩, ⟨⟨true,48791216⟩,⟨true,48580264⟩⟩,
        ⟨⟨false,5139224⟩,⟨false,5166167⟩⟩, ⟨⟨true,554041⟩,⟨true,550467⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60126⟩⟩, ⟨⟨true,6673⟩,⟨true,6390⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6152110403011⟩,⟨false,6154364787233⟩⟩,
        ⟨⟨true,497865171711⟩,⟨true,497238642302⟩⟩,
        ⟨⟨false,46791894965⟩,⟨false,46884357157⟩⟩, ⟨⟨true,4621449692⟩,⟨true,4608875649⟩⟩,
        ⟨⟨false,469381506⟩,⟨false,471030153⟩⟩, ⟨⟨true,49068695⟩,⟨true,48856672⟩⟩,
        ⟨⟨false,5169142⟩,⟨false,5196221⟩⟩, ⟨⟨true,557324⟩,⟨true,553726⟩⟩,
        ⟨⟨false,59844⟩,⟨false,60486⟩⟩, ⟨⟨true,6714⟩,⟨true,6427⟩⟩,
        ⟨⟨false,625⟩,⟨false,871⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6240717295225⟩,⟨false,6243000361063⟩⟩, [
        ⟨⟨false,6217268414285⟩,⟨false,6219563359334⟩⟩,
        ⟨⟨true,491821039089⟩,⟨true,491189122591⟩⟩,
        ⟨⟨false,46722347324⟩,⟨false,46815013778⟩⟩, ⟨⟨true,4589475616⟩,⟨true,4576920939⟩⟩,
        ⟨⟨false,467158161⟩,⟨false,468801268⟩⟩, ⟨⟨true,48773844⟩,⟨true,48562728⟩⟩,
        ⟨⟨false,5140068⟩,⟨false,5167068⟩⟩, ⟨⟨true,554019⟩,⟨true,550397⟩⟩,
        ⟨⟨false,59473⟩,⟨false,60158⟩⟩, ⟨⟨true,6689⟩,⟨true,6358⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6240717295225⟩,⟨false,6243000361063⟩⟩,
        ⟨⟨true,494119153552⟩,⟨true,493486394153⟩⟩,
        ⟨⟨false,46956840363⟩,⟨false,47049790952⟩⟩, ⟨⟨true,4613904137⟩,⟨true,4601298977⟩⟩,
        ⟨⟨false,469738617⟩,⟨false,471389347⟩⟩, ⟨⟨true,49051299⟩,⟨true,48839111⟩⟩,
        ⟨⟨false,5169989⟩,⟨false,5197122⟩⟩, ⟨⟨true,557302⟩,⟨true,553656⟩⟩,
        ⟨⟨false,59828⟩,⟨false,60518⟩⟩, ⟨⟨true,6730⟩,⟨true,6395⟩⟩,
        ⟨⟨false,609⟩,⟨false,903⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6280113827019⟩,⟨false,6282413806742⟩⟩, [
        ⟨⟨false,6256559272211⟩,⟨false,6258871285573⟩⟩,
        ⟨⟨true,488963912087⟩,⟨true,488329017991⟩⟩,
        ⟨⟨false,46933039224⟩,⟨false,47026109596⟩⟩, ⟨⟨true,4573718440⟩,⟨true,4561121382⟩⟩,
        ⟨⟨false,468352867⟩,⟨false,470000059⟩⟩, ⟨⟨true,48682090⟩,⟨true,48470540⟩⟩,
        ⟨⟨false,5147184⟩,⟨false,5174265⟩⟩, ⟨⟨true,553480⟩,⟨true,549810⟩⟩,
        ⟨⟨false,59493⟩,⟨false,60226⟩⟩, ⟨⟨true,6705⟩,⟨true,6326⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6280113827019⟩,⟨false,6282413806742⟩⟩,
        ⟨⟨true,491254123621⟩,⟨true,490618391113⟩⟩,
        ⟨⟨false,47168131472⟩,⟨false,47261486097⟩⟩, ⟨⟨true,4598100922⟩,⟨true,4585453349⟩⟩,
        ⟨⟨false,470936905⟩,⟨false,472591723⟩⟩, ⟨⟨true,48959259⟩,⟨true,48746641⟩⟩,
        ⟨⟨false,5177127⟩,⟨false,5204342⟩⟩, ⟨⟨true,556763⟩,⟨true,553066⟩⟩,
        ⟨⟨false,59848⟩,⟨false,60586⟩⟩, ⟨⟨true,6746⟩,⟨true,6363⟩⟩,
        ⟨⟨false,593⟩,⟨false,935⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6297059137423⟩,⟨false,6299368214465⟩⟩, [
        ⟨⟨false,6273413473653⟩,⟨false,6275734661167⟩⟩,
        ⟨⟨true,487221032622⟩,⟨true,486584501790⟩⟩,
        ⟨⟨false,47114542122⟩,⟨false,47207880266⟩⟩, ⟨⟨true,4554682066⟩,⟨true,4542045327⟩⟩,
        ⟨⟨false,470363720⟩,⟨false,472016246⟩⟩, ⟨⟨true,48468191⟩,⟨true,48255939⟩⟩,
        ⟨⟨false,5170074⟩,⟨false,5197284⟩⟩, ⟨⟨true,551034⟩,⟨true,547307⟩⟩,
        ⟨⟨false,59740⟩,⟨false,60521⟩⟩, ⟨⟨true,6701⟩,⟨true,6274⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6297059137423⟩,⟨false,6299368214465⟩⟩,
        ⟨⟨true,489501687590⟩,⟨true,488864321607⟩⟩,
        ⟨⟨false,47350643814⟩,⟨false,47444266594⟩⟩, ⟨⟨true,4578957159⟩,⟨true,4566269810⟩⟩,
        ⟨⟨false,472959261⟩,⟨false,474619429⟩⟩, ⟨⟨true,48744121⟩,⟨true,48530797⟩⟩,
        ⟨⟨false,5200152⟩,⟨false,5227497⟩⟩, ⟨⟨true,554300⟩,⟨true,550546⟩⟩,
        ⟨⟨false,60095⟩,⟨false,60881⟩⟩, ⟨⟨true,6742⟩,⟨true,6311⟩⟩,
        ⟨⟨false,577⟩,⟨false,967⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,306594588514⟩,⟨true,296022361324⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,306594588514⟩,⟨true,296022361324⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z37B1
