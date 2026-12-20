import Discharge.CalEarly.P2Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z22B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z22D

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

private def midA : Iv := ⟨⟨false,14630648564051⟩,⟨false,14632728078853⟩⟩
private def halfA : Iv := ⟨⟨false,3795299746503⟩,⟨false,3795347772864⟩⟩
private def midB : Iv := ⟨⟨false,22433252820577⟩,⟨false,22435448548470⟩⟩
private def halfB : Iv := ⟨⟨false,4007304510017⟩,⟨false,4007372696757⟩⟩
private def midDiff : Iv := ⟨⟨true,7802720469619⟩,⟨true,7802604256524⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886038781944⟩,⟨true,3885979252099⟩⟩,
    ⟨⟨false,129392499217⟩,⟨false,129392931042⟩⟩, ⟨⟨false,815823529⟩,⟨false,815921616⟩⟩,
    ⟨⟨true,15746426⟩,⟨true,15745395⟩⟩, ⟨⟨true,771735⟩,⟨true,771667⟩⟩,
    ⟨⟨false,15039⟩,⟨false,15044⟩⟩, ⟨⟨false,811⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885977049373⟩,⟨false,3886041017162⟩⟩,
    ⟨⟨false,131934526539⟩,⟨false,131935524659⟩⟩, ⟨⟨false,1168536213⟩,⟨false,1168634092⟩⟩,
    ⟨⟨true,13627373⟩,⟨true,13627233⟩⟩, ⟨⟨true,1037157⟩,⟨true,1037057⟩⟩,
    ⟨⟨false,10984⟩,⟨false,10988⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1147621820826⟩,⟨false,1147946394833⟩⟩, [
        ⟨⟨false,1141457396549⟩,⟨false,1141785603636⟩⟩,
        ⟨⟨true,118133248056⟩,⟨true,118029259252⟩⟩,
        ⟨⟨false,12281916222⟩,⟨false,12300574331⟩⟩, ⟨⟨true,1288739981⟩,⟨true,1285908644⟩⟩,
        ⟨⟨false,135433666⟩,⟨false,135830394⟩⟩, ⟨⟨true,14398353⟩,⟨true,14345223⟩⟩,
        ⟨⟨false,1527675⟩,⟨false,1534610⟩⟩, ⟨⟨true,164423⟩,⟨true,163508⟩⟩,
        ⟨⟨false,17572⟩,⟨false,17716⟩⟩, ⟨⟨true,1937⟩,⟨true,1876⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1147621820826⟩,⟨false,1147946394833⟩⟩,
        ⟨⟨true,118778741354⟩,⟨true,118674689522⟩⟩,
        ⟨⟨false,12349895846⟩,⟨false,12368610170⟩⟩, ⟨⟨true,1295952162⟩,⟨true,1293109311⟩⟩,
        ⟨⟨false,136200519⟩,⟨false,136599102⟩⟩, ⟨⟨true,14480708⟩,⟨true,14427311⟩⟩,
        ⟨⟨false,1536504⟩,⟨false,1543478⟩⟩, ⟨⟨true,165381⟩,⟨true,164462⟩⟩,
        ⟨⟨false,17677⟩,⟨false,17820⟩⟩, ⟨⟨true,1950⟩,⟨true,1890⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1941082676853⟩,⟨false,1941581134552⟩⟩, [
        ⟨⟨false,1932681103424⟩,⟨false,1933185291931⟩⟩,
        ⟨⟨true,177244593535⟩,⟨true,177078515042⟩⟩,
        ⟨⟨false,16743135307⟩,⟨false,16770542782⟩⟩, ⟨⟨true,1630739216⟩,⟨true,1626901869⟩⟩,
        ⟨⟨false,161783165⟩,⟨false,162285800⟩⟩, ⟨⟨true,16465763⟩,⟨true,16401979⟩⟩,
        ⟨⟨false,1689700⟩,⟨false,1697700⟩⟩, ⟨⟨true,177412⟩,⟨true,176367⟩⟩,
        ⟨⟨false,18581⟩,⟨false,18779⟩⟩, ⟨⟨true,2046⟩,⟨true,1935⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1941082676853⟩,⟨false,1941581134552⟩⟩,
        ⟨⟨true,178061098579⟩,⟨true,177894945636⟩⟩,
        ⟨⟨false,16824328934⟩,⟨false,16851807724⟩⟩, ⟨⟨true,1638985237⟩,⟨true,1635134007⟩⟩,
        ⟨⟨false,162631285⟩,⟨false,163136059⟩⟩, ⟨⟨true,16554605⟩,⟨true,16490523⟩⟩,
        ⟨⟨false,1699045⟩,⟨false,1707088⟩⟩, ⟨⟨true,178412⟩,⟨true,177360⟩⟩,
        ⟨⟨false,18688⟩,⟨false,18886⟩⟩, ⟨⟨true,2059⟩,⟨true,1949⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2473616436226⟩,⟨false,2474197998707⟩⟩, [
        ⟨⟨false,2464640132046⟩,⟨false,2465228329271⟩⟩,
        ⟨⟨true,201571547560⟩,⟨true,201368407079⟩⟩,
        ⟨⟨false,17889236323⟩,⟨false,17920166205⟩⟩, ⟨⟨true,1686670823⟩,⟨true,1682566945⟩⟩,
        ⟨⟨false,164554674⟩,⟨false,165075821⟩⟩, ⟨⟨true,16607911⟩,⟨true,16542869⟩⟩,
        ⟨⟨false,1696973⟩,⟨false,1705088⟩⟩, ⟨⟨true,177823⟩,⟨true,176726⟩⟩,
        ⟨⟨false,18581⟩,⟨false,18827⟩⟩, ⟨⟨true,2078⟩,⟨true,1919⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2473616436226⟩,⟨false,2474197998707⟩⟩,
        ⟨⟨true,202415972488⟩,⟨true,202212751448⟩⟩,
        ⟨⟨false,17971819757⟩,⟨false,18002823931⟩⟩, ⟨⟨true,1694987799⟩,⟨true,1690869742⟩⟩,
        ⟨⟨false,165406447⟩,⟨false,165929759⟩⟩, ⟨⟨true,16696946⟩,⟨true,16631604⟩⟩,
        ⟨⟨false,1706326⟩,⟨false,1714485⟩⟩, ⟨⟨true,178823⟩,⟨true,177719⟩⟩,
        ⟨⟨false,18688⟩,⟨false,18934⟩⟩, ⟨⟨true,2091⟩,⟨true,1933⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2820563865607⟩,⟨false,2821177885486⟩⟩, [
        ⟨⟨false,2811527815441⟩,⟨false,2812148635841⟩⟩,
        ⟨⟨true,207317345687⟩,⟨true,207091801735⟩⟩,
        ⟨⟨false,18008077776⟩,⟨false,18039943647⟩⟩, ⟨⟨true,1689437948⟩,⟨true,1685300665⟩⟩,
        ⟨⟨false,164621203⟩,⟨false,165143536⟩⟩, ⟨⟨true,16609650⟩,⟨true,16544531⟩⟩,
        ⟨⟨false,1696996⟩,⟨false,1705159⟩⟩, ⟨⟨true,177855⟩,⟨true,176710⟩⟩,
        ⟨⟨false,18565⟩,⟨false,18859⟩⟩, ⟨⟨true,2110⟩,⟨true,1903⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2820563865607⟩,⟨false,2821177885486⟩⟩,
        ⟨⟨true,208163147518⟩,⟨true,207937520027⟩⟩,
        ⟨⟨false,18090694652⟩,⟨false,18122635063⟩⟩, ⟨⟨true,1697755777⟩,⟨true,1693604307⟩⟩,
        ⟨⟨false,165472998⟩,⟨false,165997495⟩⟩, ⟨⟨true,16698686⟩,⟨true,16633266⟩⟩,
        ⟨⟨false,1706349⟩,⟨false,1714556⟩⟩, ⟨⟨true,178855⟩,⟨true,177703⟩⟩,
        ⟨⟨false,18672⟩,⟨false,18966⟩⟩, ⟨⟨true,2123⟩,⟨true,1917⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3039976077165⟩,⟨false,3040611446607⟩⟩, [
        ⟨⟨false,3030914100427⟩,⟨false,3031556387243⟩⟩,
        ⟨⟨true,204511856329⟩,⟨true,204272419723⟩⟩,
        ⟨⟨false,18059612208⟩,⟨false,18091869574⟩⟩, ⟨⟨true,1688357014⟩,⟨true,1684207151⟩⟩,
        ⟨⟨false,164645550⟩,⟨false,165168325⟩⟩, ⟨⟨true,16609095⟩,⟨true,16543920⟩⟩,
        ⟨⟨false,1696991⟩,⟨false,1705202⟩⟩, ⟨⟨true,177871⟩,⟨true,176678⟩⟩,
        ⟨⟨false,18549⟩,⟨false,18891⟩⟩, ⟨⟨true,2126⟩,⟨true,1871⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3039976077165⟩,⟨false,3040611446607⟩⟩,
        ⟨⟨true,205357112842⟩,⟨true,205117595971⟩⟩,
        ⟨⟨false,18142241337⟩,⟨false,18174573308⟩⟩, ⟨⟨true,1696674554⟩,⟨true,1692510504⟩⟩,
        ⟨⟨false,165497352⟩,⟨false,166022292⟩⟩, ⟨⟨true,16698131⟩,⟨true,16632655⟩⟩,
        ⟨⟨false,1706344⟩,⟨false,1714599⟩⟩, ⟨⟨true,178871⟩,⟨true,177671⟩⟩,
        ⟨⟨false,18656⟩,⟨false,18998⟩⟩, ⟨⟨true,2139⟩,⟨true,1885⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3174666279851⟩,⟨false,3175325709109⟩⟩, [
        ⟨⟨false,3165478531146⟩,⟨false,3166145184159⟩⟩,
        ⟨⟨true,198816784924⟩,⟨true,198568473613⟩⟩,
        ⟨⟨false,18310377749⟩,⟨false,18343308427⟩⟩, ⟨⟨true,1676907779⟩,⟨true,1672711343⟩⟩,
        ⟨⟨false,165185312⟩,⟨false,165711230⟩⟩, ⟨⟨true,16582950⟩,⟨true,16517544⟩⟩,
        ⟨⟨false,1698267⟩,⟨false,1706538⟩⟩, ⟨⟨true,177829⟩,⟨true,176588⟩⟩,
        ⟨⟨false,18533⟩,⟨false,18923⟩⟩, ⟨⟨true,2142⟩,⟨true,1839⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3174666279851⟩,⟨false,3175325709109⟩⟩,
        ⟨⟨true,199656297840⟩,⟨true,199407914386⟩⟩,
        ⟨⟨false,18393277779⟩,⟨false,18426282917⟩⟩, ⟨⟨true,1685212197⟩,⟨true,1681001542⟩⟩,
        ⟨⟨false,166037762⟩,⟨false,166565853⟩⟩, ⟨⟨true,16671953⟩,⟨true,16606245⟩⟩,
        ⟨⟨false,1707622⟩,⟨false,1715935⟩⟩, ⟨⟨true,178829⟩,⟨true,177581⟩⟩,
        ⟨⟨false,18640⟩,⟨false,19030⟩⟩, ⟨⟨true,2155⟩,⟨true,1853⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3254927510102⟩,⟨false,3255607913122⟩⟩, [
        ⟨⟨false,3245528531253⟩,⟨false,3246216454910⟩⟩,
        ⟨⟨true,193050447977⟩,⟨true,192796344178⟩⟩,
        ⟨⟨false,18731579412⟩,⟨false,18765260396⟩⟩, ⟨⟨true,1645715752⟩,⟨true,1641442555⟩⟩,
        ⟨⟨false,167525713⟩,⟨false,168059427⟩⟩, ⟨⟨true,16405155⟩,⟨true,16338946⟩⟩,
        ⟨⟨false,1711916⟩,⟨false,1720298⟩⟩, ⟨⟨true,176790⟩,⟨true,175495⟩⟩,
        ⟨⟨false,18593⟩,⟨false,19031⟩⟩, ⟨⟨true,2157⟩,⟨true,1806⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3254927510102⟩,⟨false,3255607913122⟩⟩,
        ⟨⟨true,193874319064⟩,⟨true,193620151797⟩⟩,
        ⟨⟨false,18815653305⟩,⟨false,18849408749⟩⟩, ⟨⟨true,1653930968⟩,⟨true,1649643491⟩⟩,
        ⟨⟨false,168385017⟩,⟨false,168920925⟩⟩, ⟨⟨true,16493624⟩,⟨true,16427112⟩⟩,
        ⟨⟨false,1721316⟩,⟨false,1729736⟩⟩, ⟨⟨true,177787⟩,⟨true,176486⟩⟩,
        ⟨⟨false,18700⟩,⟨false,19138⟩⟩, ⟨⟨true,2170⟩,⟨true,1820⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3301354461152⟩,⟨false,3302050898635⟩⟩, [
        ⟨⟨false,3291713008187⟩,⟨false,3292417178846⟩⟩,
        ⟨⟨true,188343448368⟩,⟨true,188085523208⟩⟩,
        ⟨⟨false,19214674298⟩,⟨false,19249030510⟩⟩, ⟨⟨true,1595782868⟩,⟨true,1591413446⟩⟩,
        ⟨⟨false,172722825⟩,⟨false,173269144⟩⟩, ⟨⟨true,15860587⟩,⟨true,15792691⟩⟩,
        ⟨⟨false,1769343⟩,⟨false,1777966⟩⟩, ⟨⟨true,170714⟩,⟨true,169350⟩⟩,
        ⟨⟨false,19221⟩,⟨false,19711⟩⟩, ⟨⟨true,2110⟩,⟨true,1711⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3301354461152⟩,⟨false,3302050898635⟩⟩,
        ⟨⟨true,189142257675⟩,⟨true,188884275023⟩⟩,
        ⟨⟨false,19301356783⟩,⟨false,19335788098⟩⟩, ⟨⟨true,1603724705⟩,⟨true,1599340822⟩⟩,
        ⟨⟨false,173610969⟩,⟨false,174159513⟩⟩, ⟨⟨true,15945999⟩,⟨true,15877791⟩⟩,
        ⟨⟨false,1779069⟩,⟨false,1787731⟩⟩, ⟨⟨true,171677⟩,⟨true,170303⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19820⟩⟩, ⟨⟨true,2123⟩,⟨true,1725⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3072922499619⟩,⟨false,3074223621319⟩⟩, [
        ⟨⟨false,3055631248636⟩,⟨false,3056939675283⟩⟩,
        ⟨⟨true,323792285102⟩,⟨true,323435774933⟩⟩,
        ⟨⟨false,34444120626⟩,⟨false,34506821408⟩⟩, ⟨⟨true,3699212673⟩,⟨true,3689683346⟩⟩,
        ⟨⟨false,397469846⟩,⟨false,398817108⟩⟩, ⟨⟨true,43229782⟩,⟨true,43047169⟩⟩,
        ⟨⟨false,4685833⟩,⟨false,4709947⟩⟩, ⟨⟨true,515654⟩,⟨true,512498⟩⟩,
        ⟨⟨false,56292⟩,⟨false,56725⟩⟩, ⟨⟨true,6280⟩,⟨true,6191⟩⟩,
        ⟨⟨false,662⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3072922499619⟩,⟨false,3074223621319⟩⟩,
        ⟨⟨true,325645226641⟩,⟨true,325288085709⟩⟩,
        ⟨⟨false,34643666326⟩,⟨false,34706595708⟩⟩, ⟨⟨true,3720867820⟩,⟨true,3711295410⟩⟩,
        ⟨⟨false,399822478⟩,⟨false,401176519⟩⟩, ⟨⟨true,43488091⟩,⟨true,43304498⟩⟩,
        ⟨⟨false,4714104⟩,⟨false,4738357⟩⟩, ⟨⟨true,518792⟩,⟨true,515618⟩⟩,
        ⟨⟨false,56637⟩,⟨false,57073⟩⟩, ⟨⟨true,6319⟩,⟨true,6230⟩⟩,
        ⟨⟨false,666⟩,⟨false,724⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4689643083037⟩,⟨false,4691513896520⟩⟩, [
        ⟨⟨false,4667532942358⟩,⟨false,4669414716375⟩⟩,
        ⟨⟨true,447672371579⟩,⟨true,447156002459⟩⟩,
        ⟨⟨false,44052148890⟩,⟨false,44137019034⟩⟩, ⟨⟨true,4456205707⟩,⟨true,4444110610⟩⟩,
        ⟨⟨false,457318347⟩,⟨false,458939324⟩⟩, ⟨⟨true,48050492⟩,⟨true,47839934⟩⟩,
        ⟨⟨false,5072953⟩,⟨false,5099868⟩⟩, ⟨⟨true,547458⟩,⟨true,543997⟩⟩,
        ⟨⟨false,58856⟩,⟨false,59355⟩⟩, ⟨⟨true,6519⟩,⟨true,6381⟩⟩,
        ⟨⟨false,658⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4689643083037⟩,⟨false,4691513896520⟩⟩,
        ⟨⟨true,449903834356⟩,⟨true,449386704588⟩⟩,
        ⟨⟨false,44281713088⟩,⟨false,44366857357⟩⟩, ⟨⟨true,4480271499⟩,⟨true,4468126678⟩⟩,
        ⟨⟨false,459865165⟩,⟨false,461493718⟩⟩, ⟨⟨true,48324701⟩,⟨true,48113068⟩⟩,
        ⟨⟨false,5102517⟩,⟨false,5129584⟩⟩, ⟨⟨true,550700⟩,⟨true,547224⟩⟩,
        ⟨⟨false,59212⟩,⟨false,59710⟩⟩, ⟨⟨true,6559⟩,⟨true,6420⟩⟩,
        ⟨⟨false,662⟩,⟨false,769⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5512519574790⟩,⟨false,5514622496572⟩⟩, [
        ⟨⟨false,5489454748263⟩,⟨false,5491569926598⟩⟩,
        ⟨⟨true,486689414109⟩,⟨true,486102406465⟩⟩,
        ⟨⟨false,45955647035⟩,⟨false,46047207435⟩⟩, ⟨⟨true,4552296353⟩,⟨true,4539687090⟩⟩,
        ⟨⟨false,462228660⟩,⟨false,463886062⟩⟩, ⟨⟨true,48310146⟩,⟨true,48097079⟩⟩,
        ⟨⟨false,5086621⟩,⟨false,5113733⟩⟩, ⟨⟨true,548229⟩,⟨true,544711⟩⟩,
        ⟨⟨false,58876⟩,⟨false,59423⟩⟩, ⟨⟨true,6551⟩,⟨true,6365⟩⟩,
        ⟨⟨false,642⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5512519574790⟩,⟨false,5514622496572⟩⟩,
        ⟨⟨true,488968839432⟩,⟨true,488381044091⟩⟩,
        ⟨⟨false,46187673990⟩,⟨false,46279514956⟩⟩, ⟨⟨true,4576491746⟩,⟨true,4563832140⟩⟩,
        ⟨⟨false,464782346⟩,⟨false,466447366⟩⟩, ⟨⟨true,48584728⟩,⟨true,48370582⟩⟩,
        ⟨⟨false,5116206⟩,⟨false,5143470⟩⟩, ⟨⟨true,551473⟩,⟨true,547940⟩⟩,
        ⟨⟨false,59232⟩,⟨false,59778⟩⟩, ⟨⟨true,6591⟩,⟨true,6404⟩⟩,
        ⟨⟨false,646⟩,⟨false,801⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5917701985872⟩,⟨false,5919891008221⟩⟩, [
        ⟨⟨false,5894558414747⟩,⟨false,5896759891171⟩⟩,
        ⟨⟨true,493908449672⟩,⟨true,493290300414⟩⟩,
        ⟨⟨false,46112246284⟩,⟨false,46205143983⟩⟩, ⟨⟨true,4556092004⟩,⟨true,4543433362⟩⟩,
        ⟨⟨false,462323078⟩,⟨false,463982269⟩⟩, ⟨⟨true,48312690⟩,⟨true,48099523⟩⟩,
        ⟨⟨false,5086668⟩,⟨false,5113828⟩⟩, ⟨⟨true,548261⟩,⟨true,544695⟩⟩,
        ⟨⟨false,58860⟩,⟨false,59455⟩⟩, ⟨⟨true,6583⟩,⟨true,6349⟩⟩,
        ⟨⟨false,626⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5917701985872⟩,⟨false,5919891008221⟩⟩,
        ⟨⟨true,496189763249⟩,⟨true,495570821346⟩⟩,
        ⟨⟨false,46344320717⟩,⟨false,46437499357⟩⟩, ⟨⟨true,4580288652⟩,⟨true,4567579649⟩⟩,
        ⟨⟨false,464876798⟩,⟨false,466543609⟩⟩, ⟨⟨true,48587273⟩,⟨true,48373026⟩⟩,
        ⟨⟨false,5116253⟩,⟨false,5143565⟩⟩, ⟨⟨true,551505⟩,⟨true,547924⟩⟩,
        ⟨⟨false,59216⟩,⟨false,59810⟩⟩, ⟨⟨true,6623⟩,⟨true,6388⟩⟩,
        ⟨⟨false,630⟩,⟨false,833⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6110706015101⟩,⟨false,6112937243801⟩⟩, [
        ⟨⟨false,6087541127774⟩,⟨false,6089784925920⟩⟩,
        ⟨⟨true,491574527713⟩,⟨true,490942431090⟩⟩,
        ⟨⟨false,46154586676⟩,⟨false,46247827636⟩⟩, ⟨⟨true,4555206959⟩,⟨true,4542537639⟩⟩,
        ⟨⟨false,462343046⟩,⟨false,464002613⟩⟩, ⟨⟨true,48312238⟩,⟨true,48099016⟩⟩,
        ⟨⟨false,5086660⟩,⟨false,5113868⟩⟩, ⟨⟨true,548278⟩,⟨true,544664⟩⟩,
        ⟨⟨false,58844⟩,⟨false,59487⟩⟩, ⟨⟨true,6600⟩,⟨true,6318⟩⟩,
        ⟨⟨false,610⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6110706015101⟩,⟨false,6112937243801⟩⟩,
        ⟨⟨true,493855394726⟩,⟨true,493222508090⟩⟩,
        ⟨⟨false,46386671185⟩,⟨false,46480193090⟩⟩, ⟨⟨true,4579403367⟩,⟨true,4566683685⟩⟩,
        ⟨⟨false,464896772⟩,⟨false,466563960⟩⟩, ⟨⟨true,48586821⟩,⟨true,48372519⟩⟩,
        ⟨⟨false,5116245⟩,⟨false,5143605⟩⟩, ⟨⟨true,551522⟩,⟨true,547893⟩⟩,
        ⟨⟨false,59200⟩,⟨false,59842⟩⟩, ⟨⟨true,6640⟩,⟨true,6357⟩⟩,
        ⟨⟨false,614⟩,⟨false,865⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6199641939561⟩,⟨false,6201901833875⟩⟩, [
        ⟨⟨false,6176394087285⟩,⟨false,6178666780105⟩⟩,
        ⟨⟨true,487818602124⟩,⟨true,487180077444⟩⟩,
        ⟨⟨false,46319945514⟩,⟨false,46413690974⟩⟩, ⟨⟨true,4547643608⟩,⟨true,4534942119⟩⟩,
        ⟨⟨false,462700944⟩,⟨false,464362655⟩⟩, ⟨⟨true,48294807⟩,⟨true,48081419⟩⟩,
        ⟨⟨false,5087510⟩,⟨false,5114771⟩⟩, ⟨⟨true,548256⟩,⟨true,544594⟩⟩,
        ⟨⟨false,58828⟩,⟨false,59519⟩⟩, ⟨⟨true,6616⟩,⟨true,6286⟩⟩,
        ⟨⟨false,594⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6199641939561⟩,⟨false,6201901833875⟩⟩,
        ⟨⟨true,490095674796⟩,⟨true,489456364985⟩⟩,
        ⟨⟨false,46552209663⟩,⟨false,46646235975⟩⟩, ⟨⟨true,4571831261⟩,⟨true,4559079393⟩⟩,
        ⟨⟨false,465255107⟩,⟨false,466924443⟩⟩, ⟨⟨true,48569368⟩,⟨true,48354897⟩⟩,
        ⟨⟨false,5117096⟩,⟨false,5144508⟩⟩, ⟨⟨true,551500⟩,⟨true,547822⟩⟩,
        ⟨⟨false,59184⟩,⟨false,59874⟩⟩, ⟨⟨true,6656⟩,⟨true,6325⟩⟩,
        ⟨⟨false,598⟩,⟨false,897⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6239288341278⟩,⟨false,6241565198734⟩⟩, [
        ⟨⟨false,6215934169216⟩,⟨false,6218223986076⟩⟩,
        ⟨⟨true,484943756283⟩,⟨true,484302159141⟩⟩,
        ⟨⟨false,46531914282⟩,⟨false,46626077168⟩⟩, ⟨⟨true,4531793189⟩,⟨true,4519047863⟩⟩,
        ⟨⟨false,463902544⟩,⟨false,465568485⟩⟩, ⟨⟨true,48202535⟩,⟨true,47988703⟩⟩,
        ⟨⟨false,5094666⟩,⟨false,5122008⟩⟩, ⟨⟨true,547717⟩,⟨true,544003⟩⟩,
        ⟨⟨false,58848⟩,⟨false,59587⟩⟩, ⟨⟨true,6632⟩,⟨true,6254⟩⟩,
        ⟨⟨false,578⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6239288341278⟩,⟨false,6241565198734⟩⟩,
        ⟨⟨true,487212878862⟩,⟨true,486570501302⟩⟩,
        ⟨⟨false,46764781129⟩,⟨false,46859224987⟩⟩, ⟨⟨true,4555934546⟩,⟨true,4543138798⟩⟩,
        ⟨⟨false,466460308⟩,⟨false,468133878⟩⟩, ⟨⟨true,48476815⟩,⟨true,48261898⟩⟩,
        ⟨⟨false,5124273⟩,⟨false,5151766⟩⟩, ⟨⟨true,550959⟩,⟨true,547229⟩⟩,
        ⟨⟨false,59204⟩,⟨false,59942⟩⟩, ⟨⟨true,6672⟩,⟨true,6293⟩⟩,
        ⟨⟨false,582⟩,⟨false,929⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6256386365711⟩,⟨false,6258672375990⟩⟩, [
        ⟨⟨false,6232940293378⟩,⟨false,6235239343988⟩⟩,
        ⟨⟨true,483185484739⟩,⟨true,482542205112⟩⟩,
        ⟨⟨false,46714986919⟩,⟨false,46809426761⟩⟩, ⟨⟨true,4512595649⟩,⟨true,4499809246⟩⟩,
        ⟨⟨false,465930054⟩,⟨false,467601519⟩⟩, ⟨⟨true,47986905⟩,⟨true,47772342⟩⟩,
        ⟨⟨false,5117739⟩,⟨false,5145212⟩⟩, ⟨⟨true,545250⟩,⟨true,541480⟩⟩,
        ⟨⟨false,59095⟩,⟨false,59882⟩⟩, ⟨⟨true,6628⟩,⟨true,6202⟩⟩,
        ⟨⟨false,562⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6256386365711⟩,⟨false,6258672375990⟩⟩,
        ⟨⟨true,485444969497⟩,⟨true,484800912923⟩⟩,
        ⟨⟨false,46948871597⟩,⟨false,47043592811⟩⟩, ⟨⟨true,4536628744⟩,⟨true,4523791822⟩⟩,
        ⟨⟨false,468499410⟩,⟨false,470178523⟩⟩, ⟨⟨true,48259933⟩,⟨true,48044288⟩⟩,
        ⟨⟨false,5147481⟩,⟨false,5175106⟩⟩, ⟨⟨true,548478⟩,⟨true,544692⟩⟩,
        ⟨⟨false,59452⟩,⟨false,60238⟩⟩, ⟨⟨true,6668⟩,⟨true,6241⟩⟩,
        ⟨⟨false,566⟩,⟨false,961⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,623761404219⟩,⟨true,613189177029⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,623761404219⟩,⟨true,613189177029⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z22B1
