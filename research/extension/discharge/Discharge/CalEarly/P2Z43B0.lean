import Discharge.CalEarly.P2Z43D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z43B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z43D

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

private def midA : Iv := ⟨⟨false,14715806839134⟩,⟨false,14717885293215⟩⟩
private def halfA : Iv := ⟨⟨false,3797244626935⟩,⟨false,3797292401230⟩⟩
private def midB : Iv := ⟨⟨false,22523132643624⟩,⟨false,22525326860971⟩⟩
private def halfB : Iv := ⟨⟨false,4010081177551⟩,⟨false,4010149166531⟩⟩
private def midDiff : Iv := ⟨⟨true,7807441567758⟩,⟨true,7807325804488⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888484612423⟩,⟨true,3888424837194⟩⟩,
    ⟨⟨false,129409647506⟩,⟨false,129410073546⟩⟩, ⟨⟨false,819842624⟩,⟨false,819940605⟩⟩,
    ⟨⟨true,15704617⟩,⟨true,15703594⟩⟩, ⟨⟨true,774338⟩,⟨true,774269⟩⟩,
    ⟨⟨false,14968⟩,⟨false,14974⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888424211703⟩,⟨false,3888485270392⟩⟩,
    ⟨⟨false,131974841930⟩,⟨false,131975833725⟩⟩, ⟨⟨false,1172539502⟩,⟨false,1172637284⟩⟩,
    ⟨⟨true,13622085⟩,⟨true,13621953⟩⟩, ⟨⟨true,1040948⟩,⟨true,1040850⟩⟩,
    ⟨⟨false,10952⟩,⟨false,10956⟩⟩, ⟨⟨false,1347⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1159248081560⟩,⟨false,1159576731741⟩⟩, [
        ⟨⟨false,1153025483231⟩,⟨false,1153357818490⟩⟩,
        ⟨⟨true,119289280835⟩,⟨true,119183852689⟩⟩,
        ⟨⟨false,12397787302⟩,⟨false,12416700800⟩⟩, ⟨⟨true,1300466449⟩,⟨true,1297597331⟩⟩,
        ⟨⟨false,136618467⟩,⟨false,137020326⟩⟩, ⟨⟨true,14519643⟩,⟨true,14465849⟩⟩,
        ⟨⟨false,1540004⟩,⟨false,1547026⟩⟩, ⟨⟨true,165697⟩,⟨true,164774⟩⟩,
        ⟨⟨false,17703⟩,⟨false,17846⟩⟩, ⟨⟨true,1951⟩,⟨true,1891⟩⟩,
        ⟨⟨false,182⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1159248081560⟩,⟨false,1159576731741⟩⟩,
        ⟨⟨true,119940643367⟩,⟨true,119835151588⟩⟩,
        ⟨⟨false,12466361809⟩,⟨false,12485332219⟩⟩, ⟨⟨true,1307739335⟩,⟨true,1304858565⟩⟩,
        ⟨⟨false,137391511⟩,⟨false,137795249⟩⟩, ⟨⟨true,14602637⟩,⟨true,14548571⟩⟩,
        ⟨⟨false,1548902⟩,⟨false,1555959⟩⟩, ⟨⟨true,166661⟩,⟨true,165736⟩⟩,
        ⟨⟨false,17806⟩,⟨false,17952⟩⟩, ⟨⟨true,1963⟩,⟨true,1903⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1958497616191⟩,⟨false,1959002010069⟩⟩, [
        ⟨⟨false,1950023742998⟩,⟨false,1950533942464⟩⟩,
        ⟨⟨true,178802716196⟩,⟨true,178634487675⟩⟩,
        ⟨⟨false,16887151833⟩,⟨false,16914910211⟩⟩, ⟨⟨true,1644464193⟩,⟨true,1640578687⟩⟩,
        ⟨⟨false,163109188⟩,⟨false,163617973⟩⟩, ⟨⟨true,16597213⟩,⟨true,16532671⟩⟩,
        ⟨⟨false,1702748⟩,⟨false,1710845⟩⟩, ⟨⟨true,178737⟩,⟨true,177684⟩⟩,
        ⟨⟨false,18715⟩,⟨false,18912⟩⟩, ⟨⟨true,2060⟩,⟨true,1950⟩⟩,
        ⟨⟨false,168⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1958497616191⟩,⟨false,1959002010069⟩⟩,
        ⟨⟨true,179626088426⟩,⟨true,179457784791⟩⟩,
        ⟨⟨false,16969011225⟩,⟨false,16996841764⟩⟩, ⟨⟨true,1652775992⟩,⟨true,1648876447⟩⟩,
        ⟨⟨false,163963856⟩,⟨false,164474813⟩⟩, ⟨⟨true,16686723⟩,⟨true,16621874⟩⟩,
        ⟨⟨false,1712163⟩,⟨false,1720300⟩⟩, ⟨⟨true,179744⟩,⟨true,178687⟩⟩,
        ⟨⟨false,18821⟩,⟨false,19023⟩⟩, ⟨⟨true,2072⟩,⟨true,1963⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2493394573470⟩,⟨false,2493982869566⟩⟩, [
        ⟨⟨false,2484344365898⟩,⟨false,2484939378362⟩⟩,
        ⟨⟨true,203216974601⟩,⟨true,203011354651⟩⟩,
        ⟨⟨false,18036438696⟩,⟨false,18067746846⟩⟩, ⟨⟨true,1700509945⟩,⟨true,1696356110⟩⟩,
        ⟨⟨false,165884245⟩,⟨false,166411648⟩⟩, ⟨⟨true,16739442⟩,⟨true,16673640⟩⟩,
        ⟨⟨false,1710016⟩,⟨false,1718230⟩⟩, ⟨⟨true,179147⟩,⟨true,178042⟩⟩,
        ⟨⟨false,18715⟩,⟨false,18960⟩⟩, ⟨⟨true,2092⟩,⟨true,1934⟩⟩,
        ⟨⟨false,152⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2493394573470⟩,⟨false,2493982869566⟩⟩,
        ⟨⟨true,204068323354⟩,⟨true,203862622167⟩⟩,
        ⟨⟨false,18119689689⟩,⟨false,18151072987⟩⟩, ⟨⟨true,1708892742⟩,⟨true,1704724567⟩⟩,
        ⟨⟨false,166742569⟩,⟨false,167272169⟩⟩, ⟨⟨true,16829147⟩,⟨true,16763034⟩⟩,
        ⟨⟨false,1719441⟩,⟨false,1727695⟩⟩, ⟨⟨true,180155⟩,⟨true,179045⟩⟩,
        ⟨⟨false,18821⟩,⟨false,19071⟩⟩, ⟨⟨true,2104⟩,⟨true,1947⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2840882367446⟩,⟨false,2841503471729⟩⟩, [
        ⟨⟨false,2831772558702⟩,⟨false,2832400545685⟩⟩,
        ⟨⟨true,208957286341⟩,⟨true,208729126938⟩⟩,
        ⟨⟨false,18154988551⟩,⟨false,18187235695⟩⟩, ⟨⟨true,1703266363⟩,⟨true,1699079081⟩⟩,
        ⟨⟨false,165950411⟩,⟨false,166479005⟩⟩, ⟨⟨true,16741170⟩,⟨true,16675289⟩⟩,
        ⟨⟨false,1710039⟩,⟨false,1718301⟩⟩, ⟨⟨true,179179⟩,⟨true,178026⟩⟩,
        ⟨⟨false,18699⟩,⟨false,18992⟩⟩, ⟨⟨true,2124⟩,⟨true,1918⟩⟩,
        ⟨⟨false,136⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2840882367446⟩,⟨false,2841503471729⟩⟩,
        ⟨⟨true,209810006633⟩,⟨true,209581763013⟩⟩,
        ⟨⟨false,18238272807⟩,⟨false,18270595344⟩⟩, ⟨⟨true,1711650010⟩,⟨true,1707448375⟩⟩,
        ⟨⟨false,166808757⟩,⟨false,167339547⟩⟩, ⟨⟨true,16830876⟩,⟨true,16764684⟩⟩,
        ⟨⟨false,1719464⟩,⟨false,1727766⟩⟩, ⟨⟨true,180187⟩,⟨true,179029⟩⟩,
        ⟨⟨false,18805⟩,⟨false,19103⟩⟩, ⟨⟨true,2136⟩,⟨true,1931⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3059999521265⟩,⟨false,3060642142872⟩⟩, [
        ⟨⟨false,3050863691095⟩,⟨false,3051513313486⟩⟩,
        ⟨⟨true,206145646086⟩,⟨true,205903553691⟩⟩,
        ⟨⟨false,18206710685⟩,⟨false,18239350800⟩⟩, ⟨⟨true,1702179631⟩,⟨true,1697979712⟩⟩,
        ⟨⟨false,165974932⟩,⟨false,166503972⟩⟩, ⟨⟨true,16740609⟩,⟨true,16674672⟩⟩,
        ⟨⟨false,1710034⟩,⟨false,1718344⟩⟩, ⟨⟨true,179195⟩,⟨true,177994⟩⟩,
        ⟨⟨false,18683⟩,⟨false,19024⟩⟩, ⟨⟨true,2140⟩,⟨true,1886⟩⟩,
        ⟨⟨false,120⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3059999521265⟩,⟨false,3060642142872⟩⟩,
        ⟨⟨true,206997818142⟩,⟨true,206755644814⟩⟩,
        ⟨⟨false,18290007282⟩,⟨false,18322722851⟩⟩, ⟨⟨true,1710562985⟩,⟨true,1706348710⟩⟩,
        ⟨⟨false,166833286⟩,⟨false,167364523⟩⟩, ⟨⟨true,16830315⟩,⟨true,16764067⟩⟩,
        ⟨⟨false,1719459⟩,⟨false,1727809⟩⟩, ⟨⟨true,180203⟩,⟨true,178997⟩⟩,
        ⟨⟨false,18789⟩,⟨false,19135⟩⟩, ⟨⟨true,2152⟩,⟨true,1899⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3194114746828⟩,⟨false,3194781455045⟩⟩, [
        ⟨⟨false,3184853395313⟩,⟨false,3185527411244⟩⟩,
        ⟨⟨true,200468203146⟩,⟨true,200217241229⟩⟩,
        ⟨⟨false,18456974044⟩,⟨false,18490288254⟩⟩, ⟨⟨true,1690741476⟩,⟨true,1686494942⟩⟩,
        ⟨⟨false,166514711⟩,⟨false,167046895⟩⟩, ⟨⟨true,16714439⟩,⟨true,16648266⟩⟩,
        ⟨⟨false,1711311⟩,⟨false,1719680⟩⟩, ⟨⟨true,179153⟩,⟨true,177904⟩⟩,
        ⟨⟨false,18667⟩,⟨false,19056⟩⟩, ⟨⟨true,2156⟩,⟨true,1854⟩⟩,
        ⟨⟨false,104⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3194114746828⟩,⟨false,3194781455045⟩⟩,
        ⟨⟨true,201314637133⟩,⟨true,201063602401⟩⟩,
        ⟨⟨false,18540541556⟩,⟨false,18573931066⟩⟩, ⟨⟨true,1699111694⟩,⟨true,1694850774⟩⟩,
        ⟨⟨false,167373712⟩,⟨false,167908103⟩⟩, ⟨⟨true,16804112⟩,⟨true,16737631⟩⟩,
        ⟨⟨false,1720740⟩,⟨false,1729145⟩⟩, ⟨⟨true,180161⟩,⟨true,178907⟩⟩,
        ⟨⟨false,18773⟩,⟨false,19167⟩⟩, ⟨⟨true,2168⟩,⟨true,1867⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3273796922606⟩,⟨false,3274484535546⟩⟩, [
        ⟨⟨false,3264325544454⟩,⟨false,3265020761449⟩⟩,
        ⟨⟨true,194739074867⟩,⟨true,194482345137⟩⟩,
        ⟨⟨false,18875772700⟩,⟨false,18909835258⟩⟩, ⟨⟨true,1659704520⟩,⟨true,1655381371⟩⟩,
        ⟨⟨false,168845169⟩,⟨false,169385133⟩⟩, ⟨⟨true,16537273⟩,⟨true,16470298⟩⟩,
        ⟨⟨false,1724924⟩,⟨false,1733400⟩⟩, ⟨⟨true,178116⟩,⟨true,176815⟩⟩,
        ⟨⟨false,18726⟩,⟨false,19164⟩⟩, ⟨⟨true,2171⟩,⟨true,1821⟩⟩, ⟨⟨false,88⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3273796922606⟩,⟨false,3274484535546⟩⟩,
        ⟨⟨true,195569944696⟩,⟨true,195313150790⟩⟩,
        ⟨⟨false,18960509098⟩,⟨false,18994646955⟩⟩, ⟨⟨true,1667985857⟩,⟨true,1663648253⟩⟩,
        ⟨⟨false,169711003⟩,⟨false,170253194⟩⟩, ⟨⟨true,16626412⟩,⟨true,16559131⟩⟩,
        ⟨⟨false,1734396⟩,⟨false,1742909⟩⟩, ⟨⟨true,179122⟩,⟨true,177814⟩⟩,
        ⟨⟨false,18833⟩,⟨false,19275⟩⟩, ⟨⟨true,2183⟩,⟨true,1834⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3319751166894⟩,⟨false,3320454701459⟩⟩, [
        ⟨⟨false,3310039492456⟩,⟨false,3310750842592⟩⟩,
        ⟨⟨true,190077190896⟩,⟨true,189816669612⟩⟩,
        ⟨⟨false,19354525273⟩,⟨false,19389258772⟩⟩, ⟨⟨true,1610190957⟩,⟨true,1605772084⟩⟩,
        ⟨⟨false,174001687⟩,⟨false,174554198⟩⟩, ⟨⟨true,15996645⟩,⟨true,15927986⟩⟩,
        ⟨⟨false,1781968⟩,⟨false,1790685⟩⟩, ⟨⟨true,172079⟩,⟨true,170707⟩⟩,
        ⟨⟨false,19349⟩,⟨false,19840⟩⟩, ⟨⟨true,2124⟩,⟨true,1726⟩⟩, ⟨⟨false,73⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3319751166894⟩,⟨false,3320454701459⟩⟩,
        ⟨⟨true,190883209210⟩,⟨true,190622629757⟩⟩,
        ⟨⟨false,19441849902⟩,⟨false,19476659341⟩⟩, ⟨⟨true,1618200889⟩,⟨true,1613767383⟩⟩,
        ⟨⟨false,174896167⟩,⟨false,175450941⟩⟩, ⟨⟨true,16082740⟩,⟨true,16013771⟩⟩,
        ⟨⟨false,1791767⟩,⟨false,1800522⟩⟩, ⟨⟨true,173050⟩,⟨true,171672⟩⟩,
        ⟨⟨false,19461⟩,⟨false,19956⟩⟩, ⟨⟨true,2136⟩,⟨true,1739⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3110412856519⟩,⟨false,3111734408765⟩⟩, [
        ⟨⟨false,3092880743989⟩,⟨false,3094208776002⟩⟩,
        ⟨⟨true,328022182163⟩,⟨true,327668803917⟩⟩,
        ⟨⟨false,34925514708⟩,⟨false,34987396076⟩⟩, ⟨⟨true,3753893098⟩,⟨true,3744495940⟩⟩,
        ⟨⟨false,403720658⟩,⟨false,405049752⟩⟩, ⟨⟨true,43941594⟩,⟨true,43761281⟩⟩,
        ⟨⟨false,4767571⟩,⟨false,4791412⟩⟩, ⟨⟨true,524995⟩,⟨true,521873⟩⟩,
        ⟨⟨false,57368⟩,⟨false,57799⟩⟩, ⟨⟨true,6407⟩,⟨true,6317⟩⟩,
        ⟨⟨false,678⟩,⟨false,733⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3110412856519⟩,⟨false,3111734408765⟩⟩,
        ⟨⟨true,329902617133⟩,⟨true,329548546493⟩⟩,
        ⟨⟨false,35128189415⟩,⟨false,35190303559⟩⟩, ⟨⟨true,3775906014⟩,⟨true,3766465541⟩⟩,
        ⟨⟨false,406114217⟩,⟨false,407450105⟩⟩, ⟨⟨true,44204597⟩,⟨true,44023302⟩⟩,
        ⟨⟨false,4796382⟩,⟨false,4820359⟩⟩, ⟨⟨true,528195⟩,⟨true,525056⟩⟩,
        ⟨⟨false,57723⟩,⟨false,58152⟩⟩, ⟨⟨true,6445⟩,⟨true,6356⟩⟩,
        ⟨⟨false,682⟩,⟨false,737⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4741389691181⟩,⟨false,4743288480603⟩⟩, [
        ⟨⟨false,4718985561597⟩,⟨false,4720894174668⟩⟩,
        ⟨⟨true,453132328787⟩,⟨true,452621659003⟩⟩,
        ⟨⟨false,44640114723⟩,⟨false,44723757594⟩⟩, ⟨⟨true,4520043861⟩,⟨true,4508126569⟩⟩,
        ⟨⟨false,464364310⟩,⟨false,465962647⟩⟩, ⟨⟨true,48830698⟩,⟨true,48622843⟩⟩,
        ⟨⟨false,5160652⟩,⟨false,5187261⟩⟩, ⟨⟨true,557313⟩,⟨true,553889⟩⟩,
        ⟨⟨false,59976⟩,⟨false,60472⟩⟩, ⟨⟨true,6650⟩,⟨true,6508⟩⟩,
        ⟨⟨false,674⟩,⟨false,778⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4741389691181⟩,⟨false,4743288480603⟩⟩,
        ⟨⟨true,455395891831⟩,⟨true,454884383859⟩⟩,
        ⟨⟨false,44873204782⟩,⟨false,44957126660⟩⟩, ⟨⟨true,4544501796⟩,⟨true,4532534523⟩⟩,
        ⟨⟨false,466955037⟩,⟨false,468560960⟩⟩, ⟨⟨true,49109854⟩,⟨true,48900931⟩⟩,
        ⟨⟨false,5190780⟩,⟨false,5217540⟩⟩, ⟨⟨true,560623⟩,⟨true,557183⟩⟩,
        ⟨⟨false,60340⟩,⟨false,60835⟩⟩, ⟨⟨true,6690⟩,⟨true,6548⟩⟩,
        ⟨⟨false,678⟩,⟨false,782⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5568710562204⟩,⟨false,5570844061628⟩⟩, [
        ⟨⟨false,5545343526492⟩,⟨false,5547488046568⟩⟩,
        ⟨⟨true,492424440393⟩,⟨true,491844801253⟩⟩,
        ⟨⟨false,46560213867⟩,⟨false,46650395471⟩⟩, ⟨⟨true,4617104825⟩,⟨true,4604683646⟩⟩,
        ⟨⟨false,469332260⟩,⟨false,470966399⟩⟩, ⟨⟨true,49093699⟩,⟨true,48883376⟩⟩,
        ⟨⟨false,5174518⟩,⟨false,5201321⟩⟩, ⟨⟨true,558097⟩,⟨true,554617⟩⟩,
        ⟨⟨false,59996⟩,⟨false,60540⟩⟩, ⟨⟨true,6682⟩,⟨true,6492⟩⟩,
        ⟨⟨false,658⟩,⟨false,810⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5568710562204⟩,⟨false,5570844061628⟩⟩,
        ⟨⟨true,494736455657⟩,⟨true,494155948246⟩⟩,
        ⟨⟨false,46795795330⟩,⟨false,46886262466⟩⟩, ⟨⟨true,4641694052⟩,⟨true,4629222268⟩⟩,
        ⟨⟨false,471929954⟩,⟨false,473571720⟩⟩, ⟨⟨true,49373238⟩,⟨true,49161841⟩⟩,
        ⟨⟨false,5204668⟩,⟨false,5231623⟩⟩, ⟨⟨true,561407⟩,⟨true,557912⟩⟩,
        ⟨⟨false,60360⟩,⟨false,60903⟩⟩, ⟨⟨true,6722⟩,⟨true,6532⟩⟩,
        ⟨⟨false,662⟩,⟨false,814⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5974682967595⟩,⟨false,5976903431632⟩⟩, [
        ⟨⟨false,5951236523123⟩,⟨false,5953468187092⟩⟩,
        ⟨⟨true,499685945545⟩,⟨true,499076129582⟩⟩,
        ⟨⟨false,46718174231⟩,⟨false,46809663387⟩⟩, ⟨⟨true,4620941373⟩,⟨true,4608471635⟩⟩,
        ⟨⟨false,469427953⟩,⟨false,471063864⟩⟩, ⟨⟨true,49096281⟩,⟨true,48885859⟩⟩,
        ⟨⟨false,5174565⟩,⟨false,5201416⟩⟩, ⟨⟨true,558129⟩,⟨true,554601⟩⟩,
        ⟨⟨false,59980⟩,⟨false,60572⟩⟩, ⟨⟨true,6714⟩,⟨true,6476⟩⟩,
        ⟨⟨false,642⟩,⟨false,842⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5974682967595⟩,⟨false,5976903431632⟩⟩,
        ⟨⟨true,501999869853⟩,⟨true,501389180410⟩⟩,
        ⟨⟨false,46953803802⟩,⟨false,47045578869⟩⟩, ⟨⟨true,4645531873⟩,⟨true,4633011513⟩⟩,
        ⟨⟨false,472025680⟩,⟨false,473669220⟩⟩, ⟨⟨true,49375821⟩,⟨true,49164326⟩⟩,
        ⟨⟨false,5204715⟩,⟨false,5231718⟩⟩, ⟨⟨true,561439⟩,⟨true,557896⟩⟩,
        ⟨⟨false,60344⟩,⟨false,60935⟩⟩, ⟨⟨true,6754⟩,⟨true,6516⟩⟩,
        ⟨⟨false,646⟩,⟨false,846⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6167390647868⟩,⟨false,6169653593935⟩⟩, [
        ⟨⟨false,6143923065954⟩,⟨false,6146197320376⟩⟩,
        ⟨⟨true,497367361190⟩,⟨true,496744116657⟩⟩,
        ⟨⟨false,46760171029⟩,⟨false,46851989606⟩⟩, ⟨⟨true,4620065039⟩,⟨true,4607585040⟩⟩,
        ⟨⟨false,469447690⟩,⟨false,471083967⟩⟩, ⟨⟨true,49095833⟩,⟨true,48885359⟩⟩,
        ⟨⟨false,5174557⟩,⟨false,5201456⟩⟩, ⟨⟨true,558146⟩,⟨true,554570⟩⟩,
        ⟨⟨false,59964⟩,⟨false,60604⟩⟩, ⟨⟨true,6731⟩,⟨true,6445⟩⟩,
        ⟨⟨false,626⟩,⟨false,874⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6167390647868⟩,⟨false,6169653593935⟩⟩,
        ⟨⟨true,499680843434⟩,⟨true,499056727973⟩⟩,
        ⟨⟨false,46995810557⟩,⟨false,47087915051⟩⟩, ⟨⟨true,4644655306⟩,⟨true,4632124678⟩⟩,
        ⟨⟨false,472045423⟩,⟨false,473689328⟩⟩, ⟨⟨true,49375373⟩,⟨true,49163826⟩⟩,
        ⟨⟨false,5204707⟩,⟨false,5231758⟩⟩, ⟨⟨true,561456⟩,⟨true,557865⟩⟩,
        ⟨⟨false,60328⟩,⟨false,60967⟩⟩, ⟨⟨true,6771⟩,⟨true,6485⟩⟩,
        ⟨⟨false,630⟩,⟨false,878⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6255877078994⟩,⟨false,6258168712540⟩⟩, [
        ⟨⟨false,6232327151224⟩,⟨false,6234630310977⟩⟩,
        ⟨⟨true,493634930024⟩,⟨true,493005523650⟩⟩,
        ⟨⟨false,46924315094⟩,⟨false,47016615436⟩⟩, ⟨⟨true,4612564696⟩,⟨true,4600054064⟩⟩,
        ⟨⟨false,469802284⟩,⟨false,471440613⟩⟩, ⟨⟨true,49078577⟩,⟨true,48867942⟩⟩,
        ⟨⟨false,5175397⟩,⟨false,5202348⟩⟩, ⟨⟨true,558126⟩,⟨true,554500⟩⟩,
        ⟨⟨false,59948⟩,⟨false,60636⟩⟩, ⟨⟨true,6747⟩,⟨true,6413⟩⟩,
        ⟨⟨false,610⟩,⟨false,906⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6255877078994⟩,⟨false,6258168712540⟩⟩,
        ⟨⟨true,495944649964⟩,⟨true,495314377286⟩⟩,
        ⟨⟨false,47160132586⟩,⟨false,47252718751⟩⟩, ⟨⟨true,4637146292⟩,⟨true,4624585025⟩⟩,
        ⟨⟨false,472400451⟩,⟨false,474046408⟩⟩, ⟨⟨true,49358096⟩,⟨true,49146387⟩⟩,
        ⟨⟨false,5205549⟩,⟨false,5232652⟩⟩, ⟨⟨true,561436⟩,⟨true,557795⟩⟩,
        ⟨⟨false,60312⟩,⟨false,60999⟩⟩, ⟨⟨true,6787⟩,⟨true,6453⟩⟩,
        ⟨⟨false,614⟩,⟨false,910⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6295182291041⟩,⟨false,6297490820429⟩⟩, [
        ⟨⟨false,6271527080505⟩,⟨false,6273847288005⟩⟩,
        ⟨⟨true,490786397647⟩,⟨true,490154049678⟩⟩,
        ⟨⟨false,47134231505⟩,⟨false,47226930367⟩⟩, ⟨⟨true,4596875772⟩,⟨true,4584323383⟩⟩,
        ⟨⟨false,470991060⟩,⟨false,472633411⟩⟩, ⟨⟨true,48987332⟩,⟨true,48776275⟩⟩,
        ⟨⟨false,5182471⟩,⟨false,5209500⟩⟩, ⟨⟨true,557590⟩,⟨true,553913⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60704⟩⟩, ⟨⟨true,6763⟩,⟨true,6381⟩⟩,
        ⟨⟨false,594⟩,⟨false,938⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6295182291041⟩,⟨false,6297490820429⟩⟩,
        ⟨⟨true,493088249049⟩,⟨true,492455039175⟩⟩,
        ⟨⟨false,47370645218⟩,⟨false,47463630025⟩⟩, ⟨⟨true,4621411592⟩,⟨true,4608808525⟩⟩,
        ⟨⟨false,473592790⟩,⟨false,475242772⟩⟩, ⟨⟨true,49266572⟩,⟨true,49054438⟩⟩,
        ⟨⟨false,5212644⟩,⟨false,5239824⟩⟩, ⟨⟨true,560899⟩,⟨true,557208⟩⟩,
        ⟨⟨false,60332⟩,⟨false,61067⟩⟩, ⟨⟨true,6803⟩,⟨true,6421⟩⟩,
        ⟨⟨false,598⟩,⟨false,942⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6312071889061⟩,⟨false,6314389495484⟩⟩, [
        ⟨⟨false,6288325952755⟩,⟨false,6290655312564⟩⟩,
        ⟨⟨true,489050036792⟩,⟨true,488416069679⟩⟩,
        ⟨⟨false,47314973935⟩,⟨false,47407936981⟩⟩, ⟨⟨true,4577927574⟩,⟨true,4565336068⟩⟩,
        ⟨⟨false,472991725⟩,⟨false,474639330⟩⟩, ⟨⟨true,48774606⟩,⟨true,48562860⟩⟩,
        ⟨⟨false,5205224⟩,⟨false,5232382⟩⟩, ⟨⟨true,555160⟩,⟨true,551423⟩⟩,
        ⟨⟨false,60213⟩,⟨false,60999⟩⟩, ⟨⟨true,6759⟩,⟨true,6329⟩⟩,
        ⟨⟨false,578⟩,⟨false,970⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6312071889061⟩,⟨false,6314389495484⟩⟩,
        ⟨⟨true,491342376041⟩,⟨true,490707550214⟩⟩,
        ⟨⟨false,47552391959⟩,⟨false,47645641331⟩⟩, ⟨⟨true,4602356595⟩,⟨true,4589714321⟩⟩,
        ⟨⟨false,475604890⟩,⟨false,477260142⟩⟩, ⟨⟨true,49052615⟩,⟨true,48839786⟩⟩,
        ⟨⟨false,5235533⟩,⟨false,5262843⟩⟩, ⟨⟨true,558452⟩,⟨true,554706⟩⟩,
        ⟨⟨false,60579⟩,⟨false,61362⟩⟩, ⟨⟨true,6799⟩,⟨true,6369⟩⟩,
        ⟨⟨false,582⟩,⟨false,974⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,190300089423⟩,⟨true,179727862232⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,190300089423⟩,⟨true,179727862232⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z43B0
