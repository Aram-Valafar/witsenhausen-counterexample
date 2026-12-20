import Discharge.CalEarly.P2Z41D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z41B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z41D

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

private def midA : Iv := ⟨⟨false,14709574270703⟩,⟨false,14711652802390⟩⟩
private def halfA : Iv := ⟨⟨false,3797101967802⟩,⟨false,3797149760534⟩⟩
private def midB : Iv := ⟨⟨false,22516553969624⟩,⟨false,22518748297471⟩⟩
private def halfB : Iv := ⟨⟨false,4009877731113⟩,⟨false,4009945734551⟩⟩
private def midDiff : Iv := ⟨⟨true,7807095495083⟩,⟨true,7806979698918⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888305339191⟩,⟨true,3888245611981⟩⟩,
    ⟨⟨false,129408384747⟩,⟨false,129408811210⟩⟩, ⟨⟨false,819548690⟩,⟨false,819646680⟩⟩,
    ⟨⟨true,15707663⟩,⟨true,15706641⟩⟩, ⟨⟨true,774147⟩,⟨true,774079⟩⟩,
    ⟨⟨false,14973⟩,⟨false,14979⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888244841036⟩,⟨false,3888306142615⟩⟩,
    ⟨⟨false,131971883216⟩,⟨false,131972875475⟩⟩, ⟨⟨false,1172246445⟩,⟨false,1172344232⟩⟩,
    ⟨⟨true,13622459⟩,⟨true,13622327⟩⟩, ⟨⟨true,1040670⟩,⟨true,1040572⟩⟩,
    ⟨⟨false,10954⟩,⟨false,10958⟩⟩, ⟨⟨false,1346⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1158392674814⟩,⟨false,1158721024706⟩⟩, [
        ⟨⟨false,1152168354045⟩,⟨false,1152500382979⟩⟩,
        ⟨⟨true,119261642215⟩,⟨true,119156335512⟩⟩,
        ⟨⟨false,12401202049⟩,⟨false,12420100721⟩⟩, ⟨⟨true,1301472328⟩,⟨true,1298604170⟩⟩,
        ⟨⟨false,136792115⟩,⟨false,137194029⟩⟩, ⟨⟨true,14545155⟩,⟨true,14491326⟩⟩,
        ⟨⟨false,1543467⟩,⟨false,1550492⟩⟩, ⟨⟨true,166147⟩,⟨true,165226⟩⟩,
        ⟨⟨false,17759⟩,⟨false,17904⟩⟩, ⟨⟨true,1958⟩,⟨true,1900⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1158392674814⟩,⟨false,1158721024706⟩⟩,
        ⟨⟨true,119913511237⟩,⟨true,119808140671⟩⟩,
        ⟨⟨false,12469863815⟩,⟨false,12488819427⟩⟩, ⟨⟨true,1308758022⟩,⟨true,1305878204⟩⟩,
        ⟨⟨false,137566898⟩,⟨false,137970690⟩⟩, ⟨⟨true,14628373⟩,⟨true,14574275⟩⟩,
        ⟨⟨false,1552389⟩,⟨false,1559452⟩⟩, ⟨⟨true,167118⟩,⟨true,166187⟩⟩,
        ⟨⟨false,17864⟩,⟨false,18011⟩⟩, ⟨⟨true,1969⟩,⟨true,1912⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1957216849166⟩,⟨false,1957720805827⟩⟩, [
        ⟨⟨false,1948739295880⟩,⟨false,1949249050023⟩⟩,
        ⟨⟨true,178785429582⟩,⟨true,178617387861⟩⟩,
        ⟨⟨false,16894471255⟩,⟨false,16922210817⟩⟩, ⟨⟨true,1646001589⟩,⟨true,1642116851⟩⟩,
        ⟨⟨false,163341519⟩,⟨false,163850453⟩⟩, ⟨⟨true,16628676⟩,⟨true,16564075⟩⟩,
        ⟨⟨false,1706782⟩,⟨false,1714885⟩⟩, ⟨⟨true,179242⟩,⟨true,178190⟩⟩,
        ⟨⟨false,18775⟩,⟨false,18976⟩⟩, ⟨⟨true,2067⟩,⟨true,1960⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1957216849166⟩,⟨false,1957720805827⟩⟩,
        ⟨⟨true,179609574788⟩,⟨true,179441457659⟩⟩,
        ⟨⟨false,16976447337⟩,⟨false,17004259099⟩⟩, ⟨⟨true,1654329177⟩,⟨true,1650430383⟩⟩,
        ⟨⟨false,164198215⟩,⟨false,164709317⟩⟩, ⟨⟨true,16718431⟩,⟨true,16653534⟩⟩,
        ⟨⟨false,1716222⟩,⟨false,1724374⟩⟩, ⟨⟨true,180256⟩,⟨true,179194⟩⟩,
        ⟨⟨false,18886⟩,⟨false,19086⟩⟩, ⟨⟨true,2078⟩,⟨true,1972⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2491940376975⟩,⟨false,2492528177181⟩⟩, [
        ⟨⟨false,2482885377589⟩,⟨false,2483479885978⟩⟩,
        ⟨⟨true,203220126112⟩,⟨true,203014727569⟩⟩,
        ⟨⟨false,18045978664⟩,⟨false,18077268414⟩⟩, ⟨⟨true,1702213131⟩,⟨true,1698059756⟩⟩,
        ⟨⟨false,166127569⟩,⟨false,166655161⟩⟩, ⟨⟨true,16771607⟩,⟨true,16705735⟩⟩,
        ⟨⟨false,1714095⟩,⟨false,1722314⟩⟩, ⟨⟨true,179655⟩,⟨true,178552⟩⟩,
        ⟨⟨false,18775⟩,⟨false,19024⟩⟩, ⟨⟨true,2099⟩,⟨true,1944⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2491940376975⟩,⟨false,2492528177181⟩⟩,
        ⟨⟨true,204072330751⟩,⟨true,203866850668⟩⟩,
        ⟨⟨false,18129351856⟩,⟨false,18160716796⟩⟩, ⟨⟨true,1710612066⟩,⟨true,1706444333⟩⟩,
        ⟨⟨false,166987941⟩,⟨false,167517721⟩⟩, ⟨⟨true,16861555⟩,⟨true,16795388⟩⟩,
        ⟨⟨false,1723545⟩,⟨false,1731814⟩⟩, ⟨⟨true,180670⟩,⟨true,179557⟩⟩,
        ⟨⟨false,18886⟩,⟨false,19134⟩⟩, ⟨⟨true,2110⟩,⟨true,1956⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2839388561937⟩,⟨false,2840009144543⟩⟩, [
        ⟨⟨false,2830273661442⟩,⟨false,2830901119140⟩⟩,
        ⟨⟨true,208978328875⟩,⟨true,208750408696⟩⟩,
        ⟨⟨false,18165126803⟩,⟨false,18197357279⟩⟩, ⟨⟨true,1704988425⟩,⟨true,1700801475⟩⟩,
        ⟨⟨false,166194313⟩,⟨false,166723101⟩⟩, ⟨⟨true,16773355⟩,⟨true,16707402⟩⟩,
        ⟨⟨false,1714118⟩,⟨false,1722386⟩⟩, ⟨⟨true,179687⟩,⟨true,178536⟩⟩,
        ⟨⟨false,18759⟩,⟨false,19056⟩⟩, ⟨⟨true,2131⟩,⟨true,1928⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2839388561937⟩,⟨false,2840009144543⟩⟩,
        ⟨⟨true,209831914461⟩,⟨true,209603909766⟩⟩,
        ⟨⟨false,18248533545⟩,⟨false,18280839460⟩⟩, ⟨⟨true,1713388219⟩,⟨true,1709186897⟩⟩,
        ⟨⟨false,167054706⟩,⟨false,167585683⟩⟩, ⟨⟨true,16863303⟩,⟨true,16797056⟩⟩,
        ⟨⟨false,1723568⟩,⟨false,1731886⟩⟩, ⟨⟨true,180702⟩,⟨true,179541⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19166⟩⟩, ⟨⟨true,2142⟩,⟨true,1940⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3058527305252⟩,⟨false,3059169392877⟩⟩, [
        ⟨⟨false,3049386532341⟩,⟨false,3050035612279⟩⟩,
        ⟨⟨true,206178170217⟩,⟨true,205936325670⟩⟩,
        ⟨⟨false,18216552480⟩,⟨false,18249174633⟩⟩, ⟨⟨true,1703909909⟩,⟨true,1699710386⟩⟩,
        ⟨⟨false,166218604⟩,⟨false,166747833⟩⟩, ⟨⟨true,16772801⟩,⟨true,16706793⟩⟩,
        ⟨⟨false,1714112⟩,⟨false,1722429⟩⟩, ⟨⟨true,179703⟩,⟨true,178504⟩⟩,
        ⟨⟨false,18743⟩,⟨false,19088⟩⟩, ⟨⟨true,2147⟩,⟨true,1896⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3058527305252⟩,⟨false,3059169392877⟩⟩,
        ⟨⟨true,207031211697⟩,⟨true,206789285904⟩⟩,
        ⟨⟨false,18299971452⟩,⟨false,18332669095⟩⟩, ⟨⟨true,1712309415⟩,⟨true,1708095515⟩⟩,
        ⟨⟨false,167079004⟩,⟨false,167610422⟩⟩, ⟨⟨true,16862749⟩,⟨true,16796447⟩⟩,
        ⟨⟨false,1723562⟩,⟨false,1731929⟩⟩, ⟨⟨true,180718⟩,⟨true,179509⟩⟩,
        ⟨⟨false,18854⟩,⟨false,19198⟩⟩, ⟨⟨true,2158⟩,⟨true,1908⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3192684552201⟩,⟨false,3193350724472⟩⟩, [
        ⟨⟨false,3183418525968⟩,⟨false,3184091996900⟩⟩,
        ⟨⟨true,200506175422⟩,⟨true,200255464868⟩⟩,
        ⟨⟨false,18466281550⟩,⟨false,18499576587⟩⟩, ⟨⟨true,1692508687⟩,⟨true,1688262674⟩⟩,
        ⟨⟨false,166756082⟩,⟨false,167288446⟩⟩, ⟨⟨true,16746768⟩,⟨true,16680529⟩⟩,
        ⟨⟨false,1715382⟩,⟨false,1723757⟩⟩, ⟨⟨true,179661⟩,⟨true,178414⟩⟩,
        ⟨⟨false,18727⟩,⟨false,19120⟩⟩, ⟨⟨true,2163⟩,⟨true,1864⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3192684552201⟩,⟨false,3193350724472⟩⟩,
        ⟨⟨true,201353497358⟩,⟨true,201102713658⟩⟩,
        ⟨⟨false,18549970287⟩,⟨false,18583340654⟩⟩, ⟨⟨true,1700895128⟩,⟨true,1696634700⟩⟩,
        ⟨⟨false,167617127⟩,⟨false,168151689⟩⟩, ⟨⟨true,16836685⟩,⟨true,16770148⟩⟩,
        ⟨⟨false,1724835⟩,⟨false,1733258⟩⟩, ⟨⟨true,180676⟩,⟨true,179419⟩⟩,
        ⟨⟨false,18838⟩,⟨false,19230⟩⟩, ⟨⟨true,2174⟩,⟨true,1876⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3272408990925⟩,⟨false,3273096072955⟩⟩, [
        ⟨⟨false,3262933139092⟩,⟨false,3263627815822⟩⟩,
        ⟨⟨true,194778313862⟩,⟨true,194521836260⟩⟩,
        ⟨⟨false,18884680196⟩,⟨false,18918722830⟩⟩, ⟨⟨true,1661523541⟩,⟨true,1657201043⟩⟩,
        ⟨⟨false,169081027⟩,⟨false,169621156⟩⟩, ⟨⟨true,16570139⟩,⟨true,16503102⟩⟩,
        ⟨⟨false,1728944⟩,⟨false,1737426⟩⟩, ⟨⟨true,178629⟩,⟨true,177329⟩⟩,
        ⟨⟨false,18786⟩,⟨false,19228⟩⟩, ⟨⟨true,2178⟩,⟨true,1831⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3272408990925⟩,⟨false,3273096072955⟩⟩,
        ⟨⟨true,195610097648⟩,⟨true,195353555537⟩⟩,
        ⟨⟨false,18969535048⟩,⟨false,19003653011⟩⟩, ⟨⟨true,1669821372⟩,⟨true,1665484386⟩⟩,
        ⟨⟨false,169948882⟩,⟨false,170491224⟩⟩, ⟨⟨true,16659528⟩,⟨true,16592192⟩⟩,
        ⟨⟨false,1738438⟩,⟨false,1746969⟩⟩, ⟨⟨true,179641⟩,⟨true,178331⟩⟩,
        ⟨⟨false,18897⟩,⟨false,19338⟩⟩, ⟨⟨true,2189⟩,⟨true,1843⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3318397689120⟩,⟨false,3319100701010⟩⟩, [
        ⟨⟨false,3308681617319⟩,⟨false,3309392435292⟩⟩,
        ⟨⟨true,190115420539⟩,⟨true,189855150924⟩⟩,
        ⟨⟨false,19363282182⟩,⟨false,19397995432⟩⟩, ⟨⟨true,1612051473⟩,⟨true,1607633355⟩⟩,
        ⟨⟨false,174230562⟩,⟨false,174783215⟩⟩, ⟨⟨true,16030518⟩,⟨true,15961800⟩⟩,
        ⟨⟨false,1785853⟩,⟨false,1794575⟩⟩, ⟨⟨true,172609⟩,⟨true,171235⟩⟩,
        ⟨⟨false,19407⟩,⟨false,19899⟩⟩, ⟨⟨true,2131⟩,⟨true,1736⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3318397689120⟩,⟨false,3319100701010⟩⟩,
        ⟨⟨true,190922373736⟩,⟨true,190662045570⟩⟩,
        ⟨⟨false,19450721748⟩,⟨false,19485510974⟩⟩, ⟨⟨true,1620078403⟩,⟨true,1615645620⟩⟩,
        ⟨⟨false,175126995⟩,⟨false,175681900⟩⟩, ⟨⟨true,16116874⟩,⟨true,16047851⟩⟩,
        ⟨⟨false,1795671⟩,⟨false,1804441⟩⟩, ⟨⟨true,173585⟩,⟨true,172203⟩⟩,
        ⟨⟨false,19521⟩,⟨false,20014⟩⟩, ⟨⟨true,2142⟩,⟨true,1748⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3107651352891⟩,⟨false,3108971397724⟩⟩, [
        ⟨⟨false,3090153485565⟩,⟨false,3091480080423⟩⟩,
        ⟨⟨true,327556571988⟩,⟨true,327202940916⟩⟩,
        ⟨⟨false,34857236087⟩,⟨false,34919161049⟩⟩, ⟨⟨true,3744603267⟩,⟨true,3735202703⟩⟩,
        ⟨⟨false,402508386⟩,⟨false,403837356⟩⟩, ⟨⟨true,43787528⟩,⟨true,43607319⟩⟩,
        ⟨⟨false,4748363⟩,⟨false,4772180⟩⟩, ⟨⟨true,522622⟩,⟨true,519508⟩⟩,
        ⟨⟨false,57081⟩,⟨false,57509⟩⟩, ⟨⟨true,6370⟩,⟨true,6284⟩⟩,
        ⟨⟨false,674⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3107651352891⟩,⟨false,3108971397724⟩⟩,
        ⟨⟨true,329432338912⟩,⟨true,329078021398⟩⟩,
        ⟨⟨false,35059302543⟩,⟨false,35121459635⟩⟩, ⟨⟨true,3766538828⟩,⟨true,3757095049⟩⟩,
        ⟨⟨false,404892307⟩,⟨false,406228050⟩⟩, ⟨⟨true,44049341⟩,⟨true,43868152⟩⟩,
        ⟨⟨false,4777032⟩,⟨false,4800977⟩⟩, ⟨⟨true,525804⟩,⟨true,522673⟩⟩,
        ⟨⟨false,57431⟩,⟨false,57861⟩⟩, ⟨⟨true,6412⟩,⟨true,6322⟩⟩,
        ⟨⟨false,678⟩,⟨false,733⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4737579690516⟩,⟨false,4739476416386⟩⟩, [
        ⟨⟨false,4715220007432⟩,⟨false,4717126652269⟩⟩,
        ⟨⟨true,452494836570⟩,⟨true,451983708519⟩⟩,
        ⟨⟨false,44551450925⟩,⟨false,44635158615⟩⟩, ⟨⟨true,4508613868⟩,⟨true,4496692272⟩⟩,
        ⟨⟨false,462940073⟩,⟨false,464538197⟩⟩, ⟨⟨true,48656309⟩,⟨true,48448583⟩⟩,
        ⟨⟨false,5139542⟩,⟨false,5166120⟩⟩, ⟨⟨true,554762⟩,⟨true,551348⟩⟩,
        ⟨⟨false,59673⟩,⟨false,60165⟩⟩, ⟨⟨true,6612⟩,⟨true,6475⟩⟩,
        ⟨⟨false,670⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4737579690516⟩,⟨false,4739476416386⟩⟩,
        ⟨⟨true,454752657960⟩,⟨true,454240699190⟩⟩,
        ⟨⟨false,44783826560⟩,⟨false,44867812466⟩⟩, ⟨⟨true,4532984263⟩,⟨true,4521012804⟩⟩,
        ⟨⟨false,465520210⟩,⟨false,467125891⟩⟩, ⟨⟨true,48934183⟩,⟨true,48725398⟩⟩,
        ⟨⟨false,5169521⟩,⟨false,5196234⟩⟩, ⟨⟨true,558056⟩,⟨true,554623⟩⟩,
        ⟨⟨false,60033⟩,⟨false,60528⟩⟩, ⟨⟨true,6655⟩,⟨true,6513⟩⟩,
        ⟨⟨false,674⟩,⟨false,778⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5564574193870⟩,⟨false,5566705438209⟩⟩, [
        ⟨⟨false,5541254184453⟩,⟨false,5543396551891⟩⟩,
        ⟨⟨true,491725225959⟩,⟨true,491144994949⟩⟩,
        ⟨⟨false,46466386078⟩,⟨false,46556638864⟩⟩, ⟨⟨true,4605313124⟩,⟨true,4592887713⟩⟩,
        ⟨⟨false,467884378⟩,⟨false,469518257⟩⟩, ⟨⟨true,48917813⟩,⟨true,48707619⟩⟩,
        ⟨⟨false,5153316⟩,⟨false,5180090⟩⟩, ⟨⟨true,555538⟩,⟨true,552069⟩⟩,
        ⟨⟨false,59693⟩,⟨false,60233⟩⟩, ⟨⟨true,6644⟩,⟨true,6459⟩⟩,
        ⟨⟨false,654⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5564574193870⟩,⟨false,5566705438209⟩⟩,
        ⟨⟨true,494031318395⟩,⟨true,493450226879⟩⟩,
        ⟨⟨false,46701241284⟩,⟨false,46791778786⟩⟩, ⟨⟨true,4629814058⟩,⟨true,4617338160⟩⟩,
        ⟨⟨false,470471433⟩,⟨false,472112916⟩⟩, ⟨⟨true,49196062⟩,⟨true,48984807⟩⟩,
        ⟨⟨false,5183314⟩,⟨false,5210223⟩⟩, ⟨⟨true,558833⟩,⟨true,555345⟩⟩,
        ⟨⟨false,60053⟩,⟨false,60596⟩⟩, ⟨⟨true,6687⟩,⟨true,6497⟩⟩,
        ⟨⟨false,658⟩,⟨false,810⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5970488670396⟩,⟨false,5972706815837⟩⟩, [
        ⟨⟨false,5947089665627⟩,⟨false,5949319114204⟩⟩,
        ⟨⟨true,498963183058⟩,⟨true,498352697793⟩⟩,
        ⟨⟨false,46623519312⟩,⟨false,46715079187⟩⟩, ⟨⟨true,4609122677⟩,⟨true,4596648835⟩⟩,
        ⟨⟨false,467979219⟩,⟨false,469614860⟩⟩, ⟨⟨true,48920368⟩,⟨true,48710075⟩⟩,
        ⟨⟨false,5153363⟩,⟨false,5180185⟩⟩, ⟨⟨true,555570⟩,⟨true,552053⟩⟩,
        ⟨⟨false,59677⟩,⟨false,60265⟩⟩, ⟨⟨true,6676⟩,⟨true,6443⟩⟩,
        ⟨⟨false,638⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5970488670396⟩,⟨false,5972706815837⟩⟩,
        ⟨⟨true,501271171053⟩,⟨true,500659820104⟩⟩,
        ⟨⟨false,46858422195⟩,⟨false,46950267169⟩⟩, ⟨⟨true,4633624872⟩,⟨true,4621100525⟩⟩,
        ⟨⟨false,470566306⟩,⟨false,472209552⟩⟩, ⟨⟨true,49198619⟩,⟨true,48987264⟩⟩,
        ⟨⟨false,5183361⟩,⟨false,5210318⟩⟩, ⟨⟨true,558865⟩,⟨true,555329⟩⟩,
        ⟨⟨false,60037⟩,⟨false,60628⟩⟩, ⟨⟨true,6719⟩,⟨true,6481⟩⟩,
        ⟨⟨false,642⟩,⟨false,842⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6163218034975⟩,⟨false,6165478642222⟩⟩, [
        ⟨⟨false,6139797761987⟩,⟨false,6142069781919⟩⟩,
        ⟨⟨true,496633773528⟩,⟨true,496009817839⟩⟩,
        ⟨⟨false,46665775566⟩,⟨false,46757666724⟩⟩, ⟨⟨true,4608239340⟩,⟨true,4595755156⟩⟩,
        ⟨⟨false,467999151⟩,⟨false,469635160⟩⟩, ⟨⟨true,48919916⟩,⟨true,48709569⟩⟩,
        ⟨⟨false,5153355⟩,⟨false,5180225⟩⟩, ⟨⟨true,555587⟩,⟨true,552022⟩⟩,
        ⟨⟨false,59661⟩,⟨false,60297⟩⟩, ⟨⟨true,6693⟩,⟨true,6412⟩⟩,
        ⟨⟨false,622⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6163218034975⟩,⟨false,6165478642222⟩⟩,
        ⟨⟨true,498941315929⟩,⟨true,498316497124⟩⟩,
        ⟨⟨false,46900688505⟩,⟨false,46992864767⟩⟩, ⟨⟨true,4632741299⟩,⟨true,4620206606⟩⟩,
        ⟨⟨false,470586244⟩,⟨false,472229858⟩⟩, ⟨⟨true,49198167⟩,⟨true,48986758⟩⟩,
        ⟨⟨false,5183353⟩,⟨false,5210358⟩⟩, ⟨⟨true,558882⟩,⟨true,555298⟩⟩,
        ⟨⟨false,60021⟩,⟨false,60660⟩⟩, ⟨⟨true,6736⟩,⟨true,6450⟩⟩,
        ⟨⟨false,626⟩,⟨false,874⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6251737309332⟩,⟨false,6254026602450⟩⟩, [
        ⟨⟨false,6228234456769⟩,⟨false,6230535381606⟩⟩,
        ⟨⟨true,492895180813⟩,⟨true,492265041755⟩⟩,
        ⟨⟨false,46830384206⟩,⟨false,46922759611⟩⟩, ⟨⟨true,4600709577⟩,⟨true,4588194567⟩⟩,
        ⟨⟨false,468355501⟩,⟨false,469993575⟩⟩, ⟨⟨true,48902558⟩,⟨true,48692049⟩⟩,
        ⟨⟨false,5154199⟩,⟨false,5181126⟩⟩, ⟨⟨true,555565⟩,⟨true,551952⟩⟩,
        ⟨⟨false,59645⟩,⟨false,60329⟩⟩, ⟨⟨true,6709⟩,⟨true,6380⟩⟩,
        ⟨⟨false,606⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6251737309332⟩,⟨false,6254026602450⟩⟩,
        ⟨⟨true,495198946124⟩,⟨true,494567948607⟩⟩,
        ⟨⟨false,47065475991⟩,⟨false,47158136408⟩⟩, ⟨⟨true,4625202816⟩,⟨true,4612637285⟩⟩,
        ⟨⟨false,470943031⟩,⟨false,472588709⟩⟩, ⟨⟨true,49180788⟩,⟨true,48969216⟩⟩,
        ⟨⟨false,5184199⟩,⟨false,5211259⟩⟩, ⟨⟨true,558860⟩,⟨true,555228⟩⟩,
        ⟨⟨false,60005⟩,⟨false,60692⟩⟩, ⟨⟨true,6752⟩,⟨true,6418⟩⟩,
        ⟨⟨false,610⟩,⟨false,906⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6291067410861⟩,⟨false,6293373604735⟩⟩, [
        ⟨⟨false,6267459056150⟩,⟨false,6269777034467⟩⟩,
        ⟨⟨true,490042764647⟩,⟨true,489409673101⟩⟩,
        ⟨⟨false,47040736624⟩,⟨false,47133512369⟩⟩, ⟨⟨true,4584977194⟩,⟨true,4572420186⟩⟩,
        ⟨⟨false,469548374⟩,⟨false,471190493⟩⟩, ⟨⟨true,48810940⟩,⟨true,48600004⟩⟩,
        ⟨⟨false,5161304⟩,⟨false,5188311⟩⟩, ⟨⟨true,555026⟩,⟨true,551365⟩⟩,
        ⟨⟨false,59665⟩,⟨false,60397⟩⟩, ⟨⟨true,6725⟩,⟨true,6348⟩⟩,
        ⟨⟨false,590⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6291067410861⟩,⟨false,6293373604735⟩⟩,
        ⟨⟨true,492338639571⟩,⟨true,491704693991⟩⟩,
        ⟨⟨false,47276426690⟩,⟨false,47369487563⟩⟩, ⟨⟨true,4609424459⟩,⟨true,4596816905⟩⟩,
        ⟨⟨false,472139480⟩,⟨false,473789208⟩⟩, ⟨⟨true,49088888⟩,⟨true,48876888⟩⟩,
        ⟨⟨false,5191325⟩,⟨false,5218468⟩⟩, ⟨⟨true,558321⟩,⟨true,554640⟩⟩,
        ⟨⟨false,60025⟩,⟨false,60760⟩⟩, ⟨⟨true,6768⟩,⟨true,6386⟩⟩,
        ⟨⟨false,594⟩,⟨false,938⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6307972188155⟩,⟨false,6310287464595⟩⟩, [
        ⟨⟨false,6284272934537⟩,⟨false,6286600071163⟩⟩,
        ⟨⟨true,488303970815⟩,⟨true,487669254610⟩⟩,
        ⟨⟨false,47221822828⟩,⟨false,47314863914⟩⟩, ⟨⟨true,4565983603⟩,⟨true,4553387283⟩⟩,
        ⟨⟨false,471554807⟩,⟨false,473202207⟩⟩, ⟨⟨true,48597502⟩,⟨true,48385869⟩⟩,
        ⟨⟨false,5184146⟩,⟨false,5211279⟩⟩, ⟨⟨true,552584⟩,⟨true,548865⟩⟩,
        ⟨⟨false,59912⟩,⟨false,60692⟩⟩, ⟨⟨true,6721⟩,⟨true,6296⟩⟩,
        ⟨⟨false,574⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6307972188155⟩,⟨false,6310287464595⟩⟩,
        ⟨⟨true,490590310736⟩,⟨true,489954743715⟩⟩,
        ⟨⟨false,47458520103⟩,⟨false,47551846709⟩⟩, ⟨⟨true,4590323709⟩,⟨true,4577676754⟩⟩,
        ⟨⟨false,474157392⟩,⟨false,475812417⟩⟩, ⟨⟨true,48874212⟩,⟨true,48661512⟩⟩,
        ⟨⟨false,5214302⟩,⟨false,5241573⟩⟩, ⟨⟨true,555867⟩,⟨true,552125⟩⟩,
        ⟨⟨false,60272⟩,⟨false,61055⟩⟩, ⟨⟨true,6764⟩,⟨true,6334⟩⟩,
        ⟨⟨false,578⟩,⟨false,970⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,222016770993⟩,⟨true,211444543803⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,222016770993⟩,⟨true,211444543803⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z41B1
