import Discharge.CalEarly.P2Z56D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z56B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z56D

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

private def midA : Iv := ⟨⟨false,14769831965299⟩,⟨false,14771910186572⟩⟩
private def halfA : Iv := ⟨⟨false,3798483271237⟩,⟨false,3798530990226⟩⟩
private def midB : Iv := ⟨⟨false,22580161393308⟩,⟨false,22582355279179⟩⟩
private def halfB : Iv := ⟨⟨false,4011846156768⟩,⟨false,4011914102385⟩⟩
private def midDiff : Iv := ⟨⟨true,7810445092608⟩,⟨true,7810329428005⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890040352291⟩,⟨true,3889979978515⟩⟩,
    ⟨⟨false,129420643290⟩,⟨false,129421068062⟩⟩, ⟨⟨false,822389049⟩,⟨false,822487008⟩⟩,
    ⟨⟨true,15678293⟩,⟨true,15677273⟩⟩, ⟨⟨true,775985⟩,⟨true,775917⟩⟩,
    ⟨⟨false,14924⟩,⟨false,14930⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889980243847⟩,⟨false,3890040119427⟩⟩,
    ⟨⟨false,132000540927⟩,⟨false,132001531336⟩⟩, ⟨⟨false,1175080218⟩,⟨false,1175177976⟩⟩,
    ⟨⟨true,13618923⟩,⟨true,13618794⟩⟩, ⟨⟨true,1043365⟩,⟨true,1043267⟩⟩,
    ⟨⟨false,10931⟩,⟨false,10935⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1166692903422⟩,⟨false,1167024280116⟩⟩, [
        ⟨⟨false,1160428912856⟩,⟨false,1160764056656⟩⟩,
        ⟨⟨true,120069170864⟩,⟨true,119962321430⟩⟩,
        ⟨⟨false,12480119450⟩,⟨false,12499302969⟩⟩, ⟨⟨true,1309264536⟩,⟨true,1306353874⟩⟩,
        ⟨⟨false,137554804⟩,⟨false,137962496⟩⟩, ⟨⟨true,14621060⟩,⟨true,14566487⟩⟩,
        ⟨⟨false,1550874⟩,⟨false,1557995⟩⟩, ⟨⟨true,166888⟩,⟨true,165953⟩⟩,
        ⟨⟨false,17831⟩,⟨false,17978⟩⟩, ⟨⟨true,1964⟩,⟨true,1906⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1166692903422⟩,⟨false,1167024280116⟩⟩,
        ⟨⟨true,120724933705⟩,⟨true,120618022632⟩⟩,
        ⟨⟨false,12549164696⟩,⟨false,12568405636⟩⟩, ⟨⟨true,1316588153⟩,⟨true,1313665704⟩⟩,
        ⟨⟨false,138333319⟩,⟨false,138742899⟩⟩, ⟨⟨true,14704649⟩,⟨true,14649801⟩⟩,
        ⟨⟨false,1559836⟩,⟨false,1566990⟩⟩, ⟨⟨true,167862⟩,⟨true,166921⟩⟩,
        ⟨⟨false,17935⟩,⟨false,18083⟩⟩, ⟨⟨true,1976⟩,⟨true,1919⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1969640833068⟩,⟨false,1970149200119⟩⟩, [
        ⟨⟨false,1961114479096⟩,⟨false,1961628773196⟩⟩,
        ⟨⟨true,179866996988⟩,⟨true,179696556472⟩⟩,
        ⟨⟨false,16991530002⟩,⟨false,17019672639⟩⟩, ⟨⟨true,1655006402⟩,⟨true,1651066294⟩⟩,
        ⟨⟨false,164182721⟩,⟨false,164698704⟩⟩, ⟨⟨true,16709733⟩,⟨true,16644277⟩⟩,
        ⟨⟨false,1714500⟩,⟨false,1722711⟩⟩, ⟨⟨true,180003⟩,⟨true,178934⟩⟩,
        ⟨⟨false,18848⟩,⟨false,19051⟩⟩, ⟨⟨true,2073⟩,⟨true,1966⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1969640833068⟩,⟨false,1970149200119⟩⟩,
        ⟨⟨true,180695639272⟩,⟨true,180525126494⟩⟩,
        ⟨⟨false,17073929133⟩,⟨false,17102144539⟩⟩, ⟨⟨true,1663374472⟩,⟨true,1659420161⟩⟩,
        ⟨⟨false,165043310⟩,⟨false,165561468⟩⟩, ⟨⟨true,16799875⟩,⟨true,16734105⟩⟩,
        ⟨⟨false,1723984⟩,⟨false,1732230⟩⟩, ⟨⟨true,181019⟩,⟨true,179947⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19159⟩⟩, ⟨⟨true,2085⟩,⟨true,1979⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2506044240169⟩,⟨false,2506637042072⟩⟩, [
        ⟨⟨false,2496939683790⟩,⟨false,2497539338500⟩⟩,
        ⟨⟨true,204355382365⟩,⟨true,204147119343⟩⟩,
        ⟨⟨false,18144515491⟩,⟨false,18176247769⟩⟩, ⟨⟨true,1711244712⟩,⟨true,1707033357⟩⟩,
        ⟨⟨false,166967686⟩,⟨false,167502479⟩⟩, ⟨⟨true,16852503⟩,⟨true,16785770⟩⟩,
        ⟨⟨false,1721800⟩,⟨false,1730125⟩⟩, ⟨⟨true,180415⟩,⟨true,179294⟩⟩,
        ⟨⟨false,18848⟩,⟨false,19099⟩⟩, ⟨⟨true,2105⟩,⟨true,1950⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2506044240169⟩,⟨false,2506637042072⟩⟩,
        ⟨⟨true,205212096679⟩,⟨true,205003755490⟩⟩,
        ⟨⟨false,18228311225⟩,⟨false,18260119273⟩⟩, ⟨⟨true,1719684046⟩,⟨true,1715458190⟩⟩,
        ⟨⟨false,167831943⟩,⟨false,168368938⟩⟩, ⟨⟨true,16942839⟩,⟨true,16875792⟩⟩,
        ⟨⟨false,1731293⟩,⟨false,1739656⟩⟩, ⟨⟨true,181432⟩,⟨true,180308⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19207⟩⟩, ⟨⟨true,2117⟩,⟨true,1963⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2853875775090⟩,⟨false,2854501614472⟩⟩, [
        ⟨⟨false,2844711510881⟩,⟨false,2845344372580⟩⟩,
        ⟨⟨true,210104227120⟩,⟨true,209873196636⟩⟩,
        ⟨⟨false,18263271414⟩,⟨false,18295950773⟩⟩, ⟨⟨true,1714006749⟩,⟨true,1709761675⟩⟩,
        ⟨⟨false,167033994⟩,⟨false,167569985⟩⟩, ⟨⟨true,16854235⟩,⟨true,16787425⟩⟩,
        ⟨⟨false,1721823⟩,⟨false,1730196⟩⟩, ⟨⟨true,180447⟩,⟨true,179278⟩⟩,
        ⟨⟨false,18832⟩,⟨false,19131⟩⟩, ⟨⟨true,2137⟩,⟨true,1934⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2853875775090⟩,⟨false,2854501614472⟩⟩,
        ⟨⟨true,210962315700⟩,⟨true,210731204094⟩⟩,
        ⟨⟨false,18347100481⟩,⟨false,18379855860⟩⟩, ⟨⟨true,1722446935⟩,⟨true,1718187350⟩⟩,
        ⟨⟨false,167898275⟩,⟨false,168436467⟩⟩, ⟨⟨true,16944571⟩,⟨true,16877447⟩⟩,
        ⟨⟨false,1731316⟩,⟨false,1739727⟩⟩, ⟨⟨true,181464⟩,⟨true,180292⟩⟩,
        ⟨⟨false,18941⟩,⟨false,19239⟩⟩, ⟨⟨true,2149⟩,⟨true,1947⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3072805819107⟩,⟨false,3073453285498⟩⟩, [
        ⟨⟨false,3063615569702⟩,⟨false,3064270177941⟩⟩,
        ⟨⟨true,207296259187⟩,⟨true,207051181668⟩⟩,
        ⟨⟨false,18314918397⟩,⟨false,18347993227⟩⟩, ⟨⟨true,1712921698⟩,⟨true,1708663916⟩⟩,
        ⟨⟨false,167058477⟩,⟨false,167594912⟩⟩, ⟨⟨true,16853674⟩,⟨true,16786810⟩⟩,
        ⟨⟨false,1721818⟩,⟨false,1730239⟩⟩, ⟨⟨true,180463⟩,⟨true,179246⟩⟩,
        ⟨⟨false,18816⟩,⟨false,19163⟩⟩, ⟨⟨true,2153⟩,⟨true,1902⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3072805819107⟩,⟨false,3073453285498⟩⟩,
        ⟨⟨true,208153800351⟩,⟨true,207908644996⟩⟩,
        ⟨⟨false,18398759790⟩,⟨false,18431910698⟩⟩, ⟨⟨true,1721361591⟩,⟨true,1717089294⟩⟩,
        ⟨⟨false,167922765⟩,⟨false,168461401⟩⟩, ⟨⟨true,16944010⟩,⟨true,16876831⟩⟩,
        ⟨⟨false,1731311⟩,⟨false,1739770⟩⟩, ⟨⟨true,181480⟩,⟨true,180260⟩⟩,
        ⟨⟨false,18925⟩,⟨false,19271⟩⟩, ⟨⟨true,2165⟩,⟨true,1915⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3206557187868⟩,⟨false,3207228763369⟩⟩, [
        ⟨⟨false,3197241769882⟩,⟨false,3197920796531⟩⟩,
        ⟨⟨true,201634595969⟩,⟨true,201380598191⟩⟩,
        ⟨⟨false,18564472002⟩,⟨false,18598225420⟩⟩, ⟨⟨true,1701516466⟩,⟨true,1697211805⟩⟩,
        ⟨⟨false,167596685⟩,⟨false,168136280⟩⟩, ⟨⟨true,16827580⟩,⟨true,16760482⟩⟩,
        ⟨⟨false,1723094⟩,⟨false,1731571⟩⟩, ⟨⟨true,180421⟩,⟨true,179156⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19195⟩⟩, ⟨⟨true,2169⟩,⟨true,1870⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3206557187868⟩,⟨false,3207228763369⟩⟩,
        ⟨⟨true,202486415454⟩,⟨true,202232347992⟩⟩,
        ⟨⟨false,18648583525⟩,⟨false,18682412873⟩⟩, ⟨⟨true,1709943262⟩,⟨true,1705624055⟩⟩,
        ⟨⟨false,168461621⟩,⟨false,169003425⟩⟩, ⟨⟨true,16917882⟩,⟨true,16850471⟩⟩,
        ⟨⟨false,1732588⟩,⟨false,1741104⟩⟩, ⟨⟨true,181438⟩,⟨true,180170⟩⟩,
        ⟨⟨false,18909⟩,⟨false,19303⟩⟩, ⟨⟨true,2181⟩,⟨true,1883⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3285873787644⟩,⟨false,3286566229778⟩⟩, [
        ⟨⟨false,3276349298764⟩,⟨false,3277049490210⟩⟩,
        ⟨⟨true,195931693309⟩,⟨true,195671911095⟩⟩,
        ⟨⟨false,18981358482⟩,⟨false,19015863257⟩⟩, ⟨⟨true,1670620760⟩,⟨true,1666239134⟩⟩,
        ⟨⟨false,169916579⟩,⟨false,170463991⟩⟩, ⟨⟨true,16651213⟩,⟨true,16583311⟩⟩,
        ⟨⟨false,1736644⟩,⟨false,1745232⟩⟩, ⟨⟨true,179390⟩,⟨true,178071⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19303⟩⟩, ⟨⟨true,2184⟩,⟨true,1837⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3285873787644⟩,⟨false,3286566229778⟩⟩,
        ⟨⟨true,196768019237⟩,⟨true,196508176048⟩⟩,
        ⟨⟨false,19066633607⟩,⟨false,19101214312⟩⟩, ⟨⟨true,1678959070⟩,⟨true,1674562830⟩⟩,
        ⟨⟨false,170788324⟩,⟨false,171337954⟩⟩, ⟨⟨true,16740984⟩,⟨true,16672769⟩⟩,
        ⟨⟨false,1746180⟩,⟨false,1754805⟩⟩, ⟨⟨true,180402⟩,⟨true,179082⟩⟩,
        ⟨⟨false,18968⟩,⟨false,19411⟩⟩, ⟨⟨true,2196⟩,⟨true,1850⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3331530314791⟩,⟨false,3332238611996⟩⟩, [
        ⟨⟨false,3321767060833⟩,⟨false,3322483320012⟩⟩,
        ⟨⟨true,191299790422⟩,⟨true,191036216552⟩⟩,
        ⟨⟨false,19457055181⟩,⟨false,19492231745⟩⟩, ⟨⟨true,1621420810⟩,⟨true,1616943264⟩⟩,
        ⟨⟨false,175040699⟩,⟨false,175600687⟩⟩, ⟨⟨true,16113950⟩,⟨true,16044365⟩⟩,
        ⟨⟨false,1793336⟩,⟨false,1802167⟩⟩, ⟨⟨true,173389⟩,⟨true,171999⟩⟩,
        ⟨⟨false,19477⟩,⟨false,19972⟩⟩, ⟨⟨true,2137⟩,⟨true,1742⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3331530314791⟩,⟨false,3332238611996⟩⟩,
        ⟨⟨true,192111421891⟩,⟨true,191847793298⟩⟩,
        ⟨⟨false,19544902300⟩,⟨false,19580155439⟩⟩, ⟨⟨true,1629489401⟩,⟨true,1624997061⟩⟩,
        ⟨⟨false,175940915⟩,⟨false,176503153⟩⟩, ⟨⟨true,16200699⟩,⟨true,16130791⟩⟩,
        ⟨⟨false,1803194⟩,⟨false,1812064⟩⟩, ⟨⟨true,174369⟩,⟨true,172975⟩⟩,
        ⟨⟨false,19591⟩,⟨false,20086⟩⟩, ⟨⟨true,2149⟩,⟨true,1755⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3134467840633⟩,⟨false,3135802943939⟩⟩, [
        ⟨⟨false,3116792228295⟩,⟨false,3118133473989⟩⟩,
        ⟨⟨true,330633135296⟩,⟨true,330279900899⟩⟩,
        ⟨⟨false,35212051910⟩,⟨false,35273780362⟩⟩, ⟨⟨true,3785459114⟩,⟨true,3776090127⟩⟩,
        ⟨⟨false,407220243⟩,⟨false,408545361⟩⟩, ⟨⟨true,44330423⟩,⟨true,44150610⟩⟩,
        ⟨⟨false,4811063⟩,⟨false,4834847⟩⟩, ⟨⟨true,529867⟩,⟨true,526750⟩⟩,
        ⟨⟨false,57917⟩,⟨false,58346⟩⟩, ⟨⟨true,6468⟩,⟨true,6380⟩⟩,
        ⟨⟨false,685⟩,⟨false,741⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3134467840633⟩,⟨false,3135802943939⟩⟩,
        ⟨⟨true,332529423520⟩,⟨true,332175467828⟩⟩,
        ⟨⟨false,35416479609⟩,⟨false,35478443343⟩⟩, ⟨⟨true,3807667289⟩,⟨true,3798254769⟩⟩,
        ⟨⟨false,409635595⟩,⟨false,410967521⟩⟩, ⟨⟨true,44595875⟩,⟨true,44415074⟩⟩,
        ⟨⟨false,4840149⟩,⟨false,4864069⟩⟩, ⟨⟨true,533100⟩,⟨true,529965⟩⟩,
        ⟨⟨false,58273⟩,⟨false,58707⟩⟩, ⟨⟨true,6507⟩,⟨true,6420⟩⟩,
        ⟨⟨false,689⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4774567251448⟩,⟨false,4776484589215⟩⟩, [
        ⟨⟨false,4751989855159⟩,⟨false,4753916552694⟩⟩,
        ⟨⟨true,456475674032⟩,⟨true,455965818697⟩⟩,
        ⟨⟨false,44986271828⟩,⟨false,45069640686⟩⟩, ⟨⟨true,4556485135⟩,⟨true,4544609983⟩⟩,
        ⟨⟨false,468267958⟩,⟨false,469860932⟩⟩, ⟨⟨true,49253033⟩,⟨true,49045804⟩⟩,
        ⟨⟨false,5206961⟩,⟨false,5233505⟩⟩, ⟨⟨true,562420⟩,⟨true,559004⟩⟩,
        ⟨⟨false,60545⟩,⟨false,61040⟩⟩, ⟨⟨true,6714⟩,⟨true,6574⟩⟩,
        ⟨⟨false,681⟩,⟨false,786⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4774567251448⟩,⟨false,4776484589215⟩⟩,
        ⟨⟨true,458757539260⟩,⟨true,458246809631⟩⟩,
        ⟨⟨false,45221316722⟩,⟨false,45304967479⟩⟩, ⟨⟨true,4581155155⟩,⟨true,4569229782⟩⟩,
        ⟨⟨false,470881882⟩,⟨false,472482466⟩⟩, ⟨⟨true,49534752⟩,⟨true,49326455⟩⟩,
        ⟨⟨false,5237379⟩,⟨false,5264062⟩⟩, ⟨⟨true,565764⟩,⟨true,562329⟩⟩,
        ⟨⟨false,60911⟩,⟨false,61412⟩⟩, ⟨⟨true,6754⟩,⟨true,6615⟩⟩,
        ⟨⟨false,685⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5604724391266⟩,⟨false,5606878153138⟩⟩, [
        ⟨⟨false,5581180175382⟩,⟨false,5583344453429⟩⟩,
        ⟨⟨true,495915311421⟩,⟨true,495337059450⟩⟩,
        ⟨⟨false,46914259809⟩,⟨false,47004113128⟩⟩, ⟨⟨true,4653969629⟩,⟨true,4641594376⟩⟩,
        ⟨⟨false,473259397⟩,⟨false,474887931⟩⟩, ⟨⟨true,49517328⟩,⟨true,49307645⟩⟩,
        ⟨⟨false,5220904⟩,⟨false,5247639⟩⟩, ⟨⟨true,563206⟩,⟨true,559735⟩⟩,
        ⟨⟨false,60565⟩,⟨false,61108⟩⟩, ⟨⟨true,6746⟩,⟨true,6558⟩⟩,
        ⟨⟨false,665⟩,⟨false,818⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5604724391266⟩,⟨false,5606878153138⟩⟩,
        ⟨⟨true,498245842412⟩,⟨true,497666684726⟩⟩,
        ⟨⟨false,47151807776⟩,⟨false,47241949568⟩⟩, ⟨⟨true,4678771587⟩,⟨true,4666345491⟩⟩,
        ⟨⟨false,475880317⟩,⟨false,477516516⟩⟩, ⟨⟨true,49799430⟩,⟨true,49588676⟩⟩,
        ⟨⟨false,5251342⟩,⟨false,5278218⟩⟩, ⟨⟨true,566551⟩,⟨true,563064⟩⟩,
        ⟨⟨false,60931⟩,⟨false,61480⟩⟩, ⟨⟨true,6786⟩,⟨true,6599⟩⟩,
        ⟨⟨false,669⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6011199667961⟩,⟨false,6013440954952⟩⟩, [
        ⟨⟨false,5987575867115⟩,⟨false,5989827841725⟩⟩,
        ⟨⟨true,503190020254⟩,⟨true,502581963007⟩⟩,
        ⟨⟨false,47072586516⟩,⟨false,47163735049⟩⟩, ⟨⟨true,4657816009⟩,⟨true,4645392564⟩⟩,
        ⟨⟨false,473355381⟩,⟨false,474985675⟩⟩, ⟨⟨true,49519918⟩,⟨true,49310137⟩⟩,
        ⟨⟨false,5220951⟩,⟨false,5247734⟩⟩, ⟨⟨true,563238⟩,⟨true,559719⟩⟩,
        ⟨⟨false,60549⟩,⟨false,61140⟩⟩, ⟨⟨true,6778⟩,⟨true,6542⟩⟩,
        ⟨⟨false,649⟩,⟨false,850⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6011199667961⟩,⟨false,6013440954952⟩⟩,
        ⟨⟨true,505522465353⟩,⟨true,504913497067⟩⟩,
        ⟨⟨false,47310182730⟩,⟨false,47401620121⟩⟩, ⟨⟨true,4682619243⟩,⟨true,4670144939⟩⟩,
        ⟨⟨false,475976336⟩,⟨false,477614294⟩⟩, ⟨⟨true,49802021⟩,⟨true,49591169⟩⟩,
        ⟨⟨false,5251389⟩,⟨false,5278313⟩⟩, ⟨⟨true,566583⟩,⟨true,563048⟩⟩,
        ⟨⟨false,60915⟩,⟨false,61512⟩⟩, ⟨⟨true,6818⟩,⟨true,6583⟩⟩,
        ⟨⟨false,653⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6203719414735⟩,⟨false,6206003362336⟩⟩, [
        ⟨⟨false,6180074508650⟩,⟨false,6182369249686⟩⟩,
        ⟨⟨true,500874590765⟩,⟨true,500253318008⟩⟩,
        ⟨⟨false,47114524229⟩,⟨false,47205996761⟩⟩, ⟨⟨true,4656940887⟩,⟨true,4644507331⟩⟩,
        ⟨⟨false,473375095⟩,⟨false,475005745⟩⟩, ⟨⟨true,49519472⟩,⟨true,49309637⟩⟩,
        ⟨⟨false,5220943⟩,⟨false,5247774⟩⟩, ⟨⟨true,563255⟩,⟨true,559688⟩⟩,
        ⟨⟨false,60533⟩,⟨false,61172⟩⟩, ⟨⟨true,6795⟩,⟨true,6511⟩⟩,
        ⟨⟨false,633⟩,⟨false,882⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6203719414735⟩,⟨false,6206003362336⟩⟩,
        ⟨⟨true,503206594448⟩,⟨true,502584413192⟩⟩,
        ⟨⟨false,47352130388⟩,⟨false,47443891782⟩⟩, ⟨⟨true,4681743883⟩,⟨true,4669259469⟩⟩,
        ⟨⟨false,475996055⟩,⟨false,477634371⟩⟩, ⟨⟨true,49801574⟩,⟨true,49590669⟩⟩,
        ⟨⟨false,5251381⟩,⟨false,5278353⟩⟩, ⟨⟨true,566600⟩,⟨true,563017⟩⟩,
        ⟨⟨false,60899⟩,⟨false,61544⟩⟩, ⟨⟨true,6835⟩,⟨true,6552⟩⟩,
        ⟨⟨false,637⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6291921510194⟩,⟨false,6294234163755⟩⟩, [
        ⟨⟨false,6268194519842⟩,⟨false,6270518180075⟩⟩,
        ⟨⟨true,497154007506⟩,⟨true,496526687226⟩⟩,
        ⟨⟨false,47278154674⟩,⟨false,47370099613⟩⟩, ⟨⟨true,4649463572⟩,⟨true,4637000012⟩⟩,
        ⟨⟨false,473728628⟩,⟨false,475361290⟩⟩, ⟨⟨true,49502266⟩,⟨true,49292271⟩⟩,
        ⟨⟨false,5221780⟩,⟨false,5248665⟩⟩, ⟨⟨true,563235⟩,⟨true,559619⟩⟩,
        ⟨⟨false,60517⟩,⟨false,61204⟩⟩, ⟨⟨true,6811⟩,⟨true,6479⟩⟩,
        ⟨⟨false,617⟩,⟨false,914⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6291921510194⟩,⟨false,6294234163755⟩⟩,
        ⟨⟨true,499482260617⟩,⟨true,498854036352⟩⟩,
        ⟨⟨false,47515938256⟩,⟨false,47608171965⟩⟩, ⟨⟨true,4674257931⟩,⟨true,4661743491⟩⟩,
        ⟨⟨false,476350021⟩,⟨false,477990347⟩⟩, ⟨⟨true,49784346⟩,⟨true,49573282⟩⟩,
        ⟨⟨false,5252218⟩,⟨false,5279245⟩⟩, ⟨⟨true,566580⟩,⟨true,562947⟩⟩,
        ⟨⟨false,60883⟩,⟨false,61576⟩⟩, ⟨⟨true,6851⟩,⟨true,6520⟩⟩,
        ⟨⟨false,621⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6331011510861⟩,⟨false,6333341021223⟩⟩, [
        ⟨⟨false,6307179792752⟩,⟨false,6309520457823⟩⟩,
        ⟨⟨true,494320741592⟩,⟨true,493690537571⟩⟩,
        ⟨⟨false,47486970524⟩,⟨false,47579305794⟩⟩, ⟨⟨true,4633855049⟩,⟨true,4621350607⟩⟩,
        ⟨⟨false,474911459⟩,⟨false,476548055⟩⟩, ⟨⟨true,49411468⟩,⟨true,49201055⟩⟩,
        ⟨⟨false,5228817⟩,⟨false,5255782⟩⟩, ⟨⟨true,562702⟩,⟨true,559035⟩⟩,
        ⟨⟨false,60536⟩,⟨false,61272⟩⟩, ⟨⟨true,6827⟩,⟨true,6447⟩⟩,
        ⟨⟨false,601⟩,⟨false,946⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6331011510861⟩,⟨false,6333341021223⟩⟩,
        ⟨⟨true,496641166716⟩,⟨true,496010062959⟩⟩,
        ⟨⟨false,47725347333⟩,⟨false,47817971485⟩⟩, ⟨⟨true,4658603850⟩,⟨true,4646048497⟩⟩,
        ⟨⟨false,477536396⟩,⟨false,479180658⟩⟩, ⟨⟨true,49693267⟩,⟨true,49481786⟩⟩,
        ⟨⟨false,5259280⟩,⟨false,5286386⟩⟩, ⟨⟨true,566044⟩,⟨true,562362⟩⟩,
        ⟨⟨false,60903⟩,⟨false,61644⟩⟩, ⟨⟨true,6867⟩,⟨true,6488⟩⟩,
        ⟨⟨false,605⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6347770024708⟩,⟨false,6350108566507⟩⟩, [
        ⟨⟨false,6323848259206⟩,⟨false,6326198028504⟩⟩,
        ⟨⟨true,492597594586⟩,⟨true,491965800220⟩⟩,
        ⟨⟨false,47666365161⟩,⟨false,47758958854⟩⟩, ⟨⟨true,4615045256⟩,⟨true,4602502558⟩⟩,
        ⟨⟨false,476897818⟩,⟨false,478539550⟩⟩, ⟨⟨true,49200232⟩,⟨true,48989143⟩⟩,
        ⟨⟨false,5251414⟩,⟨false,5278506⟩⟩, ⟨⟨true,560287⟩,⟨true,556562⟩⟩,
        ⟨⟨false,60776⟩,⟨false,61564⟩⟩, ⟨⟨true,6823⟩,⟨true,6395⟩⟩,
        ⟨⟨false,585⟩,⟨false,978⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6347770024708⟩,⟨false,6350108566507⟩⟩,
        ⟨⟨true,494908577222⟩,⟨true,494275886186⟩⟩,
        ⟨⟨false,47905739077⟩,⟨false,47998622040⟩⟩, ⟨⟨true,4639688006⟩,⟨true,4627094312⟩⟩,
        ⟨⟨false,479534113⟩,⟨false,481183525⟩⟩, ⟨⟨true,49480805⟩,⟨true,49268647⟩⟩,
        ⟨⟨false,5282012⟩,⟨false,5309245⟩⟩, ⟨⟨true,563614⟩,⟨true,559873⟩⟩,
        ⟨⟨false,61148⟩,⟨false,61939⟩⟩, ⟨⟨true,6863⟩,⟨true,6436⟩⟩,
        ⟨⟨false,589⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,84577817521⟩,⟨false,95150044712⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,84577817521⟩,⟨false,95150044712⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z56B0
