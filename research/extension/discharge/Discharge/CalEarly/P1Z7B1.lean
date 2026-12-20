import Discharge.CalEarly.P1Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z7B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z7D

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

private def midA : Iv := ⟨⟨false,7104641364012⟩,⟨false,7106272467778⟩⟩
private def halfA : Iv := ⟨⟨false,3664135592998⟩,⟨false,3664155601033⟩⟩
private def midB : Iv := ⟨⟨false,14562527773764⟩,⟨false,14564218071741⟩⟩
private def halfB : Iv := ⟨⟨false,3793750816751⟩,⟨false,3793790002933⟩⟩
private def midDiff : Iv := ⟨⟨true,7457945603964⟩,⟨true,7457886409750⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704181260584⟩,⟨true,3704150286500⟩⟩,
    ⟨⟨false,128639037564⟩,⟨false,128639084695⟩⟩, ⟨⟨false,427476306⟩,⟨false,427568454⟩⟩,
    ⟨⟨true,20337483⟩,⟨true,20336459⟩⟩, ⟨⟨true,476444⟩,⟨true,476352⟩⟩,
    ⟨⟨false,24032⟩,⟨false,24040⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704148257215⟩,⟨false,3704183303710⟩⟩,
    ⟨⟨false,129378947404⟩,⟨false,129379302054⟩⟩, ⟨⟨false,812603862⟩,⟨false,812683628⟩⟩,
    ⟨⟨true,15780147⟩,⟨true,15779302⟩⟩, ⟨⟨true,769638⟩,⟨true,769581⟩⟩,
    ⟨⟨false,15096⟩,⟨false,15102⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924093711255⟩,⟨false,924249308343⟩⟩, [
        ⟨⟨false,920315731035⟩,⟨false,920474786675⟩⟩,
        ⟨⟨true,81885369954⟩,⟨true,81838349401⟩⟩, ⟨⟨false,7530362615⟩,⟨false,7539760336⟩⟩,
        ⟨⟨true,715755042⟩,⟨true,714231425⟩⟩, ⟨⟨false,69533904⟩,⟨false,69757479⟩⟩,
        ⟨⟨true,6951175⟩,⟨true,6920077⟩⟩, ⟨⟨false,701411⟩,⟨false,705625⟩⟩,
        ⟨⟨true,72751⟩,⟨true,72169⟩⟩, ⟨⟨false,7506⟩,⟨false,7611⟩⟩, ⟨⟨true,822⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924093711255⟩,⟨false,924249308343⟩⟩,
        ⟨⟨true,82243887828⟩,⟨true,82196561587⟩⟩, ⟨⟨false,7565240533⟩,⟨false,7574704293⟩⟩,
        ⟨⟨true,719237324⟩,⟨true,717702913⟩⟩, ⟨⟨false,69885815⟩,⟨false,70110978⟩⟩,
        ⟨⟨true,6987614⟩,⟨true,6956296⟩⟩, ⟨⟨false,705186⟩,⟨false,709429⟩⟩,
        ⟨⟨true,73150⟩,⟨true,72567⟩⟩, ⟨⟨false,7549⟩,⟨false,7654⟩⟩, ⟨⟨true,826⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1597354950780⟩,⟨false,1597553858785⟩⟩, [
        ⟨⟨false,1593151154131⟩,⟨false,1593353523884⟩⟩,
        ⟨⟨true,103025590267⟩,⟨true,102948383498⟩⟩, ⟨⟨false,8379849044⟩,⟨false,8392628571⟩⟩,
        ⟨⟨true,753996520⟩,⟨true,752210129⟩⟩, ⟨⟨false,71332958⟩,⟨false,71575786⟩⟩,
        ⟨⟨true,7040960⟩,⟨true,7008466⟩⟩, ⟨⟨false,705848⟩,⟨false,710198⟩⟩,
        ⟨⟨true,73011⟩,⟨true,72380⟩⟩, ⟨⟨false,7499⟩,⟨false,7652⟩⟩, ⟨⟨true,854⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597354950780⟩,⟨false,1597553858785⟩⟩,
        ⟨⟨true,103403210546⟩,⟨true,103325625627⟩⟩, ⟨⟨false,8415628591⟩,⟨false,8428480707⟩⟩,
        ⟨⟨true,757523627⟩,⟨true,755725933⟩⟩, ⟨⟨false,71687104⟩,⟨false,71931555⟩⟩,
        ⟨⟨true,7077517⟩,⟨true,7044799⟩⟩, ⟨⟨false,709628⟩,⟨false,714007⟩⟩,
        ⟨⟨true,73410⟩,⟨true,72778⟩⟩, ⟨⟨false,7542⟩,⟨false,7695⟩⟩, ⟨⟨true,858⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2036726445243⟩,⟨false,2036964114144⟩⟩, [
        ⟨⟨false,2032305727898⟩,⟨false,2032546921172⟩⟩,
        ⟨⟨true,91370467120⟩,⟨true,91272311077⟩⟩, ⟨⟨false,8812762050⟩,⟨false,8826851037⟩⟩,
        ⟨⟨true,735604247⟩,⟨true,733715454⟩⟩, ⟨⟨false,72173151⟩,⟨false,72423537⟩⟩,
        ⟨⟨true,7000821⟩,⟨true,6967759⟩⟩, ⟨⟨false,707809⟩,⟨false,712233⟩⟩,
        ⟨⟨true,72931⟩,⟨true,72252⟩⟩, ⟨⟨false,7486⟩,⟨false,7687⟩⟩, ⟨⟨true,870⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036726445243⟩,⟨false,2036964114144⟩⟩,
        ⟨⟨true,91738842922⟩,⟨true,91640344107⟩⟩, ⟨⟨false,8848962846⟩,⟨false,8863126397⟩⟩,
        ⟨⟨true,739111211⟩,⟨true,737210956⟩⟩, ⟨⟨false,72528292⟩,⟨false,72780309⟩⟩,
        ⟨⟨true,7037328⟩,⟨true,7004042⟩⟩, ⟨⟨false,711591⟩,⟨false,716045⟩⟩,
        ⟨⟨true,73330⟩,⟨true,72650⟩⟩, ⟨⟨false,7529⟩,⟨false,7730⟩⟩, ⟨⟨true,874⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293565502068⟩,⟨false,2293862059948⟩⟩, [
        ⟨⟨false,2288184294996⟩,⟨false,2288484997088⟩⟩,
        ⟨⟨true,69656158330⟩,⟨true,69543054318⟩⟩, ⟨⟨false,10728044407⟩,⟨false,10744004307⟩⟩,
        ⟨⟨true,560517796⟩,⟨true,558389622⟩⟩, ⟨⟨false,88695651⟩,⟨false,88982971⟩⟩,
        ⟨⟨true,5397941⟩,⟨true,5359519⟩⟩, ⟨⟨false,866978⟩,⟨false,872171⟩⟩,
        ⟨⟨true,56826⟩,⟨true,56016⟩⟩, ⟨⟨false,9125⟩,⟨false,9380⟩⟩, ⟨⟨true,721⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293565502068⟩,⟨false,2293862059948⟩⟩,
        ⟨⟨true,69936713835⟩,⟨true,69823299467⟩⟩, ⟨⟨false,10772538166⟩,⟨false,10788567627⟩⟩,
        ⟨⟨true,563220416⟩,⟨true,561079860⟩⟩, ⟨⟨false,89130664⟩,⟨false,89419840⟩⟩,
        ⟨⟨true,5426358⟩,⟨true,5387679⟩⟩, ⟨⟨false,871596⟩,⟨false,876821⟩⟩,
        ⟨⟨true,57137⟩,⟨true,56327⟩⟩, ⟨⟨false,9179⟩,⟨false,9433⟩⟩, ⟨⟨true,725⟩,⟨true,530⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1927084452994⟩,⟨false,1927701774358⟩⟩, [
        ⟨⟨false,1918762730742⟩,⟨false,1919376584627⟩⟩,
        ⟨⟨true,175821587885⟩,⟨true,175649186323⟩⟩,
        ⟨⟨false,16591283011⟩,⟨false,16622263061⟩⟩, ⟨⟨true,1615109538⟩,⟨true,1610348192⟩⟩,
        ⟨⟨false,159941948⟩,⟨false,160620414⟩⟩, ⟨⟨true,16286596⟩,⟨true,16193873⟩⟩,
        ⟨⟨false,1665882⟩,⟨false,1678259⟩⟩, ⟨⟨true,175276⟩,⟨true,173623⟩⟩,
        ⟨⟨false,18279⟩,⟨false,18525⟩⟩, ⟨⟨true,1991⟩,⟨true,1923⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1927084452994⟩,⟨false,1927701774358⟩⟩,
        ⟨⟨true,176630581159⟩,⟨true,176456988960⟩⟩,
        ⟨⟨false,16671524363⟩,⟨false,16702721632⟩⟩, ⟨⟨true,1623268231⟩,⟨true,1618473422⟩⟩,
        ⟨⟨false,160777900⟩,⟨false,161461144⟩⟩, ⟨⟨true,16374395⟩,⟨true,16281016⟩⟩,
        ⟨⟨false,1675064⟩,⟨false,1687530⟩⟩, ⟨⟨true,176263⟩,⟨true,174601⟩⟩,
        ⟨⟨false,18383⟩,⟨false,18632⟩⟩, ⟨⟨true,2002⟩,⟨true,1935⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2804123231546⟩,⟨false,2804975930037⟩⟩, [
        ⟨⟨false,2795172522502⟩,⟨false,2796020751156⟩⟩,
        ⟨⟨true,205745602426⟩,⟨true,205507705824⟩⟩,
        ⟨⟨false,17846389414⟩,⟨false,17883699934⟩⟩, ⟨⟨true,1673377225⟩,⟨true,1668129865⟩⟩,
        ⟨⟨false,162740707⟩,⟨false,163454584⟩⟩, ⟨⟨true,16429175⟩,⟨true,16333917⟩⟩,
        ⟨⟨false,1673034⟩,⟨false,1685623⟩⟩, ⟨⟨true,175685⟩,⟨true,173977⟩⟩,
        ⟨⟨false,18280⟩,⟨false,18574⟩⟩, ⟨⟨true,2023⟩,⟨true,1907⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2804123231546⟩,⟨false,2804975930037⟩⟩,
        ⟨⟨true,206583694792⟩,⟨true,206344469355⟩⟩,
        ⟨⟨false,17928033840⟩,⟨false,17965573706⟩⟩, ⟨⟨true,1681607088⟩,⟨true,1676325331⟩⟩,
        ⟨⟨false,163580251⟩,⟨false,164298982⟩⟩, ⟨⟨true,16517168⟩,⟨true,16421246⟩⟩,
        ⟨⟨false,1682227⟩,⟨false,1694903⟩⟩, ⟨⟨true,176672⟩,⟨true,174956⟩⟩,
        ⟨⟨false,18384⟩,⟨false,18681⟩⟩, ⟨⟨true,2034⟩,⟨true,1919⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3158855060651⟩,⟨false,3159822591104⟩⟩, [
        ⟨⟨false,3149751966883⟩,⟨false,3150715218420⟩⟩,
        ⟨⟨true,197202141650⟩,⟨true,196940822677⟩⟩,
        ⟨⟨false,18150296028⟩,⟨false,18188665809⟩⟩, ⟨⟨true,1660781250⟩,⟨true,1655464202⟩⟩,
        ⟨⟨false,163307288⟩,⟨false,164026226⟩⟩, ⟨⟨true,16402381⟩,⟨true,16306736⟩⟩,
        ⟨⟨false,1674329⟩,⟨false,1686981⟩⟩, ⟨⟨true,175639⟩,⟨true,173882⟩⟩,
        ⟨⟨false,18265⟩,⟨false,18607⟩⟩, ⟨⟨true,2039⟩,⟨true,1875⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3158855060651⟩,⟨false,3159822591104⟩⟩,
        ⟨⟨true,198033904404⟩,⟨true,197771278260⟩⟩,
        ⟨⟨false,18232225426⟩,⟨false,18270824050⟩⟩, ⟨⟨true,1668997655⟩,⟨true,1663646123⟩⟩,
        ⟨⟨false,164147490⟩,⟨false,164871291⟩⟩, ⟨⟨true,16490343⟩,⟨true,16394030⟩⟩,
        ⟨⟨false,1683525⟩,⟨false,1696263⟩⟩, ⟨⟨true,176626⟩,⟨true,174861⟩⟩,
        ⟨⟨false,18369⟩,⟨false,18714⟩⟩, ⟨⟨true,2050⟩,⟨true,1887⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3286361376308⟩,⟨false,3287395601693⟩⟩, [
        ⟨⟨false,3276800945465⟩,⟨false,3277831320665⟩⟩,
        ⟨⟨true,186650233641⟩,⟨true,186380871349⟩⟩,
        ⟨⟨false,19062027772⟩,⟨false,19101611225⟩⟩, ⟨⟨true,1578938353⟩,⟨true,1573485037⟩⟩,
        ⟨⟨false,170914505⟩,⟨false,171650197⟩⟩, ⟨⟨true,15673262⟩,⟨true,15575251⟩⟩,
        ⟨⟨false,1746076⟩,⟨false,1759081⟩⟩, ⟨⟨true,168432⟩,⟨true,166599⟩⟩,
        ⟨⟨false,18983⟩,⟨false,19376⟩⟩, ⟨⟨true,1985⟩,⟨true,1773⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3286361376308⟩,⟨false,3287395601693⟩⟩,
        ⟨⟨true,187440946173⟩,⟨true,187170283265⟩⟩,
        ⟨⟨false,19147774271⟩,⟨false,19187585971⟩⟩, ⟨⟨true,1586788685⟩,⟨true,1581300914⟩⟩,
        ⟨⟨false,171790737⟩,⟨false,172531341⟩⟩, ⟨⟨true,15757599⟩,⟨true,15658905⟩⟩,
        ⟨⟨false,1755642⟩,⟨false,1768738⟩⟩, ⟨⟨true,169381⟩,⟨true,167540⟩⟩,
        ⟨⟨false,19091⟩,⟨false,19485⟩⟩, ⟨⟨true,1996⟩,⟨true,1785⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,970662608896⟩,⟨true,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,970662608896⟩,⟨true,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z7B1
