import Discharge.CalEarly.P2Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z25B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z25D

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

private def midA : Iv := ⟨⟨false,14643108032827⟩,⟨false,14645187392387⟩⟩
private def halfA : Iv := ⟨⟨false,3795583716544⟩,⟨false,3795631706004⟩⟩
private def midB : Iv := ⟨⟨false,22446402092502⟩,⟨false,22448597599289⟩⟩
private def halfB : Iv := ⟨⟨false,4007710343127⟩,⟨false,4007778500903⟩⟩
private def midDiff : Iv := ⟨⟨true,7803410206905⟩,⟨true,7803294059673⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886396162109⟩,⟨true,3886336601024⟩⟩,
    ⟨⟨false,129394993992⟩,⟨false,129395424971⟩⟩, ⟨⟨false,816411963⟩,⟨false,816510033⟩⟩,
    ⟨⟨true,15740286⟩,⟨true,15739256⟩⟩, ⟨⟨true,772117⟩,⟨true,772048⟩⟩,
    ⟨⟨false,15029⟩,⟨false,15034⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886334624479⟩,⟨false,3886398171144⟩⟩,
    ⟨⟨false,131940410118⟩,⟨false,131941407311⟩⟩, ⟨⟨false,1169121813⟩,⟨false,1169219678⟩⟩,
    ⟨⟨true,13626577⟩,⟨true,13626438⟩⟩, ⟨⟨true,1037710⟩,⟨true,1037611⟩⟩,
    ⟨⟨false,10979⟩,⟨false,10983⟩⟩, ⟨⟨false,1339⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1149314589364⟩,⟨false,1149639756049⟩⟩, [
        ⟨⟨false,1143140754061⟩,⟨false,1143469561023⟩⟩,
        ⟨⟨true,118310565721⟩,⟨true,118206369942⟩⟩,
        ⟨⟨false,12300658617⟩,⟨false,12319354504⟩⟩, ⟨⟨true,1290740260⟩,⟨true,1287903137⟩⟩,
        ⟨⟨false,135647056⟩,⟨false,136044597⟩⟩, ⟨⟨true,14421412⟩,⟨true,14368173⟩⟩,
        ⟨⟨false,1530153⟩,⟨false,1537104⟩⟩, ⟨⟨true,164695⟩,⟨true,163779⟩⟩,
        ⟨⟨false,17602⟩,⟨false,17744⟩⟩, ⟨⟨true,1939⟩,⟨true,1879⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1149314589364⟩,⟨false,1149639756049⟩⟩,
        ⟨⟨true,118957060661⟩,⟨true,118852801722⟩⟩,
        ⟨⟨false,12368745389⟩,⟨false,12387497613⟩⟩, ⟨⟨true,1297963985⟩,⟨true,1295115330⟩⟩,
        ⟨⟨false,136415154⟩,⟨false,136814555⟩⟩, ⟨⟨true,14503900⟩,⟨true,14450395⟩⟩,
        ⟨⟨false,1538997⟩,⟨false,1545989⟩⟩, ⟨⟨true,165653⟩,⟨true,164735⟩⟩,
        ⟨⟨false,17706⟩,⟨false,17848⟩⟩, ⟨⟨true,1952⟩,⟨true,1892⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1943619265768⟩,⟨false,1944118586809⟩⟩, [
        ⟨⟨false,1935205751733⟩,⟨false,1935710814044⟩⟩,
        ⟨⟨true,177486790575⟩,⟨true,177320403613⟩⟩,
        ⟨⟨false,16766918550⟩,⟨false,16794378199⟩⟩, ⟨⟨true,1633137357⟩,⟨true,1629292559⟩⟩,
        ⟨⟨false,162027986⟩,⟨false,162531606⟩⟩, ⟨⟨true,16491353⟩,⟨true,16427444⟩⟩,
        ⟨⟨false,1692382⟩,⟨false,1700400⟩⟩, ⟨⟨true,177699⟩,⟨true,176654⟩⟩,
        ⟨⟨false,18611⟩,⟨false,18807⟩⟩, ⟨⟨true,2048⟩,⟨true,1938⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1943619265768⟩,⟨false,1944118586809⟩⟩,
        ⟨⟨true,178304496093⟩,⟨true,178138034544⟩⟩,
        ⟨⟨false,16848235095⟩,⟨false,16875766210⟩⟩, ⟨⟨true,1641396187⟩,⟨true,1637537490⟩⟩,
        ⟨⟨false,162877451⟩,⟨false,163383219⟩⟩, ⟨⟨true,16580339⟩,⟨true,16516129⟩⟩,
        ⟨⟨false,1701741⟩,⟨false,1709805⟩⟩, ⟨⟨true,178703⟩,⟨true,177650⟩⟩,
        ⟨⟨false,18719⟩,⟨false,18917⟩⟩, ⟨⟨true,2061⟩,⟨true,1951⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2476497916881⟩,⟨false,2477080458799⟩⟩, [
        ⟨⟨false,2467509244611⟩,⟨false,2468098432808⟩⟩,
        ⟨⟨true,201830710257⟩,⟨true,201627214862⟩⟩,
        ⟨⟨false,17913870697⟩,⟨false,17944857133⟩⟩, ⟨⟨true,1689113026⟩,⟨true,1685001365⟩⟩,
        ⟨⟨false,164801781⟩,⟨false,165323938⟩⟩, ⟨⟨true,16633623⟩,⟨true,16568454⟩⟩,
        ⟨⟨false,1699662⟩,⟨false,1707795⟩⟩, ⟨⟨true,178110⟩,⟨true,177013⟩⟩,
        ⟨⟨false,18611⟩,⟨false,18855⟩⟩, ⟨⟨true,2080⟩,⟨true,1922⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2476497916881⟩,⟨false,2477080458799⟩⟩,
        ⟨⟨true,202676357619⟩,⟨true,202472781531⟩⟩,
        ⟨⟨false,17996578200⟩,⟨false,18027639076⟩⟩, ⟨⟨true,1697442876⟩,⟨true,1693317015⟩⟩,
        ⟨⟨false,165654907⟩,⟨false,166179232⟩⟩, ⟨⟨true,16722803⟩,⟨true,16657334⟩⟩,
        ⟨⟨false,1709030⟩,⟨false,1717209⟩⟩, ⟨⟨true,179114⟩,⟨true,178009⟩⟩,
        ⟨⟨false,18719⟩,⟨false,18965⟩⟩, ⟨⟨true,2093⟩,⟨true,1935⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2823524294998⟩,⟨false,2824139345427⟩⟩, [
        ⟨⟨false,2814475852293⟩,⟨false,2815097714969⟩⟩,
        ⟨⟨true,207578463527⟩,⟨true,207352546003⟩⟩,
        ⟨⟨false,18032760468⟩,⟨false,18064683647⟩⟩, ⟨⟨true,1691881439⟩,⟨true,1687736343⟩⟩,
        ⟨⟨false,164868343⟩,⟨false,165391690⟩⟩, ⟨⟨true,16635363⟩,⟨true,16570117⟩⟩,
        ⟨⟨false,1699685⟩,⟨false,1707866⟩⟩, ⟨⟨true,178142⟩,⟨true,176997⟩⟩,
        ⟨⟨false,18595⟩,⟨false,18887⟩⟩, ⟨⟨true,2112⟩,⟨true,1906⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2823524294998⟩,⟨false,2824139345427⟩⟩,
        ⟨⟨true,208425488423⟩,⟨true,208199487236⟩⟩,
        ⟨⟨false,18115501433⟩,⟨false,18147499299⟩⟩, ⟨⟨true,1700212142⟩,⟨true,1696052839⟩⟩,
        ⟨⟨false,165721490⟩,⟨false,166247005⟩⟩, ⟨⟨true,16724544⟩,⟨true,16658998⟩⟩,
        ⟨⟨false,1709053⟩,⟨false,1717280⟩⟩, ⟨⟨true,179146⟩,⟨true,177993⟩⟩,
        ⟨⟨false,18703⟩,⟨false,18997⟩⟩, ⟨⟨true,2125⟩,⟨true,1919⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3042893327202⟩,⟨false,3043529751679⟩⟩, [
        ⟨⟨false,3033818966484⟩,⟨false,3034462320117⟩⟩,
        ⟨⟨true,204773816356⟩,⟨true,204534001149⟩⟩,
        ⟨⟨false,18084277714⟩,⟨false,18116592413⟩⟩, ⟨⟨true,1690800884⟩,⟨true,1686643215⟩⟩,
        ⟨⟨false,164892682⟩,⟨false,165416472⟩⟩, ⟨⟨true,16634808⟩,⟨true,16569507⟩⟩,
        ⟨⟨false,1699680⟩,⟨false,1707909⟩⟩, ⟨⟨true,178158⟩,⟨true,176965⟩⟩,
        ⟨⟨false,18579⟩,⟨false,18919⟩⟩, ⟨⟨true,2128⟩,⟨true,1874⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3042893327202⟩,⟨false,3043529751679⟩⟩,
        ⟨⟨true,205620296131⟩,⟨true,205380400527⟩⟩,
        ⟨⟨false,18167030926⟩,⟨false,18199420378⟩⟩, ⟨⟨true,1699131303⟩,⟨true,1694959419⟩⟩,
        ⟨⟨false,165745834⟩,⟨false,166271793⟩⟩, ⟨⟨true,16723989⟩,⟨true,16658387⟩⟩,
        ⟨⟨false,1709048⟩,⟨false,1717323⟩⟩, ⟨⟨true,179162⟩,⟨true,177961⟩⟩,
        ⟨⟨false,18687⟩,⟨false,19029⟩⟩, ⟨⟨true,2141⟩,⟨true,1887⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3177499294561⟩,⟨false,3178159782767⟩⟩, [
        ⟨⟨false,3168299243877⟩,⟨false,3168966967617⟩⟩,
        ⟨⟨true,199082393000⟩,⟨true,198833704440⟩⟩,
        ⟨⟨false,18334879374⟩,⟨false,18367867323⟩⟩, ⟨⟨true,1679359242⟩,⟨true,1675155011⟩⟩,
        ⟨⟨false,165432082⟩,⟨false,165959016⟩⟩, ⟨⟨true,16608681⟩,⟨true,16543150⟩⟩,
        ⟨⟨false,1700955⟩,⟨false,1709243⟩⟩, ⟨⟨true,178116⟩,⟨true,176875⟩⟩,
        ⟨⟨false,18563⟩,⟨false,18951⟩⟩, ⟨⟨true,2144⟩,⟨true,1842⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3177499294561⟩,⟨false,3178159782767⟩⟩,
        ⟨⟨true,199923132979⟩,⟨true,199674372143⟩⟩,
        ⟨⟨false,18417903310⟩,⟨false,18450965860⟩⟩, ⟨⟨true,1687676551⟩,⟨true,1683458068⟩⟩,
        ⟨⟨false,166285887⟩,⟨false,166814990⟩⟩, ⟨⟨true,16697830⟩,⟨true,16631993⟩⟩,
        ⟨⟨false,1710325⟩,⟨false,1718659⟩⟩, ⟨⟨true,179120⟩,⟨true,177871⟩⟩,
        ⟨⟨false,18671⟩,⟨false,19061⟩⟩, ⟨⟨true,2157⟩,⟨true,1855⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3257675588032⟩,⟨false,3258357039890⟩⟩, [
        ⟨⟨false,3248264529483⟩,⟨false,3248953513620⟩⟩,
        ⟨⟨true,193322144518⟩,⟨true,193067667480⟩⟩,
        ⟨⟨false,18755637443⟩,⟨false,18789375270⟩⟩, ⟨⟨true,1648199953⟩,⟨true,1643919011⟩⟩,
        ⟨⟨false,167770038⟩,⟨false,168304765⟩⟩, ⟨⟨true,16431071⟩,⟨true,16364735⟩⟩,
        ⟨⟨false,1714594⟩,⟨false,1722991⟩⟩, ⟨⟨true,177079⟩,⟨true,175783⟩⟩,
        ⟨⟨false,18623⟩,⟨false,19059⟩⟩, ⟨⟨true,2159⟩,⟨true,1809⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3257675588032⟩,⟨false,3258357039890⟩⟩,
        ⟨⟨true,194147259075⟩,⟨true,193892718433⟩⟩,
        ⟨⟨false,18839834015⟩,⟨false,18873646446⟩⟩, ⟨⟨true,1656428159⟩,⟨true,1652132895⟩⟩,
        ⟨⟨false,168630689⟩,⟨false,169167603⟩⟩, ⟨⟨true,16519687⟩,⟨true,16453047⟩⟩,
        ⟨⟨false,1724004⟩,⟨false,1732448⟩⟩, ⟨⟨true,178079⟩,⟨true,176776⟩⟩,
        ⟨⟨false,18731⟩,⟨false,19169⟩⟩, ⟨⟨true,2172⟩,⟨true,1822⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3304033114501⟩,⟨false,3304730584266⟩⟩, [
        ⟨⟨false,3294379938942⟩,⟨false,3295085153341⟩⟩,
        ⟨⟨true,188622132073⟩,⟨true,188363838318⟩⟩,
        ⟨⟨false,19238020560⟩,⟨false,19272432887⟩⟩, ⟨⟨true,1598340074⟩,⟨true,1593963004⟩⟩,
        ⟨⟨false,172959612⟩,⟨false,173506930⟩⟩, ⟨⟨true,15887287⟩,⟨true,15819266⟩⟩,
        ⟨⟨false,1771940⟩,⟨false,1780580⟩⟩, ⟨⟨true,171015⟩,⟨true,169645⟩⟩,
        ⟨⟨false,19249⟩,⟨false,19735⟩⟩, ⟨⟨true,2112⟩,⟨true,1714⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3304033114501⟩,⟨false,3304730584266⟩⟩,
        ⟨⟨true,189422221480⟩,⟨true,189163870087⟩⟩,
        ⟨⟨false,19324821937⟩,⟨false,19359309516⟩⟩, ⟨⟨true,1606295294⟩,⟨true,1601903719⟩⟩,
        ⟨⟨false,173849060⟩,⟨false,174398601⟩⟩, ⟨⟨true,15972847⟩,⟨true,15904514⟩⟩,
        ⟨⟨false,1781674⟩,⟨false,1790361⟩⟩, ⟨⟨true,171978⟩,⟨true,170604⟩⟩,
        ⟨⟨false,19361⟩,⟨false,19851⟩⟩, ⟨⟨true,2125⟩,⟨true,1727⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3078375312030⟩,⟨false,3079679400505⟩⟩, [
        ⟨⟨false,3061051631412⟩,⟨false,3062362906613⟩⟩,
        ⟨⟨true,324383216749⟩,⟨true,324027155151⟩⟩,
        ⟨⟨false,34508961068⟩,⟨false,34571540875⟩⟩, ⟨⟨true,3706335833⟩,⟨true,3696826573⟩⟩,
        ⟨⟨false,398260399⟩,⟨false,399604806⟩⟩, ⟨⟨true,43317276⟩,⟨true,43135045⟩⟩,
        ⟨⟨false,4695644⟩,⟨false,4719706⟩⟩, ⟨⟨true,516747⟩,⟨true,513599⟩⟩,
        ⟨⟨false,56415⟩,⟨false,56850⟩⟩, ⟨⟨true,6297⟩,⟨true,6208⟩⟩,
        ⟨⟨false,665⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3078375312030⟩,⟨false,3079679400505⟩⟩,
        ⟨⟨true,326239740229⟩,⟨true,325883039140⟩⟩,
        ⟨⟨false,34708902280⟩,⟨false,34771711238⟩⟩, ⟨⟨true,3728034966⟩,⟨true,3718482610⟩⟩,
        ⟨⟨false,400617934⟩,⟨false,401969125⟩⟩, ⟨⟨true,43576139⟩,⟨true,43392921⟩⟩,
        ⟨⟨false,4723974⟩,⟨false,4748180⟩⟩, ⟨⟨true,519891⟩,⟨true,516727⟩⟩,
        ⟨⟨false,56763⟩,⟨false,57196⟩⟩, ⟨⟨true,6336⟩,⟨true,6246⟩⟩,
        ⟨⟨false,670⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4697172341144⟩,⟨false,4699047218284⟩⟩, [
        ⟨⟨false,4675023024949⟩,⟨false,4676908699474⟩⟩,
        ⟨⟨true,448429629540⟩,⟨true,447914079189⟩⟩,
        ⟨⟨false,44130533403⟩,⟨false,44215221996⟩⟩, ⟨⟨true,4464431467⟩,⟨true,4452363442⟩⟩,
        ⟨⟨false,458200511⟩,⟨false,459817918⟩⟩, ⟨⟨true,48145540⟩,⟨true,47935422⟩⟩,
        ⟨⟨false,5083399⟩,⟨false,5110256⟩⟩, ⟨⟨true,548602⟩,⟨true,545150⟩⟩,
        ⟨⟨false,58983⟩,⟨false,59483⟩⟩, ⟨⟨true,6537⟩,⟨true,6398⟩⟩,
        ⟨⟨false,661⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4697172341144⟩,⟨false,4699047218284⟩⟩,
        ⟨⟨true,450665229390⟩,⟨true,450148907410⟩⟩,
        ⟨⟨false,44360538777⟩,⟨false,44445502133⟩⟩, ⟨⟨true,4488545043⟩,⟨true,4476427286⟩⟩,
        ⟨⟨false,460752550⟩,⟨false,462377540⟩⟩, ⟨⟨true,48420322⟩,⟨true,48209135⟩⟩,
        ⟨⟨false,5113027⟩,⟨false,5140038⟩⟩, ⟨⟨true,551857⟩,⟨true,548386⟩⟩,
        ⟨⟨false,59341⟩,⟨false,59838⟩⟩, ⟨⟨true,6576⟩,⟨true,6436⟩⟩,
        ⟨⟨false,666⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5520697081243⟩,⟨false,5522804445309⟩⟩, [
        ⟨⟨false,5497592191763⟩,⟨false,5499711634764⟩⟩,
        ⟨⟨true,487480247819⟩,⟨true,486894300468⟩⟩,
        ⟨⟨false,46035831005⟩,⟨false,46127187030⟩⟩, ⟨⟨true,4560617847⟩,⟨true,4548037286⟩⟩,
        ⟨⟨false,463116172⟩,⟨false,464769895⟩⟩, ⟨⟨true,48405487⟩,⟨true,48192863⟩⟩,
        ⟨⟨false,5097085⟩,⟨false,5124137⟩⟩, ⟨⟨true,549375⟩,⟨true,545866⟩⟩,
        ⟨⟨false,59003⟩,⟨false,59551⟩⟩, ⟨⟨true,6569⟩,⟨true,6382⟩⟩,
        ⟨⟨false,645⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5520697081243⟩,⟨false,5522804445309⟩⟩,
        ⟨⟨true,489763858745⟩,⟨true,489177112281⟩⟩,
        ⟨⟨false,46268301777⟩,⟨false,46359939025⟩⟩, ⟨⟨true,4584861169⟩,⟨true,4572230260⟩⟩,
        ⟨⟨false,465675082⟩,⟨false,467336439⟩⟩, ⟨⟨true,48680641⟩,⟨true,48466947⟩⟩,
        ⟨⟨false,5126732⟩,⟨false,5153939⟩⟩, ⟨⟨true,552630⟩,⟨true,549102⟩⟩,
        ⟨⟨false,59361⟩,⟨false,59906⟩⟩, ⟨⟨true,6608⟩,⟨true,6420⟩⟩,
        ⟨⟨false,650⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5925994872429⟩,⟨false,5928188462974⟩⟩, [
        ⟨⟨false,5902811198853⟩,⟨false,5905017063103⟩⟩,
        ⟨⟨true,494702264475⟩,⟨true,494085315478⟩⟩,
        ⟨⟨false,46192514367⟩,⟨false,46285202921⟩⟩, ⟨⟨true,4564415684⟩,⟨true,4551785899⟩⟩,
        ⟨⟨false,463210658⟩,⟨false,464866165⟩⟩, ⟨⟨true,48408034⟩,⟨true,48195310⟩⟩,
        ⟨⟨false,5097132⟩,⟨false,5124232⟩⟩, ⟨⟨true,549407⟩,⟨true,545850⟩⟩,
        ⟨⟨false,58987⟩,⟨false,59583⟩⟩, ⟨⟨true,6601⟩,⟨true,6366⟩⟩,
        ⟨⟨false,629⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5925994872429⟩,⟨false,5928188462974⟩⟩,
        ⟨⟨true,496987764810⟩,⟨true,496370011707⟩⟩,
        ⟨⟨false,46425032642⟩,⟨false,46518002806⟩⟩, ⟨⟨true,4588660264⟩,⟨true,4575980110⟩⟩,
        ⟨⟨false,465769602⟩,⟨false,467432742⟩⟩, ⟨⟨true,48683188⟩,⟨true,48469395⟩⟩,
        ⟨⟨false,5126779⟩,⟨false,5154034⟩⟩, ⟨⟨true,552662⟩,⟨true,549086⟩⟩,
        ⟨⟨false,59345⟩,⟨false,59938⟩⟩, ⟨⟨true,6640⟩,⟨true,6404⟩⟩,
        ⟨⟨false,634⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6118955533977⟩,⟨false,6121191371135⟩⟩, [
        ⟨⟨false,6095750551775⟩,⟨false,6097998777096⟩⟩,
        ⟨⟨true,492369055216⟩,⟨true,491738234269⟩⟩,
        ⟨⟨false,46234841468⟩,⟨false,46327871386⟩⟩, ⟨⟨true,4563530910⟩,⟨true,4550890499⟩⟩,
        ⟨⟨false,463230620⟩,⟨false,464886503⟩⟩, ⟨⟨true,48407582⟩,⟨true,48194803⟩⟩,
        ⟨⟨false,5097124⟩,⟨false,5124272⟩⟩, ⟨⟨true,549424⟩,⟨true,545819⟩⟩,
        ⟨⟨false,58971⟩,⟨false,59615⟩⟩, ⟨⟨true,6618⟩,⟨true,6335⟩⟩,
        ⟨⟨false,613⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6118955533977⟩,⟨false,6121191371135⟩⟩,
        ⟨⟨true,494654109134⟩,⟨true,494022486715⟩⟩,
        ⟨⟨false,46467369816⟩,⟨false,46560681352⟩⟩, ⟨⟨true,4587775251⟩,⟨true,4575084468⟩⟩,
        ⟨⟨false,465789570⟩,⟨false,467453086⟩⟩, ⟨⟨true,48682736⟩,⟨true,48468888⟩⟩,
        ⟨⟨false,5126771⟩,⟨false,5154074⟩⟩, ⟨⟨true,552679⟩,⟨true,549055⟩⟩,
        ⟨⟨false,59329⟩,⟨false,59970⟩⟩, ⟨⟨true,6657⟩,⟨true,6373⟩⟩,
        ⟨⟨false,618⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6207825593228⟩,⟨false,6210090099211⟩⟩, [
        ⟨⟨false,6184537707009⟩,⟨false,6186814828625⟩⟩,
        ⟨⟨true,488615869840⟩,⟨true,487978659617⟩⟩,
        ⟨⟨false,46400081700⟩,⟨false,46493612905⟩⟩, ⟨⟨true,4555972870⟩,⟨true,4543300499⟩⟩,
        ⟨⟨false,463588273⟩,⟨false,465246288⟩⟩, ⟨⟨true,48390163⟩,⟨true,48177216⟩⟩,
        ⟨⟨false,5097974⟩,⟨false,5125174⟩⟩, ⟨⟨true,549402⟩,⟨true,545749⟩⟩,
        ⟨⟨false,58955⟩,⟨false,59647⟩⟩, ⟨⟨true,6634⟩,⟨true,6303⟩⟩,
        ⟨⟨false,597⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6207825593228⟩,⟨false,6210090099211⟩⟩,
        ⟨⟨true,490897132141⟩,⟨true,490259125295⟩⟩,
        ⟨⟨false,46632789564⟩,⟨false,46726602291⟩⟩, ⟨⟨true,4580208463⟩,⟨true,4567485705⟩⟩,
        ⟨⟨false,466147658⟩,⟨false,467813309⟩⟩, ⟨⟨true,48665294⟩,⟨true,48451282⟩⟩,
        ⟨⟨false,5127621⟩,⟨false,5154977⟩⟩, ⟨⟨true,552657⟩,⟨true,548985⟩⟩,
        ⟨⟨false,59313⟩,⟨false,60002⟩⟩, ⟨⟨true,6673⟩,⟨true,6341⟩⟩,
        ⟨⟨false,602⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6247421925327⟩,⟨false,6249703384598⟩⟩, [
        ⟨⟨false,6224027848755⟩,⟨false,6226322083254⟩⟩,
        ⟨⟨true,485744574494⟩,⟨true,485104310871⟩⟩,
        ⟨⟨false,46611794612⟩,⟨false,46705740531⟩⟩, ⟨⟨true,4540141137⟩,⟨true,4527425217⟩⟩,
        ⟨⟨false,464788492⟩,⟨false,466450708⟩⟩, ⟨⟨true,48297996⟩,⟨true,48084606⟩⟩,
        ⟨⟨false,5105122⟩,⟨false,5132404⟩⟩, ⟨⟨true,548863⟩,⟨true,545158⟩⟩,
        ⟨⟨false,58975⟩,⟨false,59715⟩⟩, ⟨⟨true,6650⟩,⟨true,6271⟩⟩,
        ⟨⟨false,581⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6247421925327⟩,⟨false,6249703384598⟩⟩,
        ⟨⟨true,488017896154⟩,⟨true,487376840573⟩⟩,
        ⟨⟨false,46845104475⟩,⟨false,46939332034⟩⟩, ⟨⟨true,4564330482⟩,⟨true,4551564139⟩⟩,
        ⟨⟨false,467351472⟩,⟨false,469021330⟩⟩, ⟨⟨true,48572845⟩,⟨true,48358386⟩⟩,
        ⟨⟨false,5134792⟩,⟨false,5162228⟩⟩, ⟨⟨true,552116⟩,⟨true,548393⟩⟩,
        ⟨⟨false,59333⟩,⟨false,60070⟩⟩, ⟨⟨true,6689⟩,⟨true,6309⟩⟩,
        ⟨⟨false,586⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6264489316483⟩,⟨false,6266779917456⟩⟩, [
        ⟨⟨false,6241003498363⟩,⟨false,6243306954663⟩⟩,
        ⟨⟨true,483989390350⟩,⟨true,483347453444⟩⟩,
        ⟨⟨false,46794552397⟩,⟨false,46888773427⟩⟩, ⟨⟨true,4520975921⟩,⟨true,4508219204⟩⟩,
        ⟨⟨false,466812658⟩,⟨false,468480361⟩⟩, ⟨⟨true,48082711⟩,⟨true,47868599⟩⟩,
        ⟨⟨false,5128156⟩,⟨false,5155571⟩⟩, ⟨⟨true,546400⟩,⟨true,542638⟩⟩,
        ⟨⟨false,59222⟩,⟨false,60010⟩⟩, ⟨⟨true,6646⟩,⟨true,6219⟩⟩,
        ⟨⟨false,565⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6264489316483⟩,⟨false,6266779917456⟩⟩,
        ⟨⟨true,486253090483⟩,⟨true,485610365052⟩⟩,
        ⟨⟨false,47028878411⟩,⟨false,47123381474⟩⟩, ⟨⟨true,4545057180⟩,⟨true,4532249946⟩⟩,
        ⟨⟨false,469387215⟩,⟨false,471062576⟩⟩, ⟨⟨true,48356314⟩,⟨true,48141128⟩⟩,
        ⟨⟨false,5157962⟩,⟨false,5185531⟩⟩, ⟨⟨true,549640⟩,⟨true,545858⟩⟩,
        ⟨⟨false,59580⟩,⟨false,60366⟩⟩, ⟨⟨true,6685⟩,⟨true,6257⟩⟩,
        ⟨⟨false,570⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,560328041078⟩,⟨true,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,560328041078⟩,⟨true,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z25B1
